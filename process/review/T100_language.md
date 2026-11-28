## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


Ich habe als Language Reviewer die Sprache der geänderten LaTeX-Stellen geprüft (`review/T1[number withheld]_proposal.diff` und die eingefrorenen Dateien). Es gibt keinen sinnentstellenden Fehler, nur Kleinigkeiten.

## Befunde

[number withheld]. `proposal/tables/t076_hk_control.tex:25` (Tabellennote): Nach dem Semikolon steht „Primary HK controls pass“ mit großem „P“. Korrektur: „primary HK controls pass“.

[number withheld]. `proposal/tables/t076_hk_control.tex:25`: Dieselbe Note nennt die Schwelle „[number withheld] window observations“, zwei Sätze später aber „[number withheld] pre-window firm-half-years“. Die Karte verlangt für die Hongkong-Stützung überall „firm-half-years“. Korrektur: „[number withheld] window firm-half-years“. Dasselbe gilt für die Schwellenangabe „below [number withheld]“ in `proposal/appendix/results.tex` (Absatz zu Hongkong, neue Zeile [number withheld]–[number withheld]). Dort steht sie nur implizit, die Einheit „firm-half-years“ ist aber schon ergänzt.

[number withheld]. `proposal/sections/06_preliminary_analysis.tex:46` (Note zu Tabelle [number withheld]): „[number withheld] pre-policy developer firm-half-years in the window $L$ in the balanced regression sample“ hat zwei „in“ hintereinander. Korrektur: „…in window $L$ of the balanced regression sample“. Der Satz war schon vorher so, steht aber im eingefrorenen Stand.

[number withheld]. `proposal/tables/t061_results.tex:111–112`: Die Rollenspalte enthält jetzt „reported side by side (A-share control comparisons)“ klein geschrieben. Der Nachbareintrag „Same market“ ist groß geschrieben. Außerdem ist der Eintrag ein langes Satzfragment in einer Rollenspalte. Korrektur: „Side by side (A-share controls)“, oder alternativ „Reported side by side“ mit dem Zusatz nur in der Note.

[number withheld]. `proposal/tables/t061_results.tex`, letzte Note:
   - „Online Appendix Table~\ref{tab:t0[number withheld]_checks} … (Table~\ref{tab:t0[number withheld]_checks})“ verweist doppelt auf dieselbe Tabelle. Korrektur: die Klammer streichen.
   - „resampled independently within each subgroup itself“ ist sperrig. Korrektur: „resampled independently within each subgroup“.
   - „[[number withheld])“ steht im Textmodus. Korrektur: `$[[number withheld])$`.
   - „all and balanced developers are reported side by side (A-share control comparisons)“ ist als Parenthese unklar. Korrektur: „…are reported side by side against the A-share control“.

[number withheld]. `proposal/sections/01_introduction.tex:21`: „([number withheld] in a pre-policy placebo)“ hat keine Einheit. Das Fazit schreibt „[number withheld]~percentage points“. Korrektur: „([number withheld]~percentage points in a pre-policy placebo)“.

[number withheld]. `proposal/tables/t050_counterfactuals.tex:26` (Note): Der neue Satz „$D$ is computed from unrounded shares.“ steht direkt vor „$D$ is reported minus counterfactual compliance…“. Zwei aufeinanderfolgende Sätze beginnen so. Besser zusammenziehen: „$D$ is reported minus counterfactual compliance in percentage points (pp), computed from unrounded shares, so negative $D$ means…“.

[number withheld]. `proposal/appendix/results.tex:533` (Tabelle B4[number withheld]): Der Zelleneintrag beginnt klein mit „two-way fixed effects (TWFE) window regression“. Die übrigen Zeilen der Spalte beginnen groß („Compliance gap…“, „Audit of…“, „DR-DiD…“). Korrektur: „Two-way fixed effects (TWFE) window regression“.

[number withheld]. `proposal/tables/t099_sensitivity.tex:25`: Dort wird „Two-way fixed effects (TWFE)“ ein zweites Mal ausgeschrieben. Die erste Einführung steht in B4[number withheld] (Zeile [number withheld] in `results.tex`, vor B4[number withheld] in Zeile [number withheld]). Das ist ein Hinweis, kein Fehler. Eine Variante wäre, in B4[number withheld] nur „TWFE“ zu schreiben.

