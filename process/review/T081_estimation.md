## Rolle: estimation (declared=claude, effective=claude, high, Modell=opus) – VERDICT: PASS

## Befunde

In den Änderungen dieser Runde habe ich keine Schätzfehler gefunden. Die beiden optionalen Estimation-Punkte aus Runde [number withheld] sind erledigt. Alle Schätzzahlen und Inferenzangaben, die ich geprüft habe, stimmen mit den Modell-Outputs und dem Code überein. Ich habe zwei Hinweise, keiner davon blockiert die Abnahme.

[number withheld]. **Die Zuordnung der [number withheld] Ziehungen ist jetzt eindeutig (erledigt).**
   - Text: `proposal/sections/04_empirical_model.tex:33` lautet „Firm bootstraps re-estimate bunching/accounting statistics ([number withheld] draws); reporting inverse-probability weighting (IPW), its same-sample unweighted comparison and their difference use [number withheld].“
   - Beleg [number withheld]: In `t066_reporting_same_sample_bunching.csv` steht in den Zeilen [number withheld]–[number withheld] für alle drei Methoden (weighted, unweighted, weighted_minus_unweighted) `bootstrap_draws` = [number withheld] und `valid` = [number withheld]. Die Konstante dazu ist `BH <- [number withheld]L` in `23_drdid.R:5`.
   - Beleg [number withheld] für die übrigen Bootstrap-Statistiken im Haupttext:
     - Δb [number withheld]: `t043_delta_b.csv` Z. [number withheld].
     - Frozen-MI [number withheld] [[number withheld]; [number withheld]]: `t029_counterfactual_bunching.csv` Z. [number withheld].
     - ΔΔb, HK und Robustheit: `t076_hk_control.csv` Z. [number withheld]–[number withheld], `B` = [number withheld].
     - A-Kontrollen: `t061_estimates.csv`, [number withheld].
     - Private/SOE Δb [number withheld]: `t066_ownership_bunching.csv` Z. [number withheld], [number withheld].
   - Die frühere Mehrdeutigkeit zwischen „paired comparisons“ und den gepaarten Frozen-MI-Beobachtungen ist damit beseitigt.

[number withheld]. **Der Halbsatz zur DR-DiD-Inferenz entspricht dem Code (erledigt).**
   - Text: `04_empirical_model.tex:67` lautet „Percentile intervals use [number withheld] stratified firm draws, conditional on validity (unreliable below [number withheld] percent valid).“
   - Abgleich mit dem Code:
     - `23_drdid.R:5` setzt `B <- [number withheld]L`.
     - `:[number withheld]–[number withheld]`: Firmen werden getrennt nach behandelt und Kontrolle gezogen, jeweils mit Zurücklegen. Das ist also ein stratifizierter Firmen-Bootstrap.
     - `:[number withheld]–[number withheld]` importiert `ci` aus `21_diff_bunching.R:43`. Dort stehen die Quantile [number withheld] % und [number withheld] % über den endlichen (gültigen) Ziehungen.
     - `:[number withheld]` setzt `st$valid<.[number withheld]*B` → „unreliable“.
   - Im Text steht „(bootstrap interval unreliable)“ (`06_preliminary_analysis.tex:24`). Das bleibt korrekt: Für private_SOE Y1 sind laut Vorrunde [number withheld] von [number withheld] Ziehungen gültig.

[number withheld]. **Die Präzisierung der HK-Robustheit ist numerisch und inhaltlich richtig (Hinweis, Consistency-Punkt).**
   - Text: `06_preliminary_analysis.tex:18` lautet „Controls reporting advances at every date give [number withheld] [[number withheld]], with developer data unchanged.“
   - Werte: `t076_hk_control.csv` Z. [number withheld] (`HK_delta_delta_b_no_imputation`) gibt [number withheld] [[number withheld]; [number withheld]], [number withheld]/[number withheld] gültig.
   - Die Tabellennotiz `proposal/tables/t051_robustness.tex:32` sagt dasselbe: „controls report advances at every date … developers unchanged“.
   - Ergänzung: Für diese Variante ist `control_low_support` = TRUE (Z. [number withheld]). Die Kontrollgruppe schrumpft auf [number withheld] Firmen (`t076_hk_support.csv` Z. [number withheld]–[number withheld]). Der Haupttext nennt das nicht, die Anhangstabelle schon. Das ist kein Fehler, aber Anton sollte es bei Rückfragen kennen.

