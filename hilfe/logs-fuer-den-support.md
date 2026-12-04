# Logs finden und für den Support aufbereiten

Ein Log hilft bei der Fehlersuche, wenn sich seine Zeitstempel einem konkreten Vorgang zuordnen lassen. Notiere beim Auftreten des Fehlers **Datum, Uhrzeit und den letzten Klick**. Bei einem einmaligen Vorfall kannst Du den vorhandenen Zeitraum auswerten. Wiederhole einen Import oder eine Änderung an Produktivdaten nur, wenn der Vorgang dafür geeignet ist.

## Wo Du nachsiehst

| Umgebung | Wo Du beginnst |
| --- | --- |
| **SchILD-NRW 3** | Kopiere die Fehlermeldung im Wortlaut. Falls SchILD einen Fehlerbericht oder ein Protokoll zum Vorgang anbietet, sichere diesen Bericht. Bei einer Migration ist zusätzlich der Ausschnitt aus dem Migrationsprotokoll hilfreich. |
| **SVWS-Client im Browser** | Öffne bei einem reproduzierbaren Fehler vor dem erneuten Aufruf die Entwicklertools und dort **Netzwerk**. Halte den fehlgeschlagenen Aufruf, den HTTP-Status und den Zeitpunkt fest. Bei einem Darstellungsfehler kann auch die **Konsole** eine passende Meldung zeigen. [Netzwerkwerkzeuge in Microsoft Edge](https://learn.microsoft.com/de-de/microsoft-edge/devtools/network/reference) |
| **SVWS-Server als Windows-Dienst** | Lass die Administration die für den Dienst eingerichtete Logausgabe prüfen. Bei Start- oder Dienstfehlern lohnt sich zusätzlich ein Blick in die Windows-Ereignisanzeige unter **Windows-Protokolle → Anwendung** und **System**. |
| **SVWS-Server unter Linux mit systemd** | Ermittle den tatsächlichen Namen der Diensteinheit. Mit `journalctl -u DIENST --since "09:13" --until "09:18"` lässt sich das Journal für einen Vorfall am selben Tag eingrenzen. Bei älteren Vorfällen gib Datum und Uhrzeit an. [Referenz zu journalctl](https://www.freedesktop.org/software/systemd/man/latest/journalctl.html) |
| **SVWS-Server mit Docker Compose** | Im Verzeichnis des Compose-Projekts zeigt `docker compose logs --since 10m --timestamps DIENST` die jüngsten Ausgaben des gewählten Dienstes. Setze für `DIENST` den Namen aus der Compose-Konfiguration ein. [Referenz zu Docker Compose Logs](https://docs.docker.com/reference/cli/docker/compose/logs/) |

## Welchen Ausschnitt Du weitergibst

Beginne kurz vor dem auslösenden Schritt und ende nach der zugehörigen Fehlermeldung. Bei einem längeren Import ist auch die Meldung zum Beginn der betroffenen Phase hilfreich. Lass die erste Fehlermeldung und gegebenenfalls die zugehörige Ursachenmeldung zusammen. Wenn Client und Server unterschiedliche Uhrzeiten anzeigen, nenne die verwendete Zeitzone oder die beobachtete Abweichung.

Bearbeite **eine Kopie** des Ausschnitts. Ersetze Namen, E-Mail-Adressen, Schülernummern, Kennwörter, Tokens und Sitzungskennungen durch Platzhalter. Verwende für denselben Wert jeweils denselben Platzhalter, etwa `[KONTO_A]`, damit der Ablauf nachvollziehbar bleibt. Prüfe auch Screenshots und Browser-Netzwerkexporte. Solche Exporte können sensible Angaben in URLs, Anfragen oder Antworten enthalten.

Schreib zum Ausschnitt kurz dazu, aus welchem Programm oder Dienst er stammt und welcher Vorgang zur angegebenen Uhrzeit ausgeführt wurde. [Weitere Angaben für Deine Supportanfrage](./support.md)
