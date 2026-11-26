## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


Ich habe nur die Sprache geprüft. Rolle: Language Reviewer, frische Claude-Sonnet-Sitzung, dieselbe Modellfamilie wie der Co-PI (Prozessunabhängigkeit, keine Modellunabhängigkeit). Ich habe keine Datei geändert. `review/T091_latex.txt` meldet fehlerfreie Übersetzung. Es gibt keine sinnentstellenden Sprachfehler. Die sprachlichen Punkte aus der Nacharbeit vom [number withheld]. sind behoben (siehe unten). Es bleiben kleine, behebbare Mängel.

## Befunde

[number withheld]. **`proposal/sections/04_empirical_model.tex` (H3-Absatz, im Diff Z. [number withheld]): falsches Satzsubjekt und telegrafische Schrägstriche.**
   - Beleg: „H3 records the subsidiary, counterparty/type, amount/stake and seven terms: … fixed/guaranteed returns, … put/redemption rights, issuer guarantees, shareholder loans/surplus-fund draws, and exits.“ Eine Hypothese zeichnet nichts auf.
   - „issuer guarantees“ ersetzt „guarantees by the listed firm“, und „exits“ ersetzt „exit clauses“. Damit sind zwei Begriffe gewechselt.
   - Vorschlag: „The H3 audit records …“. Statt Schrägstrichen „fixed or guaranteed returns“, „put or redemption rights“, „guarantees by the listed firm“, „exit clauses“.
   - Hinweis: Der Befund liegt in der T081-Fassung des Proposals, nicht im T091-Schreibbereich. Die Korrektur gehört in die Schreibkarte.

[number withheld]. **Abkürzungen DR-DiD und ATT stehen in `04_empirical_model.tex` in der Tabelle `tab:identification` (Diff Z. [number withheld]) vor ihrer Definition (Diff Z. [number withheld]).**
   - Beleg: Das Grep zeigt `DR-DiD` und `ATT` zuerst in Zeile [number withheld], die Definition erst in Zeile [number withheld].
   - Vorschlag: In der Tabelle „Doubly robust DiD (DR-DiD)“ und „average treatment effect on the treated (ATT)“ ausschreiben oder die Tabelle hinter den Absatz setzen. Das Gleiche gilt für „ITT“ in der Überschrift von `proposal/tables/t024_rd_main.tex:5`. Es wird erst in den Notes (Z. [number withheld]) ausgeschrieben, und „RD“ (Z. [number withheld]) fehlt als Kürzel.

[number withheld]. **Minuszeichen sind uneinheitlich zwischen den beiden neu eingebundenen Tabellen.**
   - `t009_did_main.tex:69–74` setzt echte Minuszeichen (`$[number withheld]$`). `t024_rd_main.tex:67–72` setzt Bindestriche (`[number withheld]`, `[number withheld]`, `[number withheld]`, `[number withheld]`, `[number withheld]`, `[number withheld]`).
   - Vorschlag: In `t0[number withheld]` `$[number withheld]$` usw. verwenden. Das liegt an den Generatortabellen, die Anpassung gehört in die Schreibkarte, nicht in einen manuellen Eingriff.
   - Hinweis (Darstellung): t0[number withheld] zeigt sechs Nachkommastellen, t0[number withheld] vier, das Proposal im Text zwei.

[number withheld]. **`04_empirical_model.tex` (Diff Z. [number withheld]): „either the score or outcome model must be correct“ lässt „propensity“ aus.**
   - „score“ ist hier mehrdeutig, ebenso in „I fit the logistic score by inverse probability tilting“.
   - Vorschlag: „either the propensity-score or the outcome model“ und „I fit the logistic propensity score …“.

[number withheld]. **Unklare oder fragmentarische Sätze im Proposal-Text.**
   - `06_preliminary_analysis.tex` (Diff Z. [number withheld]): „mass also appears above the line, not missing mass.“ Vorschlag: „mass appears above the line instead of missing from it.“
   - `06_preliminary_analysis.tex` (Diff Z. [number withheld]): „could affect developers differently from other firms, including near [number withheld].“ Vorschlag: „including their concentration near [number withheld].“
   - `04_empirical_model.tex` (Diff Z. [number withheld]–[number withheld]): „With fitted counts … and |W| window bins, [Gleichung] measures excess count …“ Die Gleichung ist grammatisch das Subjekt, und „b“ wird nicht benannt. Vorschlag: „… the excess mass is [Gleichung], which measures …“.
   - `01_introduction.tex` (Diff Z. [number withheld]): Der Absatz beginnt mit „First,“, ohne dass „three findings“ angekündigt werden. Die Ankündigung wurde entfernt. Vorschlag: „Three findings emerge. First, …“ oder „I report three findings.“

