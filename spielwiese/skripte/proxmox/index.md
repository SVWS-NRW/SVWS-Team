# Proxmox-Skripte

Dieses Paket automatisiert Arbeitsschritte für SVWS in Proxmox-LXC-Containern. Es enthält außerdem zwei Skripte, um einen Nginx-Reverse-Proxy mit Zertifikat einzurichten.

Führe die Skripte mit pct auf dem Proxmox-Host aus und prüfe Container-IDs, Speicher und Netzzuordnung. Die Proxy-Skripte gehören auf den Host mit Nginx und Certbot. Das Löschskript leert SVWS-Datenbestände in den ausgewählten Containern. Das Stoppskript erfasst alle aufgelisteten LXC-Gäste des Hosts.

## Skripte herunterladen

Die Links öffnen die jeweiligen Bash-Dateien zum Lesen oder Herunterladen. Lade zusammengehörige Dateien in dasselbe lokale Verzeichnis und starte das gewählte Skript nach Prüfung seiner Parameter mit Bash auf dem dafür vorgesehenen System.

| Skript | Was es macht |
| --- | --- |
| [pve_create_lxc.sh](/skriptpakete/proxmox/pve_create_lxc.sh) | Erstellt und startet einen LXC-Container aus einem Template anhand der Angaben zu Storage, Netz, ID und Zugang. |
| [pve_exec_svws_linuxinstaller.sh](/skriptpakete/proxmox/pve_exec_svws_linuxinstaller.sh) | Lädt den SVWS-Linux-Installer in den angegebenen LXC-Container, schreibt die Installationsparameter und startet die Installation im Container. |
| [clone_lxc.sh](/skriptpakete/proxmox/clone_lxc.sh) | Fährt den laufenden Quellcontainer gegebenenfalls herunter und klont ihn auf die vorgesehenen Container-IDs. |
| [pve_delete_all_svws_dbs.sh](/skriptpakete/proxmox/pve_delete_all_svws_dbs.sh) | Lädt in den angegebenen LXC-Containern ein Löschskript und führt es dort zum Löschen der SVWS-Datenbanken aus. |
| [pve_shutdown_all_LXC.sh](/skriptpakete/proxmox/pve_shutdown_all_LXC.sh) | Stoppt alle aufgelisteten LXC-Container mit pct stop und zeigt anschließend ihren Status an. |
| [generate_nginx_reverseproxyentry.sh](/skriptpakete/proxmox/generate_nginx_reverseproxyentry.sh) | Erstellt bei fehlender Konfiguration einen Nginx-VHost für Domain und Ziel-URL, aktiviert ihn, lädt Nginx neu und ruft Certbot auf. |
| [install_cert.sh](/skriptpakete/proxmox/install_cert.sh) | Richtet ebenfalls einen Nginx-VHost für Domain und Ziel-URL ein und ruft Certbot auf, falls die VHost-Datei noch fehlt. |

Die [ursprüngliche Anleitung](./anleitung) enthält ergänzende Beispiele. Die [Quellfassung](https://github.com/Raffenberg/SVWS-Testserver/tree/071bccda00ea46af3c26e0d19dfb20d2efe074c2/Proxmoxskripte) dokumentiert den importierten Stand.
