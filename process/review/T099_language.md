## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


## Befunde

Es gibt nur Kleinigkeiten. Rechtschreibung und Grammatik sind in den geänderten Stellen fehlerfrei, die Schreibweise ist durchgehend amerikanisch, und die Test-Übersetzung lief ohne Fehler (`review/T099_latex.txt`). Nichts davon ist sinnentstellend.

[number withheld]. **TWFE steht vor seiner Definition.** `proposal/appendix/results.tex:532` (Tabelle `tab:identification`) verwendet „TWFE window regression“. Ausgeschrieben wird die Abkürzung erst in `proposal/tables/t099_sensitivity.tex:25`, und diese Tabelle wird ab Zeile [number withheld] eingebunden. Im Haupttext steht „TWFE“ nirgends.
   - Vorschlag: In `results.tex:532` „Two-way fixed effects (TWFE) window regression: …“ schreiben. In `t099_sensitivity.tex:25` genügt dann „TWFE firm-half-years“.

[number withheld]. **Ungenutzte Abkürzung „C-LF“.** `t099_sensitivity.tex:65` führt „(C-LF)“ ein, danach kommt sie im ganzen Proposal nicht mehr vor.
   - Vorschlag: „(C-LF)“ streichen.

[number withheld]. **Uneinheitliche Bezeichnung für die Fallzahl in Hongkong.**
   - Die Note in `06_preliminary_analysis.tex:46` zählt „firm-half-years“ ([number withheld] gegen [number withheld]).
   - `[number withheld]:[number withheld]`, `01_introduction.tex:21` und `t051_robustness.tex:33` nennen dieselben [number withheld] „observations“ bzw. „support“.
   - Vorschlag: überall „firm-half-years“ verwenden. Das ist reine Sprache.

[number withheld]. **Abstand vor `\citep`.** In `[number withheld]:[number withheld]` steht „Rambachan--Roth sensitivity \citep{rambachanroth2[number withheld]}“. Im übrigen Text steht überall ein geschütztes Leerzeichen („~\citep“).
   - Vorschlag: „Rambachan--Roth sensitivity~\citep{rambachanroth2[number withheld]}“.

[number withheld]. **Satzbau von „D is reported minus …“.** `04_empirical_model.tex:15` („The compliance gap $D$ is reported minus frozen-minority-interest compliance“) lässt sich zunächst als „is reported“ lesen. Dasselbe gilt für `proposal/tables/t050_counterfactuals.tex` („$D$ is reported minus counterfactual compliance“).
   - Vorschlag: „$D$ equals reported minus frozen-minority-interest compliance“ bzw. „$D$ is the difference between reported and counterfactual compliance“.

[number withheld]. **Konsistenz der Begriffe im Fazit.**
   - `07_conclusion.tex:10` schreibt „known terms“. Haupttext, Abstract und Einleitung schreiben „classifiable terms“.
   - Vorschlag: „classifiable terms“.
   - Der Satz „(the pre-policy placebo gap is [number withheld]~percentage points)“ nennt die [number withheld] ohne den Bezugswert [number withheld]. Die Einleitung (`[number withheld]:[number withheld]`) formuliert „([number withheld] in a pre-policy placebo)“ klarer.
   - Vorschlag: angleichen, z. B. „([number withheld]~percentage points in the pre-policy placebo)“.

[number withheld]. **KI-Anhang, Stil der neuen Zeile.** In `proposal/appendix/ai_use.tex`, Zeile „Nov. [number withheld]-[number withheld]“, fehlt in der Spalte „How I checked“ das Subjekt: „Numbers checked at [number withheld] places against the outputs; separate reviews; …“. Alle Nachbarzeilen schreiben in der ersten Person.
   - Vorschlag: „I checked numbers at [number withheld] places against the outputs and had separate reviews run; I accepted the cards with written reasons for overrides.“
   - Im Absatz „Who verified what“ steht „the table continues the record through November [number withheld]“. Hier wäre „Table~\ref{…} continues …“ eindeutiger. Im Absatz steht kein Label, die Tabelle `longtable` in `ai_use.tex` hat aber ein Caption/Label (Zeile [number withheld]). Das Label vor dem Einsetzen prüfen.

[number withheld]. **Zahlenformat der Fallzahlen.** `t051_robustness.tex:33` schreibt „[number withheld]/[number withheld]“, „[number withheld]/[number withheld] ([number withheld])“ ohne Tausendertrenner. Text und Appendix-Tabelle B4[number withheld] schreiben „[number withheld]“, „[number withheld]“, „[number withheld]“. Das bestand schon vor T099, ist aber jetzt in derselben Tabellenfamilie sichtbar.
   - Vorschlag: „[number withheld]/[number withheld]“, „[number withheld]/[number withheld] ([number withheld])“ oder die Tabellen bewusst ohne Trenner lassen und das einheitlich tun.