[number withheld]. Hinweis ohne Korrekturzwang: `proposal/sections/04_empirical_model.tex:15` beginnt den Satz mit dem Formelsymbol „$D$ equals…“. Eine Umstellung („The compliance gap $D$ equals…“) wäre typografisch ruhiger. Das widerspricht der Karte nicht.

[number withheld]. Inhaltlicher Hinweis, nicht meine Rolle: Die Wortwahl „classifiable terms“ in `proposal/sections/07_conclusion.tex:10` weicht von „reviewed public filings classify terms“ und „unknown terms“ in der Einleitung nur leicht ab. Das ist konsistent genug.

## Abnahmekriterien

[number withheld]. A–C umgesetzt, jeder Punkt mit Datei und Zeile belegt:
   - **Sprachlich belegt erfüllt:**
     - Placebo-Note mit „unrounded shares“ (`t050_counterfactuals.tex:26`).
     - Satz zur externen Gültigkeit (`05_context_data.tex:26`).
     - TWFE bei der ersten Nennung (`results.tex:533`).
     - „(C-LF)“ gestrichen, im ganzen Quelltext kein Rest mehr.
     - „firm-half-years“ in `[number withheld]`, `[number withheld]`, `results.tex`, `t0[number withheld]` und `t0[number withheld]`.
     - Rambachan–Roth mit `~\citep` (`[number withheld]:[number withheld]`).
     - „$D$ equals …“ (`[number withheld]:[number withheld]`).
     - „classifiable terms“ (`[number withheld]:[number withheld]`).
     - „Co-primary“ ersetzt (`t061_results.tex`).
   - **Mit Mängeln:** Befund [number withheld] (Einheit der Schwelle „[number withheld] window observations“ in `t076_hk_control.tex:25`) und Befund [number withheld] (Schreibweise im Eintrag der `t0[number withheld]`-Rollenspalte).
[number withheld]. Haupttext ≤ [number withheld] Seiten, sauberer Build, Abstract ≤ [number withheld] Wörter:
   - Abstract: `main.tex:54`, ich habe [number withheld] Wörter gezählt (erfüllt).
   - Build: `review/T100_latex.txt` meldet „übersetzt fehlerfrei“.
   - Seitenzahl von `sec:main_end`: nicht meine Rolle, nicht geprüft.
[number withheld]. Results Map, README, Prozessnachweis, `t098_check.py`:
   - Zeile [number withheld] von `RESULTS_MAP.csv` enthält B4[number withheld] (`tab:t0[number withheld]_sensitivity`).
   - `README.md` Zeile [number withheld] enthält die Endaussage ohne Zwischenstand-Satz; sprachlich einwandfrei.
   - Vollständigkeit des Prozessnachweises, Checker-Lauf und Manifest sind nicht meine Rolle.
   - Der Worker-Bericht räumt selbst ein, dass das Kriterium nur teilweise erfüllt ist.
[number withheld]. Kein Commit, Push, Tag oder Overleaf-Abgleich: nicht meine Rolle. Die Sprache der Befehlsliste im Worker-Bericht ist unauffällig.

## Nicht geprüft

- Zahlenwerte, Quelltext-gegen-Output-Abgleich, Seitenumbruch und Sichtprüfung des PDF. Ich habe nur Quelltext und Diff gelesen, nicht das gebaute PDF.
- Die gesamte Sprache der unveränderten Teile des Proposals (Abschnitte [number withheld]/[number withheld], großer Teil des Anhangs). Ich habe nur die Diff-Stellen und deren unmittelbares Umfeld geprüft.
- Die HTML-Seiten (`docs/index.html`, `docs/ai-usage.html`), die Prozesskopien und die Rollenberichte in `public_release/process/`. Das ist keine LaTeX-Sprachprüfung.
- Der Wortlaut von `AI_USAGE_LOG.md`.
- `t098_check.py`, die Manifest-Hashes und die Vollständigkeit der Archivdateien. Das gehört den Rollen consistency und data.
- Gleiche Modellfamilie: Der Worker ist Codex, ich bin Claude. Korrelierte Fehler bleiben bei Rechtschreibung und Stil möglich, vor allem bei typografischen Feinheiten wie „percent“ im Fließtext gegenüber `\%` in Tabellen.