[number withheld]. **T088 bleibt nach der Umformulierung korrekt.**
   - Die Fußnote in `06_preliminary_analysis.tex:70` definiert jetzt „Above×Post is end-[number withheld] RL1 above [number withheld] times post-policy“. Das passt zur Tabellennotiz in `t088_primary_table.md:16` („strictly above [number withheld]“).
   - Weitere Angaben der Fußnote:
     - OLS mit Firmen- und Halbjahres-FE.
     - Firmen-geclusterte (CR1) Standardfehler.
     - N = [number withheld] und [number withheld] Firmen, wie in Z. [number withheld].
   - [number withheld] [[number withheld]; [number withheld]] ergibt gerundet [number withheld] [[number withheld]; [number withheld]].
   - Den Faktor „roughly twice“ habe ich selbst aus `t088_descriptives.csv` nachgerechnet, mit Beobachtungsgewichten über [number withheld]H1–[number withheld]H2:
     - Gruppe über [number withheld]: [number withheld] / [number withheld] ≈ [number withheld].
     - Gruppe darunter: [number withheld] / [number withheld] ≈ [number withheld].
     - Verhältnis ≈ [number withheld].
   - „The interval includes an increase“ ist korrekt, weil die obere Grenze [number withheld] > [number withheld] ist.

Seit der PASS-Runde sind die übrigen Estimation-Inhalte unverändert:
- `eq:drdid` ist laut `revision.diff` unverändert und entspricht weiter `23_drdid.R:313–314`. Die Normierung über die IPT-Intercept-Bedingung gilt wie in der Vorrunde beschrieben.
- Die Abstract-Beschreibung von D ist korrekt: Das Einfrieren senkt die kontrafaktische Compliance, und zwar gegenüber der berichteten Compliance um [number withheld] pp.
- Die Leitzahl [number withheld] [[number withheld]; [number withheld]] ist erhalten (`t076_hk_control.csv` Z. [number withheld], Gewichte [number withheld]/[number withheld]).
- Im geänderten Text stehen keine Post-Treatment-Kontrollen und keine neuen kausalen Behauptungen.

## Abnahmekriterien

- **Runde [number withheld], Estimation [number withheld] ([number withheld] nur Reporting-IPW, gleicher Vergleich und Differenz):** belegt erfüllt (`04_empirical_model.tex:32–33`; `t066_reporting_same_sample_bunching.csv` Z. [number withheld]–[number withheld]).
- **Runde [number withheld], Estimation [number withheld] (DR-DiD-Inferenz-Halbsatz):** belegt erfüllt (`04_empirical_model.tex:67`; `[number withheld]_drdid.R:[number withheld]–[number withheld]–[number withheld]`; `21_diff_bunching.R:43`).
- **Runde [number withheld], Consistency [number withheld] (HK-Robustheit):** numerisch belegt erfüllt (siehe Befund [number withheld]). Die Formulierung beurteilt Consistency.
- **Frühere Estimation-Punkte [number withheld]–[number withheld] (Runde [number withheld]):** weiterhin erfüllt. Abstract-D, T088-Schätzer und -Stichprobe, Leitzahl [number withheld] und `eq:drdid` sind unverändert korrekt.
- **Leitplanken [number withheld]–[number withheld]:** Für meine Rolle weiterhin erfüllt. b und Fensterwahrscheinlichkeit bleiben getrennt (`tab:identification`). Annahmen und Grenzen der Vortrendtests stehen in `[number withheld]:[number withheld]`. Die gescheiterte Notch-Vorhersage, das negative DR-DiD und κ* als Benchmark bleiben erhalten (`[number withheld]:[number withheld]`).
- **Leitplanke [number withheld]:** Für alle geprüften Schätzzahlen erfüllt; zu jeder steht ein Quellkommentar direkt darüber. Die vollständige Zahleninventur ist nicht meine Rolle.
- **E3:** belegt erfüllt (siehe Befund [number withheld]).
- **E4:** belegt erfüllt. Im geänderten Text stehen keine Zahlen aus T078/T079/T080/T083; alle geprüften Werte stammen aus t0[number withheld], t0[number withheld], t0[number withheld], t0[number withheld], t0[number withheld] und t0[number withheld].
- **E1, E2-Wortzählung, Language [number withheld]–[number withheld], Layout, Schreibbereich:** nicht meine Rolle.

## Nicht geprüft

- **Keine Schätzung neu ausgeführt**, weil die Skripte Ausgaben schreiben. Geprüft habe ich, ob die Zahlen korrekt aus den Outputs übertragen sind und ob Text und Code übereinstimmen.
- **Unveränderte Passagen nicht erneut nachgerechnet:** Dose-Response-DiD, RD, κ*-Intervall, Lee-Bounds und Heckman. Sie liegen außerhalb der Änderungen dieser Runde und wurden in Vorrunden geprüft.
- **Nicht angesehen:** PDF und Layout. `review/T081_latex.txt` meldet nur „übersetzt fehlerfrei“.
- **Unabhängigkeit:**
  - Das war ein frischer, schreibgeschützter Claude-Review; der Worker war Codex.
  - Der Co-PI und die früheren Estimation-Reviews gehören zur selben Modellfamilie (Claude Opus) wie ich. Korrelierte Fehler sind deshalb möglich. Das ist Prozessunabhängigkeit, keine Modellunabhängigkeit.
  - Bevor ΔΔb, DR-DiD oder T088 kausal tragend verwendet werden, bleibt dem PI die Option eines externen Audits durch einen Menschen oder ein anderes Modell.
