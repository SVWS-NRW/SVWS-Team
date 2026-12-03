# Spielwiese

Hier findest Du Anleitungen und Werkzeuge, um SVWS und SchILD-NRW 3 auszuprobieren oder eine Schulung vorzubereiten. Wenn Du den Aufbau noch planst, beginne mit der [Übersicht der Schulungsumgebungen](./schulungsumgebungen/). Dort findest Du auch die Möglichkeiten für vorhandene PCs und mitgebrachte Laptops.

## Testumgebung einrichten

| Was möchtest Du tun? | Passende Anleitung |
| --- | --- |
| SVWS und MariaDB direkt auf einem Windows-Testrechner einrichten | [Windows-Testserver](./schulungsumgebungen/Windows_Testserver/) |
| Auf einem Windows-Rechner eine Debian-VM anlegen | [VirtualBox und Debian installieren](./virtualisierungsplattformen/VirtuaBox/Virtualbox_Installation/) |
| Virtuelle Arbeitsplätze für Teilnehmende vorbereiten | [VirtualBox und Schulungsclients](./virtualisierungsplattformen/VirtuaBox/) |
| Einen Proxmox-Host vorbereiten und virtuelle Netze konfigurieren | [Proxmox](./virtualisierungsplattformen/Proxmox/) |
| Einen gemeinsamen SVWS-Server für eine Schulung bereitstellen | [Docker-Schulungsserver](./schulungsumgebungen/Docker_Schulungsserver/) oder [Proxmox-Schulungsserver](./schulungsumgebungen/Proxmox_Schulungsserver/) |

## Skriptpakete

| Paket | Wofür es gedacht ist |
| --- | --- |
| [Docker-Skripte](./skripte/docker/) | SVWS und MariaDB mit Docker Compose bereitstellen und Testdaten importieren oder klonen. |
| [Proxmox-Skripte](./skripte/proxmox/) | LXC-Container anlegen, klonen und verwalten sowie bei Bedarf einen Reverse-Proxy einrichten. |
| [Testserver-Skripte](./skripte/testserver/) | Einen Debian-Testserver mit SVWS und ergänzenden Anwendungen einrichten oder aktualisieren. |

In den Anleitungen stehen die einzelnen Skriptdateien zum Download. Prüfe vor dem Start das Zielsystem und die Parameter. Einige Skripte stoppen Container oder löschen Datenbanken.

## Mit Testdaten arbeiten

- [Test- und Schulungsdatenbanken](../Datenbanken/) für die gewünschte Schulform auswählen.
- Mit [LP-Multiwahl](./lp-multiwahl) exportierte Laufbahnplanungen eines Testjahrgangs ab Abitur 2030 mit Fachwahlen füllen.
