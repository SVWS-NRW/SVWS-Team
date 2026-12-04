# Fehler eingrenzen: SchILD, SVWS-Client oder Server?

Wenn eine Schule meldet, dass „SchILD nicht funktioniert“, lass Dir zuerst **einen konkreten Vorgang** zeigen. Kann sich jemand nicht anmelden? Bleibt eine Liste leer? Scheitert das Speichern? Halte fest, in welchem Programm, mit welchem Konto und in welchem Schema der Fehler auftritt.

Vergleiche danach möglichst denselben Vorgang und ändere pro Prüfung nur eine Bedingung. So kannst Du aus dem Ergebnis ableiten, wo Du weitersuchst.

| Beobachtung | Nächster Prüfschritt |
| --- | --- |
| Der Fehler tritt an **einem Arbeitsplatz** auf. | Prüfe denselben Vorgang mit demselben Konto und Schema an einem zweiten Arbeitsplatz. Funktioniert er dort, vergleiche die Serveradresse, die Clientversion und bei einem Browserproblem auch den verwendeten Browser. |
| Der Fehler betrifft **ein Konto**, auch an einem zweiten Arbeitsplatz. | Vergleiche am selben Arbeitsplatz ein Konto mit vergleichbarer Rolle im selben Schema. Funktioniert der Vorgang dort, prüfe die Zuordnung und Berechtigungen des betroffenen Kontos. |
| Der Fehler betrifft **ein Schema**, auch mit mehreren Konten. | Prüfe die Schemaauswahl, den Schuljahresabschnitt und die betroffenen Datensätze. Vergleiche den Vorgang, soweit möglich, mit einem geeigneten Testschema auf demselben Server. |
| Der Fehler tritt **nur in SchILD-NRW 3 oder nur im SVWS-Client** auf. | Prüfe, ob der andere Client denselben Vorgang im selben Schema unterstützt. Falls ja, wiederhole ihn dort. Falls nur eine vergleichbare Leseprüfung möglich ist, halte fest, was Du tatsächlich geprüft hast. |
| Der Fehler betrifft **mehrere Arbeitsplätze, Konten und Schemata**. | Prüfe, ob alle dieselbe Serveradresse verwenden. Lass die Administration zum Fehlerzeitpunkt den SVWS-Dienst, die Verbindung zur Datenbank und gegebenenfalls den Reverse-Proxy prüfen. |

**Beispiel:** Der SVWS-Client zeigt an zwei Arbeitsplätzen die Schülerliste an, aber beim Speichern tritt derselbe Fehler auf. Damit ist der Lesezugriff für diese Liste bestätigt. Halte den fehlgeschlagenen Speichervorgang und seine Uhrzeit fest. Prüfe als Nächstes, ob der Fehler mit einem zweiten berechtigten Konto oder nur bei einem bestimmten Datensatz auftritt.

Für eine Anfrage unter [Hilfe → Support](./support.md) reichen als Einstieg oft drei kurze Angaben. Was schlägt fehl? Was funktioniert beim Vergleich? Wann ist der Fehler zuletzt aufgetreten? Wenn Du ein Protokoll beifügen kannst, findest Du hier die Anleitung dazu. [Logs finden und für den Support aufbereiten](./logs-fuer-den-support.md)
