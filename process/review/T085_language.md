## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


## Befunde

Nur die Sprachrolle. Es gibt keine sinnentstellenden Fehler. Die Mängel sind behebbar, daher REWORK. Inhaltliche Punkte stehen als Hinweis am Ende.

[number withheld]. **Abkürzung „pp" nicht definiert (`[number withheld]_preliminary_analysis.tex:[number withheld]`, Tabellennote Z. [number withheld]).**
   - Die Tabelle und der Text unter ihr nutzen „pp" ohne Definition. Im übrigen Text steht „percentage points" ausgeschrieben.
   - Korrektur: In der Note ergänzen „pp = percentage points", oder in Z. [number withheld] ausschreiben.

[number withheld]. **Abstract nutzt „RL1" und „missing-mass prediction" ohne Erklärung (`main.tex:54`).**
   - Die Titelseite erscheint vor der Einleitung. „RL1" ist dort nicht definiert.
   - „The missing-mass prediction fails" hat keinen Bezug, weil das Notch-Modell nicht genannt ist.
   - Korrektur: „…near the first red line (RL1)…" und „The simple notch model's missing-mass prediction fails."
   - Wortzahl nach meiner Zählung [number withheld], also unter [number withheld]. Ein Zusatz von etwa [number withheld] Wörtern bleibt zulässig.

[number withheld]. **Abstract und Einleitung stellen die Eingangsfrage nicht identisch.**
   - Abstract (`main.tex:54`): „how does compliance depend on minority interests, and are their terms observable from public filings?".
   - Einleitung (`01_introduction.tex:8`): „how does reported compliance depend on minority interests, and what can public filings reveal about their terms?".
   - Die Karte verlangt dieselbe Frage. Korrektur: Wortlaut angleichen, am besten die Einleitungsfassung mit „reported".

[number withheld]. **Fragmentsatz in `06_preliminary_analysis.tex:46`.**
   - „Event studies: Online Appendix Figures~\ref{fig:t0[number withheld]_event_A} and~\ref{fig:t0[number withheld]_event_HK}." ist ein Telegrammsatz. Die Karte verlangt, solche Fragmente aufzulösen.
   - Korrektur: „Online Appendix Figures~… and~… show the event studies."

[number withheld]. **Unklare Formulierungen in `06_preliminary_analysis.tex:46`.**
   - „the latter interval includes the former" ist mehrdeutig. Besser: „the adjusted interval contains the unadjusted estimate".
   - „is not alone a statistical contradiction" ist unidiomatisch. Besser: „does not by itself constitute a statistical contradiction".
   - „On the retained A-share sample" nennt die Fallzahl nicht, und [number withheld] weicht von den [number withheld] der Tabelle ab. Der Satz sollte kurz sagen, dass die Vergleichsstichprobe sich von der Tabellenzeile unterscheidet.

[number withheld]. **Tabellennote `tab:t0[number withheld]_window` (`[number withheld]:[number withheld]`): Begriffe ohne Antecedens.**
   - „sensitivity targets the mean …" und „the robust interval" setzen eine Sensitivitätsanalyse voraus. Weder Tabelle noch Text führen sie vorher ein.
   - Korrektur: „The sensitivity analysis for deviations from parallel trends targets …" und „the robust confidence interval".
   - Außerdem: Die Holm-Zeile (Z. [number withheld]) nennt weder Familie noch Bezug. Die Note sollte sagen, dass sie nur für $Z$ gilt.
   - „dashes indicate no Hong Kong estimate" nennt keinen Grund. Besser: „DR-DiD is estimated for A-shares only".

[number withheld]. **Zwei verschiedene HK-Fallzahlen ohne Hinweis.**
   - `[number withheld]:[number withheld]` und `[number withheld]:[number withheld]` nennen [number withheld] Beobachtungen, die Tabellennote `[number withheld]:[number withheld]` nennt [number withheld] Firmen-Halbjahre.
   - Ein Leser sieht einen Widerspruch. Ein Halbsatz würde ihn auflösen, etwa „(density sample)" und „(regression sample)".

[number withheld]. **Zwei DR-DiD-Zahlen für dasselbe Outcome ohne Verbindung.**
   - `[number withheld]:[number withheld]`: ATT [number withheld] auf Y1 in Wahrscheinlichkeitseinheiten. Tabelle: [number withheld] pp, Periodenmittel.
   - Y1 ist laut `[number withheld]:[number withheld]` das Fenster [[number withheld]), also dasselbe wie $L$. Der Text sagt nicht, dass die beiden Zahlen auf verschiedenen Vergleichsperioden beruhen (Ende [number withheld] gegen Ende [number withheld] vs. Periodenmittel).
   - Korrektur: Die Unterschiede in einem Satz benennen und auf `[number withheld]:[number withheld]` verweisen.