[number withheld]. **Verbleibende Stilpunkte im Release.**
   - `README.md:142`: „Mirror word replacement does not sanitize image text or Git authors“ ist verdichtet. Vorschlag: „Word replacement in the anonymous mirror does not sanitize text in images or Git author fields.“
   - `README.md:134`: „pretrend“ steht neben „pre-trend“/„pre-policy“ im Proposal. Vorschlag: „pre-trend“.
   - `docs/REPRODUCIBILITY.md:36–38`: Die Limitations-Zellen enden mit Punkt, alle anderen Zeilen ohne. Vorschlag: einheitlich ohne Punkt.
   - `docs/index.html:[number withheld]` und `README.md:3` wiederholen denselben Satz. Das ist gewollt und kein Fehler.
   - `docs/index.html:[number withheld]`: „Decisions, reviews and AI-use record document the research.“ Das Subjekt ist uneindeutig. Vorschlag: „The decision, review and AI-use records document the research.“

[number withheld]. **Kosmetik: `proposal/sections/07_conclusion.tex` (Diff Z. [number withheld]) endet mit einem Leerzeichen nach „not proven debt-like.“** Schon im ersten Review genannt, weiter offen.

## Behoben gegenüber den früheren Sprach-Reviews

- **Startseite:** Der Einstieg „The answer matters …“ steht jetzt nach dem Satz „I investigate whether …“. „RL1“ ist am Absatzanfang definiert (`README.md:3`, `index.html:[number withheld]`). Das Dashboard und die Titel-/Summary-Dashes sind bereinigt.
- **Platzhalter:** Einheitlich „not applicable (inline)“ und „not applicable (manual)“ in README (z. B. `:[number withheld]`, `:[number withheld]`) und Startseite.
- **REPRODUCIBILITY.md:** Beide Schalter sind benannt (`:[number withheld]`). „HonestDiD was not run.“ (`:[number withheld]`) und das README (`:[number withheld]`) stimmen überein.
- **Prozesssprache:** „No commit or push was made …“, „controlled by the PI“ und „local proposal“ stehen nicht mehr in README oder Startseite.
- **`code/README.md`:** Der Fund „Run: cd replication …“ ist nicht mehr vorhanden (Grep). Auch „see memo“ und „differential advance-item missingness“ sind nicht mehr vorhanden.
- **Orthografie:** „license“ (amerikanisch) und „neighbor“ durchgehend. Keywords: fünf, innerhalb [number withheld]–[number withheld].
- **Abstract:** ca. [number withheld] Wörter nach eigener Zählung, unter dem Limit von [number withheld].

## Abnahmekriterien

Soweit sie die Sprache betreffen:

[number withheld]. Root-Struktur: nicht meine Rolle.
[number withheld]. Byte-Gleichheit/PATH_MAP: nicht meine Rolle.
[number withheld]. Abdeckung `RESULTS_MAP.csv` gegen `proposal/`: nicht meine Rolle. README-Tabelle und Startseite zeigen sprachlich einheitliche Zeilen.
[number withheld]. Vollständigkeit der Indizes: nicht meine Rolle.
[number withheld]. README ohne Ergebniszahlen: sprachlich belegt. Es gibt keine Schätzwerte im README oder auf der Startseite (Zahlen nur als Datumsangaben, Kartennummern und Dateinamen). Vollständigkeit der Vorbehalte: nicht meine Rolle.
[number withheld]. `check_release.py`/Scans: nicht meine Rolle.
[number withheld]. Schnellstart und Links: nicht meine Rolle. Der Befehl (`README.md:25`) ist sprachlich korrekt.
[number withheld]a. `docs/index.html`: fünf Kacheln vorhanden (The question, Results, Reproduce, Data & licenses, Research process), englisch, keine Ergebniszahlen. Sprache siehe Befund [number withheld].
[number withheld]. Schreibbereich: nicht meine Rolle. Die Befunde [number withheld]–[number withheld] und [number withheld] betreffen Proposal-Dateien außerhalb des T091-Schreibbereichs, die T081 betreffen. Sie sind Hinweise für die Schreibkarte, nicht für die T091-Nacharbeit.
N1. Ergebniskarte gleich Zähler ([number withheld]): nicht meine Rolle. README und Startseite führen dieselben Einträge in gleicher Schreibweise.
Zusatz Pfadkontrolle: nicht meine Rolle.

## Nicht geprüft

- **Maschinengenerierte Dateien:** `RESULTS_MAP.csv`, `MANIFEST.csv` und `release/validation/*` habe ich nicht auf Sprache geprüft. Die Meldungstexte und Docstrings in `t084_scan.py`, `t091_checks.py` und `t091_layout.py` habe ich nicht gelesen.
- **Nicht eingefrorene Index-Dateien:** `code/README.md`, `data/README.md`, `outputs/README.md`, `process/README.md`, `LICENSE-data.md` und `CITATION.cff` habe ich nur gezielt per Suche auf die früheren Befunde geprüft (siehe oben), nicht erneut vollständig gelesen.
- **Proposal:** Ich habe das Proposal nur über `review/T0[number withheld]_proposal.diff`, `main.tex`, die zwei Tabellen und `preamble.tex` (Makrodefinitionen) gelesen, nicht in der kompilierten Endfassung. Das nicht geänderte Proposal-Material habe ich nicht auf Sprache geprüft.
- **Browser:** Das Rendern von `docs/index.html` im Browser (auch mobil) und das Auflösen der Links habe ich nicht geprüft.
- **Modellabhängigkeit:** Gleiche Modellfamilie wie der Co-PI. Ein externes menschliches Lektorat bleibt als Option für das finale Paper.
