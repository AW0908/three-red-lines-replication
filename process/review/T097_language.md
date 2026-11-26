## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


## Befunde

Rolle: Language Reviewer. Es sind nur Kleinigkeiten, nichts Sinnentstellendes. Gleiche Modellfamilie wie die übrigen Claude-Läufe, also nur Prozessunabhängigkeit. Gelesen wurden die englischen Texte vollständig oder in ihren sichtbaren Textknoten. Die großen eingebetteten Datenzeilen in `ai-usage.html` habe ich nicht Wort für Wort gelesen.

[number withheld]. **Datumsformat uneinheitlich (amerikanisch vs. britisch).**
   - Die Startseite und `README.md` nutzen amerikanische Daten: `README.md:5` "November [number withheld], [number withheld]", `index.html` "August [number withheld], [number withheld]", `process/README.md` "November [number withheld], [number withheld]".
   - Dagegen steht in `docs/architecture.html:[number withheld]`, `docs/index.html:[number withheld]` und `release/release_tools/site_template.html:[number withheld]` "Roles as of [number withheld] November [number withheld] … Diagram as of [number withheld] November [number withheld]".
   - Vorschlag: "Roles as of November [number withheld], [number withheld] … Diagram as of November [number withheld], [number withheld]". Die Stelle muss in allen drei Dateien gleich geändert werden. Bei `index.html` und `site_template.html` liegt sie im Abschnitt `#agents`, also im Schreibbereich.

[number withheld]. **Abkürzung PI vor ihrer Erklärung (`docs/ai-usage.html`).**
   - Im Satz "PASS means reviewers found no defect; … ESCALATE sends an issue to the PI for a decision" steht PI. Die Erklärung folgt erst in der nächsten Überschrift "Principal investigator (PI) events".
   - Vorschlag: im PASS-Satz "to the principal investigator (PI)" schreiben und die Überschrift auf "PI events" kürzen. Alternativ die Erklärung im ersten Absatz der Seite einführen. Nach der Kartenvorgabe müssen Abkürzungen beim ersten Auftreten ausgeschrieben sein.

[number withheld]. **Britische Schreibweise in einem Kartentitel.**
   - `process/CARD_INDEX.md:17` und der entsprechende Eintrag in `CARD_INDEX.csv:12` (T011) enthalten "winsorising".
   - Vorschlag: "winsorizing". Der Titel ist als "original English" markiert, steht aber in einer neuen Datei und gehört zur durchgehend amerikanischen Variante. Die Titel in den historischen Karten bleiben unverändert.

[number withheld]. **Spaltenüberschrift im Kartenverzeichnis irreführend (`CARD_INDEX.md:5`).**
   - Die Spalten heißen "ID | English title | Title | Status". Die dritte Spalte enthält nur "translated" oder "original English", also die Herkunft des Titels.
   - Vorschlag: Überschrift "Title origin" (oder "Title source"). Der Status "not recorded" (T085–T087, T089, T092) sollte in der Einleitung des Index in einem Satz erklärt werden ("no entry in the public approval log"). `README_EN.md` erklärt ihn bereits, der Index selbst nicht.

[number withheld]. **Schreibweise der Review-Ergebnisse uneinheitlich.**
   - Auf `docs/architecture.html:[number withheld]` und `docs/index.html:[number withheld]` steht "Rework returns to the worker and escalation goes to the PI". Auf `ai-usage.html` und in `README_EN.md` heißen die Ergebnisse dagegen PASS / REWORK / ESCALATE.
   - Vorschlag: "REWORK returns to the worker and ESCALATE goes to the PI".

[number withheld]. **Hinweis zu "PLAN" auf `architecture.html`.**
   - Im Knoten "PLAN card with scope…" wird PLAN nicht erklärt. Die Erklärung steht nur auf der Startseite.
   - Vorschlag: im Knotentext "PLAN (drafted, not yet approved)" ergänzen.

[number withheld]. **Kleinigkeiten (optional).**
   - `code/fetch/akshare_coverage_test.py:8`: typografischer Apostroph in "this file’s directory" mitten in einem sonst ASCII-Docstring. Vorschlag: "this file's".
   - `ai-usage.html`: "tokens" und "Antigravity" werden nicht erklärt. Ein Halbsatz "tokens (units of text processed by a model)" würde helfen.

