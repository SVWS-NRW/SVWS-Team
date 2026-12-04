# Spielwiese

Hier findest Du Anleitungen und Werkzeuge, um SVWS und SchILD-NRW 3 auszuprobieren oder eine Schulung vorzubereiten. Wenn Du den Aufbau noch planst, beginne mit der [Übersicht der Schulungsumgebungen](./schulungsumgebungen/). Dort findest Du auch die Möglichkeiten für vorhandene PCs und mitgebrachte Laptops.

## Testumgebung einrichten

| Was möchtest Du tun? | Passende Anleitung |
| --- | --- |
| SVWS und MariaDB direkt auf einem Windows-Testrechner einrichten | [Windows-Testserver](./schulungsumgebungen/windows-testserver/) |
| Auf einem Windows-Rechner eine Debian-VM anlegen | [VirtualBox und Debian installieren](./virtualisierungsplattformen/virtua-box/virtualbox-installation/) |
| Virtuelle Arbeitsplätze für Teilnehmende vorbereiten | [VirtualBox und Schulungsclients](./virtualisierungsplattformen/virtua-box/) |
| Einen Proxmox-Host vorbereiten und virtuelle Netze konfigurieren | [Proxmox](./virtualisierungsplattformen/proxmox/) |
| Einen gemeinsamen SVWS-Server für eine Schulung bereitstellen | [Docker-Schulungsserver](./schulungsumgebungen/docker-schulungsserver/) oder [Proxmox-Schulungsserver](./schulungsumgebungen/proxmox-schulungsserver/) |

## Skriptpakete

| Paket | Wofür es gedacht ist |
| --- | --- |
| [Docker-Skripte](./skriptpakete/docker/) | SVWS und MariaDB mit Docker Compose bereitstellen und Testdaten importieren oder klonen. |
| [Proxmox-Skripte](./skriptpakete/proxmox/) | LXC-Container anlegen, klonen und verwalten sowie bei Bedarf einen Reverse-Proxy einrichten. |
| [Testserver-Skripte](./skriptpakete/testserver/) | Einen Debian-Testserver mit SVWS und ergänzenden Anwendungen einrichten oder aktualisieren. |

In den Anleitungen stehen die einzelnen Skriptdateien zum Download. Prüfe vor dem Start das Zielsystem und die Parameter. Einige Skripte stoppen Container oder löschen Datenbanken.

## Mit Testdaten arbeiten

- [Test- und Schulungsdatenbanken](../datenbanken/) für die gewünschte Schulform auswählen.
- Mit [LP-Multiwahl](./lp-multiwahl.md) exportierte Laufbahnplanungen eines Testjahrgangs ab Abitur 2030 mit Fachwahlen füllen.
