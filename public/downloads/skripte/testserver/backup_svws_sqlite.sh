#!/usr/bin/env bash
#
# backup_svws_sqlite.sh
# Zieht über die API eines SVWS-Servers ein Backup eines Schemas als SQLite-Datei.
# Standard: Anmeldung mit einem Datenbank-Benutzer (MariaDB, z. B. root oder der Schema-Benutzer)
#   GET https://<server>/api/schema/export/<schema>/sqlite
# Mit -a: Anmeldung mit einem SVWS-Benutzer des Schemas (z. B. Admin, braucht Admin-Rechte
#   oder die Kompetenz "SQLite-Export")
#   GET https://<server>/db/<schema>/export/sqlite
#
# Aufruf:
#   bash backup_svws_sqlite.sh -s <server[:port]> -d <schema> -u <benutzer> [-p <passwort>] [-o <zielordner>]
#
# Beispiele:
#   bash backup_svws_sqlite.sh -s localhost -d schuleA -u root -p RootPasswort
#   bash backup_svws_sqlite.sh -s 10.0.0.5:443 -d schuleA -u Admin -p '' -a -o /srv/backups
#   SVWS_PASSWORD='geheim' bash backup_svws_sqlite.sh -s localhost -d schuleA -u root
#
# Ohne -p und ohne SVWS_PASSWORD wird das Passwort abgefragt (Enter = leeres Passwort).
# Das Passwort wird nicht als Kommandozeilenargument an curl übergeben, damit es nicht in "ps" auftaucht.

set -euo pipefail

SERVER=""
SCHEMA=""
BENUTZER=""
PASSWORT="${SVWS_PASSWORD-}"
PASSWORT_GESETZT=0
[[ -n "${SVWS_PASSWORD+x}" ]] && PASSWORT_GESETZT=1
ZIELORDNER="."
ZERTIFIKAT_PRUEFEN=0
CA_DATEI=""
SVWS_BENUTZER=0

hilfe() {
    cat <<HILFE
Backup eines SVWS-Schemas als SQLite-Datei über die SVWS-Server-API.

Aufruf: $(basename "$0") -s <server[:port]> -d <schema> -u <benutzer> [Optionen]

Pflicht:
  -s <server[:port]>  Adresse des SVWS-Servers, z. B. svws.schule.lan oder 10.0.0.5:8443
                      (ohne Port wird 8443 genutzt, https:// davor ist optional)
  -d <schema>         Name des Datenbankschemas
  -u <benutzer>       Datenbank-Benutzer (MariaDB), z. B. root oder der Schema-Benutzer;
                      mit -a ein SVWS-Benutzer des Schemas, z. B. Admin

Optional:
  -p <passwort>       Passwort (leer erlaubt: -p ''). Alternativ Umgebungsvariable SVWS_PASSWORD,
                      sonst wird es abgefragt.
  -a                  Mit einem SVWS-Benutzer (statt Datenbank-Benutzer) anmelden
  -o <ordner>         Zielordner für die Backup-Datei (Standard: aktueller Ordner)
  -c                  TLS-Zertifikat des Servers prüfen (Standard: aus, da SVWS-Server
                      meist mit selbstsigniertem Zertifikat laufen)
  -C <ca-datei>       TLS-Zertifikat gegen diese CA-Datei prüfen (schaltet -c ein)
  -h                  Diese Hilfe anzeigen

Die Datei heißt <schema>_<JJJJ-MM-TT_HH-MM-SS>.sqlite.
Exit-Codes: 0 = ok, 1 = Aufruffehler, 2 = Fehler beim Abruf, 3 = Antwort ist keine SQLite-Datei
HILFE
}

fehler() { echo "FEHLER: $*" >&2; }

while getopts ":s:d:u:p:o:acC:h" opt; do
    case "$opt" in
        s) SERVER="$OPTARG" ;;
        d) SCHEMA="$OPTARG" ;;
        u) BENUTZER="$OPTARG" ;;
        p) PASSWORT="$OPTARG"; PASSWORT_GESETZT=1 ;;
        o) ZIELORDNER="$OPTARG" ;;
        a) SVWS_BENUTZER=1 ;;
        c) ZERTIFIKAT_PRUEFEN=1 ;;
        C) ZERTIFIKAT_PRUEFEN=1; CA_DATEI="$OPTARG" ;;
        h) hilfe; exit 0 ;;
        :) fehler "Option -$OPTARG braucht einen Wert."; hilfe >&2; exit 1 ;;
        \?) fehler "Unbekannte Option -$OPTARG."; hilfe >&2; exit 1 ;;
    esac
done

if ! command -v curl >/dev/null 2>&1; then
    fehler "curl ist nicht installiert (z. B. 'apt install curl')."
    exit 1
fi

