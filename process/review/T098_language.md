## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


## Befunde

Geprüft habe ich nur die Sprache. Ein sinnentstellender Fehler liegt nicht vor, daher REWORK mit Liste. Es gab keine Kommunikation mit Netz und keine Schreibzugriffe.

[number withheld]. **`public_release/docs/WITHHELD.md`, Z. [number withheld]–[number withheld]: Spalte „Script(s)“ falsch befüllt.** Die [number withheld] `S`-Zeilen zu T079 enthalten in der dritten Spalte den Code `P`, also `| … | S | P |`. Dort gehört ein Skriptname hin, etwa `code/28_contract_trace.R`. `P` steht in der Tabellenüberschrift als Grund, nicht als Skript. Korrektur: Skriptspalte füllen oder „–“ setzen.

[number withheld]. **`WITHHELD.md`, Z. [number withheld]–[number withheld] u. a.: Rework [number withheld], Punkt [number withheld] (kurze Codes) nur teilweise umgesetzt.**
   - Der lange Grundtext „Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule [number withheld]. Fields: …“ steht noch [number withheld]-mal wörtlich in der Tabelle. Ähnlich lange Wiederholungen erscheinen bei „Firm-specific Wind field or inherited Wind panel / membership“ und bei „Provenance unclear: build transcript …“.
   - Die Codes `S` und `P` werden nur für die T079-Zeilen und `t088_event_study.png` verwendet.
   - Korrektur: weitere Codes definieren (z. B. `W` = Wind field or panel membership, `L` = runner log) und die Feldlisten in eine eigene Spalte oder Datei auslagern.
   - Leere Feldlisten („Fields:  |“, Z. [number withheld], [number withheld], [number withheld], [number withheld], [number withheld], [number withheld] u. a.) enthalten ein doppeltes Leerzeichen und nichts dahinter. Korrektur: entfernen.

[number withheld]. **`WITHHELD.md`, Z. [number withheld]: Absatz zu den Codes nicht als Aufzählung.**
   - Der Absatz „Table codes: `S` = … `P` = …“ ist ein Fließtextblock mit holprigem Satz: „(through T076 plus T077); T082 build code/docs are supplied, but execution diagnostics … See process task/review records.“
   - Korrektur: zwei Aufzählungspunkte, `S` und `P`, je ein vollständiger Satz („Withheld because the file lies outside the T084 research snapshot, which covers T001–T076 and T077.“). „code/docs“ und „task/review“ ausschreiben.
   - Z. [number withheld] mischt in einem Punkt drei Aussagen. Korrektur: in zwei Punkte teilen.

[number withheld]. **`public_release/docs/RESULTS_MAP.csv` Z. [number withheld] sowie eingebettete Map in `index.html` und Vorlage: doppeltes „Withheld:“.** Die Notiz lautet „Withheld: Individual constructed RL1 points … Withheld: a scatterplot is not an aggregate.“ Korrektur: das zweite „Withheld:“ streichen oder durch „A scatterplot is not an aggregate.“ ersetzen.

[number withheld]. **Uneinheitliche Bezeichnungen in der Results Map (`RESULTS_MAP.csv`, eingebettete `DATA.map` in `index.html`).**
   - Die Beschriftungen „Figure B2[number withheld]: Window event study: A“ und „Figure B2[number withheld]: Window event study: HK“ weichen von den Bildunterschriften in `proposal/appendix/results.tex` Z. [number withheld] und [number withheld] ab. Dort steht „Window event study: A-shares“ und „Window event study: Hong Kong“. Korrektur: Bezeichnungen angleichen.
   - „Table [number withheld]: Window probability: companion comparisons“ hat einen doppelten Doppelpunkt. Korrektur: „Table [number withheld]: Window probability, companion comparisons“, falls im Proposal gleich gesetzt, sonst nur als Hinweis.

[number withheld]. **`proposal/appendix/results.tex`: Zahlenformat uneinheitlich.**
   - Z. [number withheld] schreibt „[number withheld]“, „[number withheld]“, „[number withheld]“, „[number withheld]“ ohne Tausendertrennzeichen. Z. [number withheld] schreibt „[number withheld]“, und die Startseite schreibt „[number withheld]“ (`index.html` Z. [number withheld]).
   - Korrektur: einheitlich mit Komma („[number withheld]“, „[number withheld]“, „[number withheld]“, „[number withheld]“). Das gilt auch für Z. [number withheld]/[number withheld] des Haupttextes, falls dort dieselben Zahlen vorkommen.

[number withheld]. **`results.tex`: weitere Sprachfunde.**
   - Z. [number withheld]: „preregistered primary contrast“. An allen anderen Stellen steht „pre-specified“ (Z. [number withheld], [number withheld], [number withheld]; `ai_use.tex` Z. [number withheld] hat „Pre-registered“). Korrektur: vereinheitlichen. Inhaltlicher Hinweis für den Co-PI: Gibt es eine echte Registrierung? Wenn nicht, ist „preregistered“ irreführend, und „pre-specified“ ist richtig.
   - Z. [number withheld]: „the new HK comparison follows below“. „new“ ist Entwurfsjargon. Korrektur: „the Hong Kong comparison follows below“.
   - Z. [number withheld]: „[number withheld]-[number withheld] of [number withheld]“. Korrektur: „all [number withheld] of [number withheld]“. Z. [number withheld] „[number withheld]-[number withheld] of [number withheld]“ ist als Spanne lesbar.
   - Z. [number withheld], [number withheld]: „frozen-MI“ und „MI“ stehen vor der Abkürzungsdefinition in Z. [number withheld] („minority-interest (MI)“). Das ist nur dann ein Fehler, wenn die Abkürzung nicht schon im Haupttext definiert ist. Ich habe den Haupttext nicht geprüft; Hinweis.
   - Z. [number withheld] und [number withheld]: „DR-DiD“ wird im Anhang nicht definiert (Hinweis, gleiche Einschränkung).

