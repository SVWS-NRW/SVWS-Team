# Testserver-Skripte

Dieses Paket installiert einen SVWS-Testserver auf Debian 13. Du kannst einen veröffentlichten Stand oder einen selbst gebauten GitHub-Branch verwenden. Die All-in-one-Skripte ergänzen den Server um SVWS-Tools, WeNoM, WebLuPO, Testdaten und eine Übersichtsseite.

Führe die Installationsskripte mit den benötigten Administrationsrechten in einer getrennten Testumgebung aus. Die All-in-one-Updates löschen SVWS-Datenbanken und befüllen sie neu. WeNoM-Updates können die WeNoM-Datenbank entfernen. Sichere benötigte Daten vorab und prüfe die in den Skripten angegebenen Downloadquellen.

## Skripte herunterladen

Die Links öffnen die jeweiligen Bash-Dateien zum Lesen oder Herunterladen. Lade zusammengehörige Dateien in dasselbe lokale Verzeichnis und starte das gewählte Skript nach Prüfung seiner Parameter mit Bash auf dem dafür vorgesehenen System.

| Skript | Was es macht |
| --- | --- |
| [download_all_scripts.sh](/skriptpakete/testserver/download_all_scripts.sh) | Lädt die in seiner Downloadliste genannten Testserver-Skripte in das Verzeichnis Installationsskripte. |
| [install_all_in_one.sh](/skriptpakete/testserver/install_all_in_one.sh) | Installiert den Testserver aus veröffentlichten Releases und ergänzt Tools, Webanwendungen, Testdaten und die Übersichtsseite. |
| [install_all_in_one_fromScratch.sh](/skriptpakete/testserver/install_all_in_one_fromScratch.sh) | Baut den ausgewählten SVWS-GitHub-Branch und richtet damit den All-in-one-Testserver einschließlich Begleitdiensten und Testdaten ein. |
| [update_all_in_one.sh](/skriptpakete/testserver/update_all_in_one.sh) | Aktualisiert den Release-basierten Testserver, ersetzt Komponenten und löscht und importiert die SVWS-Testdaten neu. |
| [update_all_in_one_fromScratch.sh](/skriptpakete/testserver/update_all_in_one_fromScratch.sh) | Baut den konfigurierten Git-Stand neu, aktualisiert den All-in-one-Testserver und setzt SVWS- und WeNoM-Daten zurück. |
| [install_svws_testserver.sh](/skriptpakete/testserver/install_svws_testserver.sh) | Lädt den offiziellen Linux-Installer für die gewählte SVWS-Version und startet die Einrichtung auf Debian. |
| [install_svws_testserver_fromScratch.sh](/skriptpakete/testserver/install_svws_testserver_fromScratch.sh) | Klont und baut den SVWS-Server aus einem GitHub-Branch und richtet unter anderem MariaDB und den Serverdienst ein. |
| [update_testserver_fromScratch.sh](/skriptpakete/testserver/update_testserver_fromScratch.sh) | Aktualisiert eine aus einem GitHub-Branch gebaute SVWS-Installation und startet den Dienst mit dem neuen Build. |
| [install_tools.sh](/skriptpakete/testserver/install_tools.sh) | Lädt die SVWS-Tools, entpackt sie am Installationsort und bindet sie über AppsPath an den SVWS-Server an. |
| [install_wenom_testserver.sh](/skriptpakete/testserver/install_wenom_testserver.sh) | Installiert WeNoM mit Apache und PHP und startet die Einrichtung der Anwendung. |
| [update_wenom_testserver.sh](/skriptpakete/testserver/update_wenom_testserver.sh) | Installiert WeNoM neu und entfernt dabei die bestehende WeNoM-Installation samt Datenbank. |
| [wenom_to_multiwenom.sh](/skriptpakete/testserver/wenom_to_multiwenom.sh) | Legt mehrere WeNoM-Instanzen mit eigenen Datenbankordnern und Apache-VHosts an und lädt Apache neu. |
| [install_weblupo_testserver.sh](/skriptpakete/testserver/install_weblupo_testserver.sh) | Installiert WebLuPO und richtet die Auslieferung über Nginx ein. |
| [update_weblupo_testserver.sh](/skriptpakete/testserver/update_weblupo_testserver.sh) | Lädt eine neue WebLuPO-Version und ersetzt die vorhandene Installation nach erfolgreichem Download. |
| [create_svws_testdbs.sh](/skriptpakete/testserver/create_svws_testdbs.sh) | Importiert eine angegebene SQLite-Datei oder die vorgesehenen Testdatenbanken in den SVWS-Server. |
| [clone_db.sh](/skriptpakete/testserver/clone_db.sh) | Vervielfältigt ein ausgewähltes SVWS-Datenbankschema und überträgt dessen Daten in neue Schemata. |
| [delete_all_svws_dbs.sh](/skriptpakete/testserver/delete_all_svws_dbs.sh) | Löscht die vom SVWS-Server ermittelten Datenbanken. |
| [delete_mariadb_user.sh](/skriptpakete/testserver/delete_mariadb_user.sh) | Löscht einen gewählten MariaDB-Benutzer für seine vorhandenen Host-Einträge. Systembenutzer sind ausgenommen. |
| [generate_svws_userpasswords.sh](/skriptpakete/testserver/generate_svws_userpasswords.sh) | Setzt Kennwörter für Benutzer in SVWS-Testschemas und gibt die erzeugten Zugangsdaten aus. |

Die [ursprüngliche Anleitung](./anleitung) enthält ergänzende Beispiele. Die [Quellfassung](https://github.com/Raffenberg/SVWS-Testserver/tree/071bccda00ea46af3c26e0d19dfb20d2efe074c2/Testserverskripte) dokumentiert den importierten Stand.