[number withheld]. **Hinweis, keine Sprachaufgabe (Konsistenz-Rolle).**
   - Die Startseite zeigt "[number withheld] Task cards" (`index.html:[number withheld]`), das Kartenverzeichnis nennt [number withheld] öffentliche Karten (Bericht: "[number withheld] public cards").
   - Die Differenz sollte im Index oder auf der Startseite kurz erklärt werden, etwa über nicht veröffentlichte oder fehlende Nummern wie T065 und T075.
   - Der Link "Process guide" auf der Startseite (`index.html:[number withheld]`) zeigt auf `process/README.md`. Für Leser, die den englischen Leitfaden suchen, wäre `process/README_EN.md` der passendere Einstieg.

## Abnahmekriterien

[number withheld]. Kein Deutsch außerhalb historischer Prozessdateien und dokumentierter Datenfelder: **belegt erfüllt, soweit meine Rolle betroffen ist.**
   - Eine Stichprobensuche in allen geänderten und neuen Textdateien fand deutsche Wörter nur an folgenden Stellen:
     - R-Variable `und` in `16_pilot_magnitude.R:131–138` und `18_crossers_coding.R:73–80`. Das ist Code, kein Kommentar.
     - Datenstrings in `16_pilot_magnitude.R:832` und `:[number withheld]`. Sie sind im Datenhinweis dokumentiert.
     - Laufzeitmeldungen in `akshare_coverage_test.py` (Zeilen [number withheld], [number withheld], [number withheld] u. a.). Auch sie sind im Datenhinweis dokumentiert.
     - Die Glossarzeile `README_EN.md:17`.
   - In `T097_language_hits.csv` gibt es keine Zeile der Klasse `open`.
   - Die Klassenzuordnung des Skripts habe ich nicht Zeile für Zeile nachgerechnet.
   - Die Kommentare der vier Codedateien sind durchgehend verständliches, sachlich korrektes Englisch.
[number withheld]. Code-Äquivalenz und MANIFEST-Hashes: **nicht meine Rolle.**
[number withheld]. `README_EN.md` und `CARD_INDEX.csv/.md` vorhanden und verlinkt (`process/README.md:1`): **Sprache belegt in Ordnung bis auf die Befunde [number withheld]–[number withheld].** Die Vollständigkeit der Karten ist nicht meine Rolle.
[number withheld]. Prozessdateien byte-identisch zu Commit `e5b5[number withheld]c7` und Schreibbereich: **nicht meine Rolle.**
[number withheld]. Sicherheitsscan und englische Texte bestehen die Sprachprüfung: **Sprachteil teilweise.**
   - Rechtschreibung, Grammatik und Stil sind in `README_EN.md`, `handcollect/README.md`, `public_release/README.md`, `REPRODUCIBILITY.md` und den Codekommentaren ohne Fehler.
   - Die Befunde [number withheld]–[number withheld] sind noch zu beheben.
   - Der Sicherheitsscan selbst ist nicht meine Rolle.

## Nicht geprüft

- Die Links in den Dokumenten und die Funktion der HTML-Seiten, einschließlich der Handyansicht von "ESCALATE", des Diagramms und der Animation. Ich habe nur den sichtbaren Text gelesen, keine Darstellung.
- Die großen eingebetteten Datenzeilen und das JavaScript in `ai-usage.html`. Bei den dynamisch erzeugten Texten habe ich nur die Textstellen im Code gesichtet.
- `CARD_INDEX.csv` im Einzelnen; ich habe sie nur über `CARD_INDEX.md` und gezielte Suchen gelesen. Die inhaltliche Richtigkeit der Übersetzungen der Kartentitel habe ich nicht mit den deutschen Originalen abgeglichen. Die gelesenen Titel sind sprachlich korrekt.
- Die zuvor zu beanstandenden T096-Punkte (`review/T096_language.md`) habe ich nicht gegen die neuen Texte abgeglichen. Die genannten Ausschreibungen von PI, Co-PI, PLAN und SHA-[number withheld] sind auf Startseite und `architecture.html` vorhanden.
- Alles außerhalb der Sprachrolle: Stichproben, Hashes, Äquivalenzbeweise, Schreibbereich und die Git-Vergleiche gegen `e5b5[number withheld]c7`.
