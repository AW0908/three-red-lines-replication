## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die historische Eingabebaseline weicht weiterhin ab; die dokumentierte PI-Entscheidung steht aus.** Unabhängiger SHA-[number withheld]-Abgleich bestätigt Änderungen an `state/website/website_preview.html` und `state/website/website_template.html` gegenüber `review/T093_baseline.sha256:2–3`. `public_release/release/validation/T093_SCOPE_CHECK.json:7–11` dokumentiert dieselbe Abweichung. Nach `agents/TEAM.md:43` erzwingen Eingabeänderungen ESCALATE. Die Karte ordnet die Vorlagenänderungen dem Co-PI zu und sieht eine spätere PI-Entscheidung vor (`tasks/T0[number withheld].md:[number withheld]`); daraus folgt kein Vorwurf einer unzulässigen Workeränderung. Der aktuelle Lauf beseitigt diese formale Abweichung jedoch nicht.

Weitere inhaltliche Abweichungen zwischen Website, angegebenen Outputs und den verwendeten Proposalstellen wurden im geprüften Umfang nicht gefunden.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt, soweit Konsistenz betroffen.** Die archivierte Vorlage ist bytegleich mit der aktuellen freigegebenen Vorlage. Die Website unterscheidet sich ausschließlich durch eingesetztes `DATA` und die Aufteilung mehrerer Dateiziele in einzelne Links (`public_release/docs/index.html:[number withheld]`). Der Build erzeugt diese Änderungen ausdrücklich (`public_release/release/release_tools/t0[number withheld]_site.py:[number withheld]–[number withheld]–[number withheld]`). Wortlaut und Layoutvorgaben bleiben erhalten.

[number withheld]. **Belegt erfüllt.** Sämtliche Diagrammwerte unabhängig aus den benannten CSVs rekonstruiert:
   - Entwickler: **[number withheld] / [number withheld]**, A-share-Kontrollen: **[number withheld] / [number withheld]**; jeweils [number withheld] zusammengeführte Bins, Anteilssumme [number withheld].
   - Frozen-MI-Histogramme: **[number withheld] / [number withheld]** Beobachtungen innerhalb des Darstellungsbereichs; die Compliance-Stichprobe umfasst hingegen **[number withheld] Firma-Halbjahre und [number withheld] Entwickler**. Diese Größen stimmen mit `t029_counterfactual_bunching.csv:3–4` und `t029_compliance.csv:86–89` überein.
   - Alle sieben Felder der **[number withheld]** Ergebniskartenzeilen entsprechen `docs/RESULTS_MAP.csv`.
   - Zeiträume stimmen mit `public_release/code/21_diff_bunching.R:52–53` überein.

[number withheld]. **Belegt erfüllt im genehmigten Quellenumfang.** `T093_NUMBERS.csv` enthält **[number withheld]** Prüfzeilen ohne ausgewiesenen Mismatch. Unabhängig bestätigt:
   - **[number withheld] [[number withheld]; [number withheld]]** aus `t076_hk_control.csv:6`; zusätzlich gewichteten Punktschätzer aus A-share- und HK-Ergebnissen rekonstruiert.
   - **[number withheld] % → [number withheld] %**, Differenz **[number withheld] Prozentpunkte [[number withheld]; [number withheld]]**, Placebo **[number withheld] Prozentpunkte** aus `t029_compliance.csv:86–96`.
   - Vertragsaufteilung **[number withheld]/[number withheld]/[number withheld] + [number withheld] + [number withheld] + [number withheld] = [number withheld]**, davon **[number withheld]** klassifizierbar; **[number withheld]** Übergänge, **[number withheld]** Entwickler und **κ*=[number withheld]** stimmen mit `proposal/sections/[number withheld]_preliminary_analysis.tex:[number withheld]–[number withheld]` überein. Quellenbeleg und Proposal stimmen einschließlich SHA-[number withheld] überein.
   - **[number withheld]/[number withheld]/[number withheld]/[number withheld]**, **[number withheld]** Stichtage, **[number withheld]** Vergleichsfirmen, **[number withheld]** Firmen im öffentlichen Panel und rund **[number withheld] GB** stimmen mit den angegebenen Dateien überein.
   
   Vorzeichen, Prozent-/Prozentpunkteinheiten und Schwellenrichtungen passen. Literaturkontext ist gemäß Kartenfreigabe separat als extern zitierte Angabe ausgewiesen.

[number withheld]. **Im Konsistenzumfang belegt erfüllt.** **[number withheld]** Linkziele unabhängig gegen lokale Dateien, Ordner oder Seitenanker geprüft; keine extern geladenen Ressourcen gefunden. Zwei letzte dokumentierte Pfadprüfungen liegen **[number withheld] Sekunden** auseinander (`T093_path_check.csv:8–9`). Vollständige Sicherheits- und Manifestprüfung: **nicht meine Rolle**.

[number withheld]. **Nicht erfüllt hinsichtlich historischer Eingabeintegrität**, siehe Befund [number withheld]. Der Freeze war bei beiden eigenen Prüfungen unverändert. Acht verwendete Ergebnisdateien sind zwischen Release und `replication/outputs/tables/` bytegleich. Vollständiger Vergleich aller wissenschaftlichen Dateien gegen Commit `[number withheld]ab0[number withheld]d` und umfassende Schreibbereichskontrolle: **nicht meine Rolle**.

## Nicht geprüft

- Keine Analyseskripte, Builds oder Prüfprogramme mit Schreibnebenwirkungen ausgeführt; keine Dateien geändert.
- Keine neue Prüfung der Schätzverfahren, Rohdaten oder Vertragsklassifikationen; geprüft wurde deren konsistente Wiedergabe.
- Keine HTTP-Erreichbarkeit, komprimierte ZIP-Größe oder visuelle Browserdarstellung geprüft.
- Externe Literaturangaben nicht gegen Originalquellen geprüft; kein Netz verwendet.
- Andere Proposaländerungen im Sammeldiff, insbesondere T081, nicht erneut umfassend geprüft.
- Worker und Reviewer gehören derselben Codex/GPT-Modellfamilie an. Dies ist Prozessunabhängigkeit, keine vollständige Modellunabhängigkeit; korrelierte Fehler bleiben möglich.