**Hinweise (inhaltlich, nicht meine Rolle):**
- `t099_sensitivity.tex:29` verweist für „the six pre-policy and five post-policy endpoints“ auf `subsec:bunching_design`. Die Endpunkte nennt dort nur die Einleitung von Abschnitt [number withheld] (`[number withheld]:[number withheld]`: „[number withheld]H1–[number withheld]H2 … [number withheld]H2–[number withheld]H2“). Die Zahlen [number withheld] und [number withheld] stehen in keinem der beiden Abschnitte. Das sollte die consistency-Rolle prüfen.
- Die Fazit-Klammer „the pre-policy placebo gap is [number withheld]“ steht neben „reliance … did not detectably accelerate“. Die Zeile „Post minus placebo, D = [number withheld] [[number withheld]]“ (`t050_counterfactuals.tex`) schließt Null aus. Der Text in `[number withheld]:[number withheld]` begründet das mit der Nähe zu [number withheld]. Im Fazit bleibt die Aussage knapp und sollte inhaltlich geprüft werden.
- Einleitung `[number withheld]:[number withheld]` und `[number withheld]:[number withheld]` enthalten zwei aufeinanderfolgende „First/Second“-Aufzählungen mit unterschiedlichem Inhalt (zwei neue Maße, drei Befunde). Das ist stilistisch holprig, aber nicht falsch.

## Abnahmekriterien

Nur soweit meine Rolle betroffen ist:

[number withheld]. K1–K4 umgesetzt, Datei und Zeile im Bericht: **nicht meine Rolle** (Vollständigkeit prüft consistency). Sprachlich sind die geänderten Stellen sauber, mit den Mängeln [number withheld]–[number withheld].
[number withheld]. Haupttext höchstens [number withheld] Seiten, keine undefinierten Referenzen: **nicht prüfbar** (`sec:main_end` und Seitenzahl sind ohne Ausführung nicht lesbar). `review/T099_latex.txt` meldet nur „übersetzt fehlerfrei“.
[number withheld]. Keine neue Zahl ohne Quelle, keine Streichung eines Befunds: **nicht meine Rolle**.
[number withheld]. Kein Mirror-Link mehr, GitHub- und Projektlink korrekt: **belegt erfüllt**. `05_context_data.tex:26` enthält beide URLs und den Release `v1.[number withheld]-proposal-submission`. Im Diff und in den geprüften Dateien taucht `anonymous.[number withheld]open.science` nicht mehr auf. Ich habe nur die eingefrorenen Dateien geprüft.
[number withheld]. Kein Overleaf-Abgleich durch den Worker: **nicht meine Rolle**.

Sprachliche Teilpunkte aus den Rework-Anweisungen:
- **Abstract:** [number withheld] Wörter nachgezählt (Tilden als Verbindung gezählt, „[number withheld]~of~[number withheld]“ als drei Wörter). Entspricht der Vorgabe, und der Text steht wortgleich in `main.tex`.
- **Tabelle [number withheld]:** gleich breite zentrierte Spalten, Block-Zwischenüberschriften und kursive Blocknamen sind umgesetzt. Die Note ist linksbündig.
- **Rework-[number withheld]-Punkt [number withheld] (Sprache):**
  - „statement-based (computed from reported …)“: erfüllt, `[number withheld]:[number withheld]`.
  - „reported side by side“: erfüllt, `[number withheld]:[number withheld]`.
  - „TWFE“ beim ersten Auftreten: **nicht erfüllt**, siehe Befund [number withheld].
  - „conditional least-favorable (C-LF) confidence sets“ und „These targets differ from the pooled pre-period TWFE coefficient“: umgesetzt (Befund [number withheld]).
  - Endpunkt-Verweis: umgesetzt, aber vgl. Hinweis oben.
- **Rework-[number withheld]-Sprachpunkte:**
  - Minuszeichen im Mathematikmodus: erfüllt, in B4[number withheld] durchgängig.
  - „which argues against a simple circumvention account“ und „commercial confidentiality“: erfüllt, `[number withheld]`.
  - „wider-range grid resolutions“: erfüllt, `t099_sensitivity.tex:48`.
  - Doppelte Tabellennennung in `[number withheld]:[number withheld]`: erledigt. Die Zeile [number withheld] enthält nur noch `\end{table}`, und der Verweis steht einmal in `[number withheld]:[number withheld]`.
- **Typografie:**
  - Anführungszeichen ``…'' und `--`/`---` sind korrekt.
  - `~` steht vor `\ref` in allen geänderten Stellen.
  - `\texttt` mit maskierten Unterstrichen ist korrekt.
  - Prozentangaben: „[number withheld]~percent“ im Fließtext, `[number withheld]\%` in Tabellen. Das ist durchgängig so im Dokument.

## Nicht geprüft

- Seitenzahl, `sec:main_end` auf Seite [number withheld], Zeilenumbrüche, Overfull-Boxen und das Tabellenbild: Es lag kein PDF vor und ich darf nicht bauen. `review/T099_latex.txt` enthält nur „übersetzt fehlerfrei“.
- `agents/pi.sh`, `AI_USAGE_LOG.md`, die CSV-Dateien und `proposal/tables/t076_hk_control.tex` (soweit sie keinen Fließtext enthalten): Sie sind keine LaTeX-Prosa, und Zahlen und Quellen sind Sache von consistency.
- Sprachprüfung der nicht geänderten Teile von `appendix/results.tex`, `ai_use.tex` und `03_framework.tex`: Ich habe nur die Diff-Stellen und die direkt angrenzenden Passagen gelesen. `03_framework.tex` ist nicht eingefroren.
- Modellabhängigkeit: Der Reviewer gehört zur Claude-Familie, der Worker war Codex. Die Prüfung ist prozessunabhängig, korrelierte Fehler sind bei Zeichensetzung und Stil nicht auszuschließen.
