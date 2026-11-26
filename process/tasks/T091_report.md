## Ergebnis

Die fehlenden Tabellen `tab:did_main` und `tab:t0[number withheld]_rd_main` sind ergänzt. Generator und unabhängiger Kontrollzähler erfassen jetzt übereinstimmend [number withheld] Darstellungen; CSV, README und Startseite zeigen dieselben Einträge. Gesamtchecker, Sicherheitsprüfungen, Offline-Schnellstart und beide zeitversetzten Pfadkontrollen bestehen.

## Dateien

Inhaltlich geändert oder neu erzeugt:

- `public_release/README.md` – zwei zusätzliche Tabellenzeilen.
- `public_release/docs/RESULTS_MAP.csv` – vollständige Ergebniskarte.
- `public_release/docs/index.html` – entsprechende Startseiteneinträge.
- `public_release/release/release_tools/t091_layout.py` – allgemeine Auflösung der Präambel-Einbindungsmakros.
- `public_release/release/release_tools/t091_checks.py` – unabhängiger Labelzähler, Makrotest und Abgleich beider Einstiegsseiten.
- `public_release/release/release_tools/t084_scan.py` – getrennte Prüfung der übernommenen Änderungen vor diesem Worker-Lauf.
- `public_release/release/MANIFEST.csv` – aktualisierte Prüfsummen.
- `public_release/release/validation/CHECKS.json` – aktualisierte Prüfübersicht.
- `public_release/release/validation/T084_ANONYMITY.csv` – aktualisierte Identitätsfundstellen.
- `public_release/release/validation/T084_SCAN_SUMMARY.json` – Sicherheitsnachweis.
- `public_release/release/validation/T084_SCOPE_CHECK.json` – Schreibbereichsprüfung.
- `public_release/release/validation/T091_FILE_CHANGES.csv` – Änderungsverzeichnis.
- `public_release/release/validation/T091_INDEPENDENT_LABELS.csv` – unabhängig ermittelte Labels mit Quelldateien.
- `public_release/release/validation/T091_MACRO_BEFORE.json` – separater Sitzungsausgangszustand.
- `public_release/release/validation/T091_MACRO_CHECKS.csv` – Makro-, Vollständigkeits- und Übereinstimmungsprüfungen.
- `public_release/release/validation/T091_MACRO_INITIAL_CHECK.json` – dokumentierte Vorprüfungsabbrüche und Behandlung.
- `public_release/release/validation/T091_PROPOSAL_INPUTS.csv` – [number withheld] Eingabedateien mit SHA-[number withheld].
- `public_release/release/validation/T091_STRUCTURE.csv` – aktualisierte Strukturprüfung einschließlich N1.
- `public_release/release/validation/T091_path_check.csv` – zwei zusätzliche Abschlusskontrollen.
- `tasks/T091_report.md` – dieser Bericht.

## Ausführung

Vorbereitung der temporären Kompatibilitätseinstiege:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Exakter Kartenbefehl, abschließend mit Exit [number withheld]:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgabe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Aus `public_release/` zusätzlich:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Der Pfadprüfungsbefehl wurde zweimal ausgeführt. Letzte Ausgabe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Zwei Vorprüfungen stoppten am Schema des neuen Sitzungsbelegs beziehungsweise an drei übernommenen Metadatenabweichungen. Die Behandlung ist dokumentiert; ursprüngliche Baselines bleiben erhalten. Der abschließende Sicherheitsscan erfasst auch sämtliche neu erzeugten Prüfnachweise.

## Abnahmekriterien

[number withheld]. **Erfüllt:** vorgeschriebene Rootstruktur; `T091_STRUCTURE.csv`.
[number withheld]. **Erfüllt:** [number withheld] ursprüngliche wissenschaftliche Dateien bytegleich beziehungsweise dokumentierte identische Duplikatentfernung; `T091_SCIENTIFIC_HASHES.csv`.
[number withheld]. **Erfüllt:** [number withheld] Darstellungen vollständig zugeordnet: [number withheld] skriptgenerierte, zwölf Inline- und drei manuelle Darstellungen.
[number withheld]. **Erfüllt:** [number withheld] Skripte und [number withheld] Outputs jeweils einmal indexiert.
[number withheld]. **Erfüllt:** README umfasst [number withheld] Zeilen. README und Startseite unterscheiden sich vom Ausgangsstand ausschließlich durch die zwei zusätzlichen Navigationszeilen; Formulierungen, Sprachkorrekturen und Einschränkungen bleiben erhalten.
[number withheld]. **Erfüllt im dokumentierten Scanumfang:** Gesamtchecker bestanden, keine offenen Sicherheitsbefunde, [number withheld] Outputs erneut geprüft, Manifest vollständig.
[number withheld]. **Erfüllt:** dokumentierter Offline-Schnellstart bestanden; [number withheld] Dokumentationslinks geprüft.
[number withheld]a. **Erfüllt:** generierte Startseite mit fünf Kacheln, übereinstimmender Ergebniskarte, gültigen Zielen und ohne externe Ressourcen oder zusätzliche Ergebniszahlen.
[number withheld]. **Erfüllt:** [number withheld] Metadateneinträge außerhalb des Schreibbereichs und [number withheld] Git-Prüfsummen gegenüber Sitzungsbeginn unverändert. Keine Git-, Netzwerk-, Push- oder PI-Befehle; Kartenstatus nicht manuell geändert.
[number withheld]. **Zusätzliche Pfadkontrolle erfüllt:** Prüfungen [number withheld] und [number withheld] bestanden, Abstand [number withheld] Sekunden; keine fehlenden Dateien, Hashabweichungen oder „ [number withheld]“-Pfade.
[number withheld]. **N1 erfüllt:** unabhängiger Zähler, CSV, README und HTML stimmen mit [number withheld] Einträgen überein. Makrotest mit vier erwarteten Darstellungen bestanden; absichtlich unvollständige Karte mit [number withheld] Einträgen zurückgewiesen. Alle bisherigen [number withheld] CSV-Zeilen sind bytegleich rekonstruierbar.

Keine `.tex`- oder `.bib`-Datei wurde geändert.

## Offene Fragen

Keine technische Frage innerhalb des freigegebenen Umfangs bleibt offen. Co-PI-Prüfung, erneuter Freeze, unabhängige Reviews und PI-Abnahme stehen aus. GitHub Pages, anonymer Spiegel und Browser-/Mobilansicht wurden nicht live geprüft; keine wissenschaftliche Neuberechnung durchgeführt.

**Darstellungsentscheidungen:** Bestehende Labels, Reihenfolge, manuelle Quellen und Inline-Zuordnungen bleiben erhalten.

Vorgeschlagener KI-Protokolleintrag: „Codex, T091 Nacharbeit: LaTeX-Einbindungsmakros aufgelöst, unabhängige Vollständigkeitskontrolle ergänzt und Release-, Sicherheits-, Integritäts-, Link- und zeitversetzte Pfadprüfungen durchgeführt.“