# Spielwiese

Hier findest Du Anleitungen und Werkzeuge, um SVWS, SchILD-NRW 3, WeNoM, SVWS-Tools auszuprobieren.

## Testumgebung 

Für die Fachberatung und Moderation, für das SVW-Team, findest du unter [svws-test.de](https://svws-test.de) das aktuelle Release inkl. Wenom & SVWS-Tools zum Ausprobieren. Zugangsdaten können unter support@svws-nrw.de angefragt werden. 



## Eigene Testumgebung einrichten

| Was möchtest Du tun? | Passende Anleitung |
| --- | --- |
| SVWS und MariaDB direkt auf einem Windows-Testrechner einrichten | [Windows-Testserver](./windowstestserver/) |
| Auf einem Windows-Rechner unter VirtualBox eine virtuelle Maschine mit Debian zum Ausprobieren einrichten | [VirtualBox installieren](./virtualisierungsplattformen/virtualbox/) |
| Virtualisierungsmöglichkeiten erkunden| [Virtualisierungsplattformen](./virtualisierungsplattformen/) |
| Einen Proxmox-Host vorbereiten und virtuelle Netze konfigurieren | [Proxmox](./virtualisierungsplattformen/proxmox/) |

## Skriptpakete

::: warning 
 Einige Skripte löschen SVWS-Server oder Datenbanken. Die Skripte sind ausschließlich für den Test- und Schulungsbetrieb entworfen.
:::

| Paket | Wofür es gedacht ist |
| --- | --- |
| [Testserver-Skripte](./skriptpakete/testserver/) | Einen Debian-Testserver mit SVWS, Wenom, SVWS Tools, etc. einrichten. |
| [Proxmox-Skripte](./skriptpakete/proxmox/) | LXC-Container anlegen, klonen und verwalten sowie bei Bedarf einen Reverse-Proxy einrichten. |
| [Docker-Skripte](./skriptpakete/docker/) | SVWS und MariaDB mit Docker Compose bereitstellen und Testdaten importieren oder klonen. |

In den Anleitungen stehen die einzelnen Skriptdateien zum Download. Prüfe vor dem Start das Zielsystem und die Parameter.

## Tools finden und ausprobieren 

- Unter [Tools](./tools/) findest du neben den SVWS-Tools auch von anderen Fachberatern entwickelte Tools. 


## Mit Testdaten arbeiten

- [Test- und Schulungsdatenbanken](../datenbanken/) für die gewünschte Schulform auswählen.

