# Docker-Skripte

Dieses Paket richtet SVWS-Testinstanzen über Docker Compose ein. Es enthält Werkzeuge für einen neuen Debian-13-Host, für Hosts mit vorhandener Docker-Installation und für den Import oder das Klonen von Testdaten.

Führe die Skripte auf dem Docker-Host mit Zugriff auf den Docker-Dienst aus. Prüfe vor dem Start Projektverzeichnis, SVWS-Version und Port. Die Installationsskripte ändern Pakete auf dem Host. Beide Löschskripte erfassen alle Container des angesprochenen Docker-Dienstes, auch Container anderer Projekte.

## Skripte herunterladen

Die Links öffnen die jeweiligen Bash-Dateien zum Lesen oder Herunterladen. Lade zusammengehörige Dateien in dasselbe lokale Verzeichnis und starte das gewählte Skript nach Prüfung seiner Parameter mit Bash auf dem dafür vorgesehenen System.

| Skript | Was es macht |
| --- | --- |
| [install_docker.sh](/skriptpakete/docker/install_docker.sh) | Richtet die Docker-Paketquelle ein und installiert Docker Engine, Compose und Hilfsprogramme auf Debian 13. |
| [install_svws_testserver_docker.sh](/skriptpakete/docker/install_svws_testserver_docker.sh) | Installiert oder aktualisiert Docker, erzeugt ein Compose-Projekt mit SVWS und MariaDB, startet es und versucht, eine Testdatenbank zu importieren. |
| [docker_create_svws.sh](/skriptpakete/docker/docker_create_svws.sh) | Setzt Docker voraus. Legt das Compose-Projekt an, lädt die SVWS-Tools, schreibt die Konfiguration und startet SVWS und MariaDB. |
| [docker_multimport_sqlite.sh](/skriptpakete/docker/docker_multimport_sqlite.sh) | Überträgt SQLite-Dateien in einen ausgewählten SVWS-Container, lädt dort das Importwerkzeug und stößt den Mehrfachimport an. |
| [clone_db_in_docker_container.sh](/skriptpakete/docker/clone_db_in_docker_container.sh) | Klont ausgewählte Datenbanken in einer Docker-Instanz mehrfach und aktualisiert die JSON-Übersicht auf dem Host. |
| [delete_all_docker_container.sh](/skriptpakete/docker/delete_all_docker_container.sh) | Stoppt und entfernt sämtliche Container des Docker-Dienstes. |
| [docker_rm_all_container.sh](/skriptpakete/docker/docker_rm_all_container.sh) | Stoppt und entfernt ebenfalls sämtliche Container des Docker-Dienstes. |

Die [ursprüngliche Anleitung](./anleitung) enthält ergänzende Beispiele. Die [Quellfassung](https://github.com/Raffenberg/SVWS-Testserver/tree/071bccda00ea46af3c26e0d19dfb20d2efe074c2/Dockerskripte) dokumentiert den importierten Stand.
