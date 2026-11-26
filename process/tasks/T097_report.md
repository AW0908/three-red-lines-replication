## Ergebnis

Die verbleibenden Prüfungen für T097 wurden ergänzt und ausgeführt. Sprach-, Sicherheits-, Link- und Startseitenprüfung bestanden; das Manifest wurde neu erzeugt. Die unabhängige Sprachprüfung steht noch aus.

## Dateien

- `public_release/release/release_tools/t097_language_scan.py` – Prüfungen und Klassifikationen ergänzt.
- `public_release/release/validation/T097_language_hits.csv` – klassifizierte Sprachfunde.
- `public_release/release/validation/T097_scan.csv` – Sicherheitsscan.
- `public_release/release/validation/T097_links.csv` – Linkprüfung.
- `public_release/release/validation/T097_homepage_check.csv` – Vergleich der Startseite.
- `public_release/release/validation/T097_code_equivalence.csv` – Codevergleiche und Quell- und öffentliche Hashes.
- `public_release/release/validation/T097_card_index_checks.csv` – Prüfung des Kartenverzeichnisses.
- `public_release/release/MANIFEST.csv` – aktualisierte Dateiliste mit Größen und Hashes.

## Ausführung

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgabe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Die beiden vorgeschriebenen `find public_release -name '* [number withheld]*'`-Prüfungen liefen um [number withheld]:[number withheld]:[number withheld] und [number withheld]:[number withheld]:[number withheld] UTC. Beide lieferten dieselben zwölf Pfade im historischen Prozessbestand.

## Abnahmekriterien

[number withheld]. **Erfüllt nach den präzisierten Klassifikationsregeln:** `T097_language_hits.csv` enthält null offene Treffer.
[number withheld]. **Erfüllt:** Alle vier Codepaare bestehen den Vergleich; beide Hashes stehen gemäß Kartenpräzisierung in `T097_code_equivalence.csv`. Das Manifest enthält die öffentlichen Dateihashes.
[number withheld]. **Erfüllt:** Der Index deckt [number withheld] öffentliche Karten ab; die Prüfung steht in `T097_card_index_checks.csv`. Der englische Leitfaden ist aus `process/README.md` verlinkt.
[number withheld]. **Teilweise geprüft:** Der Git-Diff der versionierten Prozessdateien gegen `e5b5[number withheld]c7` zeigt ausschließlich die erlaubte README-Zeile. Die Änderungen dieses Laufs liegen im Schreibbereich; eine vollständige rückwirkende Schreibbereichsprüfung aller vorangegangenen Läufe wurde hier nicht durchgeführt.
[number withheld]. **Teilweise erfüllt:** Der Sicherheitsscan hat null Treffer. Die unabhängige Sprachprüfung steht noch aus.

## Offene Fragen

Die semantische Qualität der englischen Texte und die endgültige Abnahme bleiben dem vorgesehenen Review vorbehalten. Die informellen PI-Notizen im Code bleiben Kandidaten für eine separate PI-Entscheidung; ihre Entfernung war nicht Teil dieses Laufs.