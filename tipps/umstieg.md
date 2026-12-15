# Umstieg von SchILD2 nach SchILD3

In diesem Artikel geben wird dir Informationen zu typischen Problemen und deren Lösungen beim Umstieg von SchILD2 nach SchILD3.

## Unterschiede SchILD2 und SchILD3 & SVWS-Client nachschlagen

Hier findest Du wichtige Informationen rund um den Umstieg von SchILD2 zu SchILD3 & SVWS-Server

- [SchILD3-Doku: Unterschiede zu SchILD-NRW 2](https://schild3.svws-nrw.de/einstieg/grundlagen/wesentliche-unterschiede-zu-schild-nrw-2.html)
- [SVWS-Doku: Offizielle Übersicht „Was ist neu?“](https://doku.svws-nrw.de/svws-client/dokumentationsartikel/%C3%A4nderungen/)
- [Guter Zeitpunkt für den Umstieg](https://schild3.svws-nrw.de/administration/installation/installation-svws-server-und-schild-nrw-3.html#zeitpunkt-des-umstiegs)
- [Vorbereitende Maßnahmen vor dem Umstieg](https://schild3.svws-nrw.de/administration/installation/installation-svws-server-und-schild-nrw-3.html#vorbereitende-ma%C3%9Fnahmen)
- [SchILD3-Doku: Installation Windows-Server und Client](https://schild3.svws-nrw.de/administration/installation.html)
- [SWVS-Doku: Installation Linux, Docker, Windows](https://doku.svws-nrw.de/deployment/)
- [Was sollte nach der Installation vorhanden sein?](https://schild3.svws-nrw.de/administration/installation/installation-svws-server-und-schild-nrw-3.html#was-sollte-nach-der-installation-vorhanden-sein%3F)

### Datenflüsse

Die beiden Übersichten zeigen, welche Daten zwischen den Programmen fließen: einmal mit SchILD-NRW 2 und einmal mit SVWS-Server. Klicke auf ein Vorschaubild, um die vollständige Grafik (SVG) in einem neuen Tab zu öffnen.

<div style="display:flex; flex-wrap:wrap; gap:1.5rem; margin-top:1rem;">
  <a href="../bilder/bestand/tipps/Datenfluesse_SchILD_NRW_2.svg" target="_blank" rel="noopener" style="text-align:center;">
    <img src="/bilder/tipps/Datenfluesse_SchILD_NRW_2_vorschau.png" alt="Vorschau: Datenflüsse mit SchILD-NRW 2" width="220"><br>
    Datenflüsse mit SchILD-NRW 2
  </a>
  <a href="../bilder/bestand/tipps/Datenfluesse_SVWS-Server.svg" target="_blank" rel="noopener" style="text-align:center;">
    <img src="/bilder/tipps/Datenfluesse_SVWS-Server_vorschau.png" alt="Vorschau: Datenflüsse mit SVWS-Server" width="220"><br>
    Datenflüsse mit SVWS-Server
  </a>
</div>

## Probleme & Lösungen beim Umstieg

Wir fassen hier typische Probleme zusammen, welche wir bei dem Umstieg von SchILD2 beobachtet haben.

## Vorbereitende Maßnahmen wurden nicht durchgeführt

Viele der bekannten Probleme bei einem Wechsel lassen sich durch gute Vorarbeit vermeiden. Insbesondere die [vorbereitenden Maßnahmen](https://schild3.svws-nrw.de/administration/installation/installation-svws-server-und-schild-nrw-3.html#vorbereitende-ma%C3%9Fnahmen) reduzieren die Wahrscheinlichkeit von Problemen.

## Analyse des Migrations-Log

Wir empfehlen den SVWS-Server ohne Datenbankmigration zu installieren und die Migration nach der Installation des SVWS-Servers über den Admin-Client vorzunehmen. Der Admin-Client liefert ein ausführliches Migrations-Log, welches leicht kopiert und z.B. von einer KI analysiert werden kann. Auf diese Weise erhält man wichtige Hinweise zur Installation und möglichen Problemen. Zugleich lässt sich feststellen, ob die Datenbank die korrekte Revisionsnummer hat.

Die Analyse der Log-Datei empfiehlt sich grundsätzlich. Man erhält hier durch KI zusammenfassende Informationen zu Anpassungen, welche der SVWS-Server automatisch vorgenommen hat. Du erhältst aber auch Informationen zu möglichen Fehlerquellen. Die KI hilft Dir dabei, diese in der Quelldatenbank ausfindig zu machen, dort zu bereinigen um eine Migration abermals durchzuführen. Achte darauf, dass die KI Datenschutzkonform arbeitet.

## Nutzung des SchILD2-Migrations-Tools

Viele Probleme bei der Migration zum SVWS-Server lassen sich dadurch beheben, dass die SchILD2 Datenbank vorab in eine frische Datenbank migriert wird. Hierbei wird die Datenbank nicht nur bereinigt, es werden auch fehlende Primärschlüssel wiederhergestellt, ungültige Tabellen entfernt, Probleme dokumentiert und alte Datenbanken auf die erwartete Version angehoben. Als Zieldatenbank sollte immer eine Access-Datenbank (mdb) gewählt werden.

Auch wenn die SchILD2-Quelldatenbank eine SQL-, MariaDB- oder MSSQL-Datenbank ist, empfiehlt sich die vorherige Migration mit dem SchILD2-Migrations-Tool in eine Access-Datenbank.

Eine Anleitung zu [Nutzung des SchILD2-Migrations-Tools findes du hier](https://schild2.svws-nrw.de/administration/datenbanken/schild-nrw-daten-in-eine-andere-datenbank-uebertragen-migrieren.html?rubrik=tools).

## Defekte Datenbanken reparieren

Insbesondere SchILD2-Access-Datenbanken neigen dazu, beschädigt zu werden. Hierbei gehen unter Umständen Primärschlüssel verloren oder die Datenbank erhält einen inkonsistenten Zustand. In letzterem Fall lässt sich SchILD2 nicht mehr starten. Microsoft Access liefert Reparaturmechanismen mit, welche beim Öffnen einer solchen Datenbank automatisch ausgeführt werden. Inkonsistente Datenbanken können hierdurch schnell repariert werden, sollten danach jedoch unbedingt mit dem SchILD2 Migrations-Tool in eine frische Datenbank überführt werden.

Eine besondere Herausforderung stellt eine inkonsistente Datenbank in einer veralteten Version dar. Diese können von den heutigen Microsoft Access Versionen in der Regel nicht mehr geöffnet und repariert werden. In manchen Fällen gelang die Reparatur durch wiederholtes Öffnen in Access. In anderen Fällen half die Installation einer alten Access Progarmmversion.

Inkonsistente Datenbanken treten nach unserer Erfahrung zufällig verstreut, oder aber auch kummuliert auf. Bei letzterem Fall sollte unbedingt unmittelbar nach der Reparatur die Migration in den SVWS-Server vorgenommen werden, da bereits ein einziger Zugriff über SchILD2 erneut zum inkonsistenten Zusatnd führen kann.

## Neue Tabelle mit Schuljahresabschnitten

Während der Migration wird im SVWS-Server eine neue Tabelle `schuljahresabschnitte` aufgebaut. Hierbei werden z.B. zeitabhängige Daten der Lehrkräfte, der Schüler und Unterrichte ausgewertet. Unter normalen Umständen ergibt sich hierbei eine lückenlose Tabelle aller Schulhalbjahre, wobei jeder Eintrag eine Information auf das vorhergehende und folgende Halbjahr beinhaltet. Existiert in der Quelldatenbank ein fehlerhafter Eintrag, so kann es zu Lücken in der Tabelle kommen. Diese führen dazu, das Vorgänger oder Folgehalbjahre nicht definiert werden können und Probleme in SchILD3 und dem SVWS-Client zu erwarten sind.

Beim Erststart von SchILD3 wird diese Tabelle auf Lücken geprüft und im Rahmen der Möglichkeiten bereinigt. SchILD3 gibt eine entsprechende Meldung dieses Prozesses aus. Kleine Lücken werden von SchILD3 durch Neueinträge überbrückt, unrealistische Halbjahr gelöscht.

Es empfiehlt sich in jedem Fall, die Tabelle mit DBeaver vor der Bereinigung von SchILD3 zu untersuchen. Auf diese Weise kann man bereits in SchILD2 nach der Ursache forschen, diese dort bereinigen und eine abermalige Migration vornehmen. Hierbei kann es auch hilfreich sein SQL-Befehle zu nutzen.

![Schuljahresabschnitte](/bilder/tipps/schuljahresabschnitte.png)

## Benutzergruppe ohne Namen

In manchen SchILD2-Datenbanken ist eine Benutzergruppe ohne Namen definiert. Dies führt zum Abbruch der Migration. Diese namenlose Benutzergruppe findest Du in SchILD2 in der Benutzerverwaltung. Gib der Benutzergruppe einen Namen, oder lösch diese.

Du findest solche fehlerhaften Benutzergruppen auch in der Datenbank in der Tabelle `usergroups`. Halte hier nach fehlenden Bezeichnungen in der Spalte `UG_Bezeichnung` ausschau.

![Benutzergruppe ohne Namen](/bilder/tipps/fehler_benutzergruppe.png)

## Einwilligung ohne Personenart

Im Katalog der Einwilligungen können in SchILD2 Einträge vorgenommen werden, ohne eine Personenart zu hinterlegen. Dies macht zwar keinen Sinn, ist aber möglich. Ein solcher fehlender Eintrag führt zum Abbruch der Migration. Versuche zunächst einen solchen Eintrag in SchILD2 unter `Schulverwaltung - DSGVO-Einwilligungen` ausfindig zu machen und zu löschen. Lässt sich der Eintrag nicht löschen, weiße ihm die Personengruppe Schüler zu.

Du findest solche fehlerhaften Benutzergruppen auch in der Datenbank in der Tabelle `K_Datenschutz`. Halte hier nach fehlenden Bezeichnungen in der Spalte `PersonArt` ausschau.

![Einwilligung ohne Personenart](/bilder/tipps/fehler_einwilligung.png)