[number withheld]. **Kleinere Grammatik und Typografie in `04_empirical_model.tex:49`.**
   - Fehlendes Komma: „In this balanced sample, $\beta$ is …".
   - „Developer" und „Post" stehen im Text als Klartext, in der Gleichung als `\mathrm{Developer}_i`. Besser einheitlich `$\mathrm{Developer}$` und `$\mathrm{Post}$`.
   - $D$ wird zweimal definiert (`[number withheld]:[number withheld]` und `[number withheld]:[number withheld]`). Eine Definition streichen, am besten die in Z. [number withheld].
   - Der Satz in Z. [number withheld] steht vor der Beschreibung des DR-DiD in Z. [number withheld] und wirkt dort deplatziert. Besser verschieben oder in Z. [number withheld] integrieren.

[number withheld]. **Uneinheitliche Schreibweisen.**
    - „Firm-cluster interval" (Tabelle) vs. „firm-clustered F-test" (`[number withheld]:[number withheld]`), „firm-clustered intervals" (Appendix). Einheitlich „firm-clustered".
    - Intervalle in der Tabelle mit Leerzeichen („[[number withheld], [number withheld]]"), im Text ohne (`$[[number withheld]]$`). Vereinheitlichen, am besten Mathematikmodus.
    - „above the line" (`[number withheld]:[number withheld]`) vs. „above the threshold" (`[number withheld]:[number withheld]`). „Line" bezeichnet sonst die Three Red Lines. Besser „threshold".
    - `[number withheld]:[number withheld]`: „Online Appendix Figure~…; Online Appendix Figures~…" wiederholt „Online Appendix". Besser „Online Appendix Figures~\ref{fig:bunching_date} and~\ref{fig:t0[number withheld]_dates}--\ref{fig:t0[number withheld]_dates_control}".
    - Appendix-Tabelle `tab:identification`: Kopf „Statistic / population" ist Schrägstrichstil. Besser „Statistic and population".

[number withheld]. **Verwaiste Quellenkommentare (LaTeX).** Die Karte verlangt die Quelle direkt über jeder Zahl.
    - `[number withheld]:[number withheld]–[number withheld]` (Quellen für die verschobene Abbildung `f_by_date`) und `[number withheld]:[number withheld]` (Quellen für den gestrichenen Satz „The robustness checks above …") stehen jetzt über anderem Inhalt oder über Leerzeilen.
    - Mehrfache Leerzeilen in `[number withheld]:[number withheld]–[number withheld]–[number withheld]`.
    - Der Quellenkommentar für `fig:bunching_date` steht korrekt im Appendix. Die Kommentare in `[number withheld]` sollten entfernt werden.

[number withheld]. **Bib-Eintrag `rambachanroth2[number withheld]` (`references.bib`).**
    - Er ist wie gefordert mit `% UNVERIFIED` markiert, hat aber keine Band-, Heft- und Seitenangaben. Das ist unvollständig, aber durch die Karte gedeckt (Schreibregel [number withheld]: nicht raten).
    - Der PI muss ergänzen. Ich habe das nicht an der Originalquelle geprüft.

## Abnahmekriterien

[number withheld]. **Gleichung, Koeffizientenbedeutung, Annahmen, Grenzen; Zahlen wie in den Outputs:** Sprachlich im Wesentlichen erfüllt (`[number withheld]:[number withheld]–[number withheld]`). Verbleibend: Befunde [number withheld], [number withheld] und [number withheld].
   - Die Zahlenabgleiche gegen die Output-Dateien sind nicht meine Rolle.
   - Die Zahlen im Text stimmen mit dem Stand aus dem vorherigen Review überein (beim Lesen nicht verändert).
[number withheld]. **A und HK getrennt; dünne HK-Stützung, A-Vortrendablehnung sichtbar; keine kausale Überdehnung:** Sprachlich erfüllt.
   - Abstract und Einleitung formulieren deskriptiv. „sector shocks prevent attribution" ist vorsichtig.
   - Der Pretest wird in `[number withheld]:[number withheld]` und in der Tabelle als nicht-ablehnend → kein Beleg beschrieben. Das ist korrekt gehandhabt.
   - Die HK-Zahlen unterscheiden sich (Befund [number withheld]).
[number withheld]. **Haupttext höchstens [number withheld] Seiten; keine undefinierten Referenzen; keine Overfull-Boxen; Abstract ≤ [number withheld] Wörter:**
   - Overfull/Underfull: `tasks/T085_validation/build/main.log` enthält keine Treffer für „Overfull", „Underfull", „undefined" bei Referenzen. Es gibt eine Fontwarnung (SongtiSC m/it, Zeilen [number withheld] und [number withheld]).
   - Das Skript (`review/T085_latex.txt`) meldet „übersetzt fehlerfrei".
   - Abstract nach eigener Zählung: [number withheld] Wörter (belegt erfüllt).
   - Seitenzahl [number withheld]: nicht selbst geprüft (siehe unten).
[number withheld]. **Nur Dateien im Schreibbereich geändert; kein Overleaf-Abgleich:** Laut Skriptbericht erfüllt (keine Änderungen außerhalb des Schreibbereichs, [number withheld] Eingaben unverändert).
   - Der Diff `review/T0[number withheld]_proposal.diff` zeigt nur Dateien im Schreibbereich.
   - Neu gegenüber dem vorherigen Stand: Der `main.tex`-Abstract wurde geändert (jetzt im Schreibbereich).
   - Der Bib-Eintrag ist der einzige zulässige.
[number withheld]. **Zusatzpunkte der Karte (Rework [number withheld]) aus Sprachsicht:**
   - Keine internen Kartennummern im lesbaren Text: erfüllt. Meine Suche nach `T\d\d`-Mustern außerhalb von Kommentaren in `[number withheld]`, `[number withheld]`, `[number withheld]`, `main.tex` und `appendix/results.tex` fand keine Treffer.
   - [number withheld] pp mit „accounting benchmark": erfüllt im Abstract, `[number withheld]:[number withheld]` und `[number withheld]:[number withheld]`.
   - Ereignisstudien-Captions definieren alle Panels (L, Z, P6[number withheld], P8[number withheld], U) und nennen Z primär: erfüllt (Appendix, Zeilen um [number withheld]–[number withheld]).
   - Vortest benannt: erfüllt (`[number withheld]:[number withheld]` und Tabellennote).
   - $\bar M$ definiert: erfüllt in einem Satz (Tabellennote). Sprachlich siehe Befund [number withheld].
   - Eingangsfrage deskriptiv: erfüllt, aber nicht identisch formuliert (Befund [number withheld]).
[number withheld]. **Frühere Sprachpunkte (aus T081 und dem ersten Review):**
   - Schrägstriche in `[number withheld]` und der T088-Fußnote aufgelöst; „announcement and pilot" ausgeschrieben (`[number withheld]:[number withheld]`, `[number withheld]:[number withheld]`).
   - Doppelte DR-DiD-/ATT-Definition aufgelöst (`[number withheld]:[number withheld]` vs. `[number withheld]:[number withheld]`). $D$ bleibt doppelt (Befund [number withheld]).
   - Veralteter Kopfkommentar `[number withheld]:[number withheld]–[number withheld]` korrigiert.
   - Verschachtelte CI-Klammer in der Einleitung aufgelöst.

## Nicht geprüft

- **Seitenzahl [number withheld]:** Ich habe nicht selbst übersetzt. Ich habe `sec:main_end` und `main.aux` in diesem Lauf nicht neu gelesen. Der Bericht des Workers (Seite [number withheld]) und das Skriptprotokoll „übersetzt fehlerfrei" sind Wegweiser, kein eigener Beleg.
- **Zahlenabgleich gegen die CSV-Ausgaben:** nicht meine Rolle; nicht wiederholt. Insbesondere nicht neu geprüft: Z-Werte [number withheld]/[number withheld], Holm-p [number withheld], Pretest-p-Werte [number withheld]/[number withheld] und [number withheld]/[number withheld], Sensitivitätsziele [number withheld]/[number withheld], [number withheld] HK-Firmen-Halbjahre.
- **Rest des Dokuments:** Literaturteil, Rahmen, Daten, Schluss und der nicht veränderte Anhang sind nicht gelesen. Der Schluss ([number withheld] pp) und der Beitragsabsatz gehören laut Karte zu T086.
- **Event-Study-PDFs:** Die Abbildungen selbst habe ich nicht angesehen. Ich habe nur Captions und Quellenkommentare gelesen und nicht per Hash gegen `replication/outputs/figures/t083_event_*.pdf` geprüft.
- **Modellabhängigkeit:** Dieser Reviewer ist ein Claude-Modell. Der Co-PI ist ebenfalls Claude (Opus). Korrelierte Fehler in der Sprachbewertung sind möglich. Bei High-Stakes-Estimation bleibt ein externes menschliches oder anderes Modell-Audit als Option für den PI.

**Hinweise (inhaltlich, nicht meine Rolle):**
- Die Holm-Familie (welche Tests korrigiert werden) ist nicht benannt.
- Der Methodenabschnitt [number withheld] beschreibt die Sensitivitätsmethode nicht. Sie steht nur in der Tabellennote.
- Die zwei Fensterbasen ([number withheld] vs. [number withheld] HK-Beobachtungen) und die zwei DR-DiD-Werte ([number withheld] vs. [number withheld] pp) sollten von der Konsistenzrolle bestätigt werden.