[number withheld]. **`public_release/docs/index.html`, kleinere Funde.**
   - Z. [number withheld]: „The subsequent change does not establish causality.“ Der Bezug von „subsequent change“ ist unklar. Korrektur: „The change after the policy does not establish causality.“
   - Z. [number withheld]: „n/a means the display has no generating script“ steht unter einer Spalte „Licensed data“, in der „n/a“ „not applicable“ bedeutet. Korrektur: „n/a means that no licensed data are involved“ oder die Spalte anders beschriften.
   - Z. [number withheld]: „Every withheld file is listed with its checksum.“ In `WITHHELD.md` gibt es keine Prüfsummenspalte. Das ist inhaltlich, nicht sprachlich, und gehört der Consistency-Rolle. Hinweis.
   - Keine Serienkommas („buybacks, guaranteed returns, put rights, guarantees and shareholder loans“, Z. [number withheld] u. a.). Das ist durchgehend einheitlich. Amerikanischer Stil bevorzugt den Oxford-Komma, ist aber hier nur Hinweis.

[number withheld]. **`site_template.html`.** Alle in Rework [number withheld] und [number withheld] verlangten Textänderungen stehen identisch in der Vorlage: Z. [number withheld], [number withheld], [number withheld], [number withheld], [number withheld], [number withheld] und [number withheld]. Keine Abweichung zur Startseite bei den geprüften Sätzen.

[number withheld]. **`REPRODUCIBILITY.md`.** Die Tabelle hat durchgehend vier Spalten, und der Fließtext steht darunter (Z. [number withheld]–[number withheld]). Ich habe keine Rechtschreib- oder Interpunktionsfehler gefunden. Die Formulierung „Inspection copy, requires withheld identifiers; redacted copy explicitly stops …“ ist verständlich.

## Abnahmekriterien

[number withheld]. Results Map vollständig: **nicht meine Rolle** (Sprache der Beschriftungen siehe Befunde [number withheld]–[number withheld]).
[number withheld]. Keine Wind-Daten, Scan ohne FAIL: **nicht meine Rolle.**
[number withheld]. Rahmung und Zahlen stimmen mit dem Proposal überein; kein „deleveraging, or only on paper?“, kein kategorisches „cosmetic“, kein Autorenname: **sprachlich belegt erfüllt.** In `index.html` stehen keine „Wilhelmi“, „Anton“ und kein „cosmetic“ als Aussage. Das CSS-Klassenkürzel `cos` ist unsichtbar; das Wort „cosmetic“ steht in `results.tex` Z. [number withheld] nur bedingt („only under the theory's assumptions“). Zahlenabgleich: nicht meine Rolle.
[number withheld]. Prozessnachweis bis [number withheld].: **nicht meine Rolle.**
[number withheld]. Gestaltung unverändert, Links gültig: **nicht meine Rolle.**
[number withheld]. Kein Commit, kein Push, keine Änderung außerhalb des Schreibbereichs: **nicht meine Rolle.**
[number withheld]. Rework-[number withheld]-Sprachpunkt [number withheld] (`WITHHELD.md` lesbar, kurze Codes): **nicht erfüllt**, siehe Befunde [number withheld]–[number withheld].
[number withheld]. Rework-[number withheld]-Sprachpunkt [number withheld] (amerikanische Datumsangaben, doppelter Satz, „This project measures“, „already includes zero“, geteilter Zuflusssatz, Beschriftungen ohne Präfix): **belegt erfüllt** in `index.html` und Vorlage. Die Datumsangaben in `index.html` Z. [number withheld] sind amerikanisch. Der Satz zur Prozessunabhängigkeit steht nur im Abschnitt „Research process“. Die zwei neuen Map-Beschriftungen haben kein Präfix.

## Nicht geprüft

- `AI_USAGE_LOG.md`: Ich habe nur nach britischen Schreibweisen gesucht (Treffer: nur „Analyses“ als Substantiv). Die Längsprüfung von Stil und Zeichensetzung des gesamten Protokolls habe ich nicht gemacht.
- `public_release/docs/RESULTS_MAP.csv`: Ich habe nur Z. [number withheld]–[number withheld] gelesen, den Rest nur über die eingebettete Map in `index.html` (Beschriftungen).
- `t084_policy.py`, `t098_check.py`, `t098_table5_aggregate.py`, `t098_table5_aggregates.csv`, `MANIFEST.csv`: Code und Daten, keine Sprachprüfung nötig.
- Die Abschnitte [number withheld]–[number withheld] des Proposals (nicht in der eingefrorenen Liste). Ob Abkürzungen im Haupttext definiert sind, konnte ich deshalb nicht belegen.
- Wirkung im Browser (Rendering, JavaScript) und externe Links.
- Gleiche Modellfamilie wie der Worker: Die Prüfung ist prozessunabhängig, nicht modellunabhängig. Korrelierte Fehler bleiben möglich, etwa beim Übersehen idiomatischer Fehler.