fehlend=()
[[ -z "$SERVER" ]]   && fehlend+=("-s <server>")
[[ -z "$SCHEMA" ]]   && fehlend+=("-d <schema>")
[[ -z "$BENUTZER" ]] && fehlend+=("-u <benutzer>")
if (( ${#fehlend[@]} > 0 )); then
    fehler "Es fehlt: ${fehlend[*]}"
    hilfe >&2
    exit 1
fi

if (( PASSWORT_GESETZT == 0 )); then
    if [[ -t 0 ]]; then
        read -r -s -p "Passwort für $BENUTZER (Enter = leer): " PASSWORT
        echo >&2
    else
        PASSWORT=""
    fi
fi

if [[ -n "$CA_DATEI" && ! -r "$CA_DATEI" ]]; then
    fehler "CA-Datei '$CA_DATEI' ist nicht lesbar."
    exit 1
fi

# Server-Adresse normalisieren: Schema-Präfix und Schrägstriche am Ende entfernen
SERVER="${SERVER#https://}"
SERVER="${SERVER#http://}"
SERVER="${SERVER%%/}"
# Ohne Portangabe den Standardport des SVWS-Servers verwenden
[[ "$SERVER" == *:* ]] || SERVER="${SERVER}:8443"

# Schemaname für die URL kodieren (nur unreservierte Zeichen bleiben stehen)
url_kodieren() {
    local s="$1" out="" c i
    for (( i = 0; i < ${#s}; i++ )); do
        c="${s:i:1}"
        case "$c" in
            [a-zA-Z0-9.~_-]) out+="$c" ;;
            *) out+=$(printf '%%%02X' "'$c") ;;
        esac
    done
    printf '%s' "$out"
}

if (( SVWS_BENUTZER == 1 )); then
    URL="https://${SERVER}/db/$(url_kodieren "$SCHEMA")/export/sqlite"
    BENUTZERART="SVWS-Benutzer"
else
    URL="https://${SERVER}/api/schema/export/$(url_kodieren "$SCHEMA")/sqlite"
    BENUTZERART="Datenbank-Benutzer"
fi

mkdir -p "$ZIELORDNER"
ZEITSTEMPEL="$(date +%Y-%m-%d_%H-%M-%S)"
ZIELDATEI="${ZIELORDNER%/}/${SCHEMA}_${ZEITSTEMPEL}.sqlite"
TEMPDATEI="$(mktemp "${ZIELORDNER%/}/.${SCHEMA}_XXXXXX.part")"
trap 'rm -f "$TEMPDATEI"' EXIT

# Zugangsdaten für die curl-Konfiguration escapen (\ und ")
cfg_escape() { local s="${1//\\/\\\\}"; printf '%s' "${s//\"/\\\"}"; }

curl_opts=(--silent --show-error --location --output "$TEMPDATEI" --write-out '%{http_code}'
           --connect-timeout 15 --max-time 3600)
if (( ZERTIFIKAT_PRUEFEN == 0 )); then
    curl_opts+=(--insecure)
elif [[ -n "$CA_DATEI" ]]; then
    curl_opts+=(--cacert "$CA_DATEI")
fi

echo "Exportiere Schema '$SCHEMA' von $SERVER als $BENUTZERART '$BENUTZER' ..."
set +e
HTTP_CODE=$(printf 'user = "%s:%s"\n' "$(cfg_escape "$BENUTZER")" "$(cfg_escape "$PASSWORT")" \
    | curl --config - "${curl_opts[@]}" "$URL")
CURL_RC=$?
set -e

if (( CURL_RC != 0 )); then
    fehler "Verbindung zu $URL fehlgeschlagen (curl-Code $CURL_RC)."
    exit 2
fi

case "$HTTP_CODE" in
    200) ;;
    401) fehler "Anmeldung abgelehnt (HTTP 401): $BENUTZERART '$BENUTZER' oder Passwort falsch."
         if (( SVWS_BENUTZER == 1 )); then
             echo "Hinweis: Mit -a wird ein SVWS-Benutzer des Schemas erwartet (z. B. Admin). Für MariaDB-Benutzer wie root -a weglassen." >&2
         else
             echo "Hinweis: Ohne -a wird ein MariaDB-Benutzer erwartet (z. B. root). Für SVWS-Benutzer wie Admin -a angeben." >&2
         fi
         exit 2 ;;
    403) fehler "Keine Berechtigung (HTTP 403): '$BENUTZER' darf das Schema '$SCHEMA' nicht exportieren."; exit 2 ;;
    404) fehler "Nicht gefunden (HTTP 404): Gibt es das Schema '$SCHEMA' auf $SERVER?"; exit 2 ;;
    *)   fehler "Unerwartete Antwort des Servers (HTTP $HTTP_CODE)."
         head -c 500 "$TEMPDATEI" >&2 2>/dev/null && echo >&2
         exit 2 ;;
esac

# Prüfen, ob wirklich eine SQLite-Datei angekommen ist
if [[ "$(head -c 15 "$TEMPDATEI")" != "SQLite format 3" ]]; then
    fehler "Die Antwort ist keine SQLite-Datei."
    exit 3
fi

mv "$TEMPDATEI" "$ZIELDATEI"
trap - EXIT
GROESSE=$(du -h "$ZIELDATEI" | cut -f1)
echo "Backup gespeichert: $ZIELDATEI ($GROESSE)"
