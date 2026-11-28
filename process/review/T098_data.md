## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die Vorgabe zur Grenzfallzählung beschreibt die Daten nicht korrekt und benötigt eine PI-Klärung.** Rework [number withheld] der Karte verlangt den Nachweis „[number withheld] eindeutige gegenüber [number withheld] Ereigniszeilen“. Die unabhängige Rekonstruktion aus `replication/outputs/tables/t047_coding.csv` ergibt dagegen **[number withheld] unterschiedliche Grenzfall-Kandidaten**, von denen neun in einem anderen Ereignisfenster innerhalb des Fensters liegen. Es verbleiben **[number withheld] eindeutige ausschließlich grenzunsichere Transaktionen**. Das stimmt mit `tasks/T098_validation/t098_table5_tests.py:44–55` und der Ausschlussregel in `replication/code/18_crossers_coding.R:228` überein. Die veröffentlichte Zahl [number withheld] ist damit als Zahl der *ausschließlich* grenzunsicheren, ausgeschlossenen Transaktionen nachvollziehbar; sie ist kein Beleg dafür, dass die [number withheld] Kandidaten durch einfache Deduplizierung auf [number withheld] fallen. Die Karte selbst enthält insoweit eine falsche Beschreibung.

[number withheld]. **Eine als nur lesbar definierte Eingabe wurde während der Ausführung verändert; die PI-Entscheidung steht aus.** Der Skriptbefund meldet die Änderung von `AI_USAGE_LOG.md`; die Karte führt die Datei unter Eingaben und nicht im Schreibbereich (`tasks/T098.md:40–55`). Rework [number withheld] schreibt die Änderung einer Co-PI-Korrektur zu und weist die Entscheidung ausdrücklich dem PI zu. Aus dem vorliegenden Befund folgt nicht, dass der Worker die Änderung verursacht hat. Der Abgleich mit der eingefrorenen Eingabe ist dennoch unterbrochen; die Abweichung benötigt die vorgesehene PI-Entscheidung.

## Abnahmekriterien

[number withheld]. **Tabelle [number withheld]: teilweise belegt; übrige Results Map: nicht meine Rolle.** Die veröffentlichten Kategorien [number withheld]/[number withheld]/[number withheld]/[number withheld]/[number withheld] und die [number withheld] ausschließlich grenzunsicheren Fälle stimmen mit den gepoolten Quelldaten überein. Die Quelldaten enthalten rund RMB [number withheld] Mrd. zugeordnetes und RMB [number withheld] Mrd. beobachtetes Kapital; das ergibt gerundet [number withheld] Mrd., [number withheld] Mrd. und [number withheld] %. Die Quoten [number withheld] % und [number withheld] % sowie [number withheld] und [number withheld] vollständige Firmenjahre stimmen mit den ausgewählten Quellzeilen überein. Das Extraktionsskript und seine Eingaben sind in `public_release/docs/RESULTS_MAP.csv:9` und `public_release/docs/REPRODUCIBILITY.md:56` angegeben. Die oben beschriebene Kartenabweichung bleibt offen.

[number withheld]. **Nicht vollständig prüfbar.** `tasks/T098_validation/check_summary.json` meldet null Sicherheitsfehler; die Tabelle-[number withheld]-Ausgabe enthält nach Sichtprüfung ausschließlich Aggregate. Der gespeicherte Scan allein belegt nicht die Herkunft und Aggregation sämtlicher veröffentlichter Dateien. Eine vollständige unabhängige Prüfung auf firmenbezogene Wind-Werte wurde hier nicht abgeschlossen.

[number withheld]. **Nicht meine Rolle.** Die semantische Übereinstimmung der Website mit dem Proposal prüfen die dafür zuständigen Rollen.

[number withheld]. **Nicht meine Rolle.** Die Vollständigkeit des Prozessnachweises prüfen die dafür zuständigen Rollen.

[number withheld]. **Nicht meine Rolle.** Gestaltung und Links prüfen die dafür zuständigen Rollen.

[number withheld]. **Nicht erfüllt beziehungsweise PI-Entscheidung offen.** Die geschützte Eingabe `AI_USAGE_LOG.md` wurde laut Skriptbefund verändert. Wer die Änderung verursacht hat und ob sie für die Abnahme akzeptiert wird, ist getrennt zu beurteilen. Commit und Push wurden in diesem Review nicht unabhängig geprüft.

## Nicht geprüft

- Die vollständige Rohdaten-zu-Panel-Aufbereitung, sämtliche Joins, Imputationen und Filter der bereits akzeptierten Analysen sowie die Herkunft aller Release-Dateien wurden in diesem Review nicht unabhängig rekonstruiert. T098 ist eine Release-Karte; die hier geprüfte neue Datenaufbereitung betrifft insbesondere das Tabelle-[number withheld]-Aggregat.
- Das schreibende Extraktionsskript und der Release-Check wurden gemäß Review-Vorgabe nicht erneut ausgeführt. Für synthetische Tests liegt das gespeicherte Ergebnis `tasks/T098_validation/t098_table5_tests.txt` vor; Auswahl, Rundung und Grenzfalllogik wurden zusätzlich am Code und den Quelldaten geprüft.
- Die Prozessunabhängigkeit beruht auf dieser getrennten, lesenden Sitzung. Worker und Reviewer können derselben Modellfamilie angehören; korrelierte Fehler bleiben möglich. Eine vollständige Modellunabhängigkeit wird nicht behauptet.