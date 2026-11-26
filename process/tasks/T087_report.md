## Ergebnis

Die vom Co-PI vorgegebene Klarstellung zur Veränderung des Abstands zu RL1 ist eingearbeitet und in der Zahlenprüfung als korrigiert vermerkt. Das PDF wurde neu gebaut; der Haupttext endet auf Seite [number withheld]. Die Querverweise, die vier benannten Ausgangsdiffs und die Haupttextseiten wurden geprüft. Die späteren Zusatzänderungen in den `current_*.diff` sind noch nicht hunkweise abschließend dokumentiert.

## Dateien

- `proposal/sections/06_preliminary_analysis.tex` – Klarstellung der unpräzisen Veränderung relativ zu RL1.
- `tasks/T087_validation/number_audit.csv` – Zahlenprüfung P1–P6; betreffende P6-Zeile auf `korrigiert` gesetzt.
- `tasks/T087_validation/p7_references.md` – Querverweisinventar und Prüfung der Ziele.
- `tasks/T087_validation/p7_diff_review.md` – Bewertung jedes Hunks der vier benannten Ausgangsdiffs.
- `tasks/T0[number withheld]_validation/current_sections.diff` – aktualisierter Abschnittsdiff einschließlich der Klarstellung.
- `tasks/T087_validation/p7_build.log` und `tasks/T0[number withheld]_validation/build/` – Buildprotokoll und Builddateien einschließlich `main.pdf`.
- `tasks/T0[number withheld]_validation/p7_page-*.jpg` und `tasks/T0[number withheld]_validation/p7_contact_*.jpg` – gerenderte Seiten und Kontaktbögen.
- `tasks/T087_report.md` – Arbeitsbericht.

## Ausführung

`cd proposal && latexmk -xelatex -interaction=nonstopmode -outdir=../tasks/T0[number withheld]_validation/build main.tex`

Exit-Code [number withheld]; letzte Ausgabe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

## Abnahmekriterien

[number withheld]. **Teilweise belegt.** Punkte [number withheld]–[number withheld]: `proposal/sections/07_conclusion.tex:6`; [number withheld]: Zeile [number withheld]; [number withheld]–[number withheld]: `proposal/sections/01_introduction.tex:13`; [number withheld]–[number withheld]: `proposal/sections/06_preliminary_analysis.tex:43`; [number withheld]: `proposal/main.tex:54`; [number withheld]: `proposal/appendix/ai_use.tex:45`; [number withheld]: dort Zeile [number withheld] und `proposal/appendix/results.tex:129`; [number withheld]: `proposal/appendix/ai_use.tex:57`; [number withheld]: Tabelle dort Zeilen [number withheld]–[number withheld]; [number withheld]: `proposal/references.bib:254`; [number withheld]: Beispiele in `proposal/sections/01_introduction.tex:20` und `proposal/sections/06_preliminary_analysis.tex:107`, aber nicht projektweit erneut geprüft; [number withheld]: `proposal/sections/06_preliminary_analysis.tex:107`; [number withheld]: Sprachreste unter anderem dort in Zeilen [number withheld], [number withheld] und [number withheld] sowie in `proposal/sections/04_empirical_model.tex:49`, aber nicht vollständig erneut geprüft. Die neue Klarstellung enthält keine neue Zahl; Zahlen und Quellen der vorherigen Textänderungen stehen in `tasks/T087_validation/number_audit.csv`.

[number withheld]. **Teilweise belegt.** `build/main.aux` setzt `sec:main_end` auf Seite [number withheld]. `proposal/main.tex:12` und `proposal/preamble.tex:[number withheld]` belegen [number withheld] pt, [number withheld] Zoll Rand, Times New Roman und [number withheld]-fachen Abstand; `fonts.txt` weist eingebettete Times-New-Roman-Textschriften aus. Das Abstract umfasst nach früherer Leerzeichen-Zählung [number withheld] Wörter; fünf Keywords stehen in `main.tex:57`. Pflichtabschnitte, einzeilige Literatur und KI-Anhang sind eingebunden. Die Abgrenzung des Seitenlimits für Titel und Literatur bleibt laut `main.tex:3–4` offen.

[number withheld]. **Nach dokumentierten Vorläufen erfüllt.** P1–P6 sind laut Karte abgeschlossen; die CSV enthält [number withheld] Zeilen: [number withheld] `ok`, [number withheld] `gerundet_ok` und eine `korrigiert`. Die zuvor gemeldete P6-Abweichung ist gemäß Co-PI-Klarstellung korrigiert; Quelle ist `replication/outputs/tables/t055_falsification.csv`. Die übrigen [number withheld] Zahlen wurden in diesem Lauf nicht unabhängig neu geprüft. P8 war laut Karte bereits erledigt.

[number withheld]. **Teilweise erfüllt.** Der Build meldet keine undefinierten Referenzen oder Overfull-Boxen; eine SongtiSC-Kursiv-Fontwarnung bleibt. `p7_references.md` dokumentiert die Querverweise; die Bereiche B1[number withheld]–B1[number withheld] und B2[number withheld]–B2[number withheld] wurden anhand ihrer Zielbeschriftungen geprüft. Die Sichtprüfung der physischen PDF-Seiten [number withheld]–[number withheld] zeigte keine abgeschnittenen Objekte oder auffälligen Umbrüche. `citation_inventory.md` nennt [number withheld] zitierte Schlüssel, keine fehlenden BibTeX-Einträge und die Einträge ohne DOI oder URL. `p7_diff_review.md` enthält eine Zeile je Hunk der vier benannten Diffs. Die aktuelleren `current_*.diff` und etwaige ungenutzte Pflichtquellen wurden nicht vollständig einzeln abschließend geprüft; **P7 bleibt offen**.

[number withheld]. **Erfüllt.** Kein Git-Aufruf, Overleaf-Abgleich oder Push.

## Offene Fragen

Der hunkweise Abgleich der späteren Änderungen in `current_*.diff` und die Prüfung ungenutzter Pflichtquellen stehen aus. Damit ist die vollständige Abnahme noch nicht belegt. Die Anrechnung von Titelseite und Literatur auf das Seitenlimit sollte geklärt werden.

Ein Eintrag zur substanziellen KI-Hilfe in `AI_USAGE_LOG.md` liegt außerhalb des erlaubten Schreibbereichs und sollte separat ergänzt werden.