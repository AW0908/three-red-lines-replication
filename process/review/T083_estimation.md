## Rolle: estimation (declared=claude, effective=claude, high, Modell=opus) – VERDICT: PASS

## Befunde

[number withheld]. **In dieser Runde haben sich die Schätzungen nicht geändert. Bewertet ist deshalb der bereits geprüfte Stand, nicht eine neue Spezifikation.**
   - **Skript:** Der eingefrorene SHA-[number withheld] von `replication/code/29_window_regression.R` ist `[number withheld]eb5[number withheld]…` (`review/T083_frozen.sha256:4`). Er stimmt mit Vorzustand, Lauf [number withheld] und Lauf [number withheld] überein (`t083_rework_archive_comparison.csv:2`).
   - **Ausgaben:** Alle Schätzausgaben haben dieselben Hashes wie im Archivvergleich: Regressionen, Event Study, Vortests, Kovarianzen, Überleitung, T066-Reproduktion, Seed-Tabelle, Ziehungen und Validierung (`t083_rework_archive_comparison.csv:3–20`, gegen `review/T083_frozen.sha256:11–37`).
   - **Zahlen der Vorrunde:** Die dort geprüften Werte stehen unverändert in den eingefrorenen Dateien.
     - A-L: β = [number withheld] pp, Cluster-p = [number withheld], Untergrenze [number withheld] pp (`t083_regressions.csv:2`).
     - Überleitung: [number withheld] → [number withheld] → [number withheld] → [number withheld] → [number withheld] pp (`t083_reconciliation.csv:2–6`).
     - Seed-p-Werte für A-Z: [number withheld], [number withheld], [number withheld] und [number withheld] (`t0[number withheld]_seed_stability.csv:[number withheld]`).
   - **Laufprotokoll:** Lauf [number withheld] meldet [number withheld]/[number withheld] Prüfungen, maximale Gleichheitsabweichung [number withheld] pp und Exitcode [number withheld] (`t083_rework_archive_run2_execution.txt:9–13`).

[number withheld]. **Ich habe die Spezifikation im unveränderten Code erneut gelesen. Sie entspricht weiterhin der Karte.**
   - **TWFE:** `Y ~ DP | firm_id + date` mit Cluster nach `firm_id` (Z. [number withheld]–[number withheld]). Gerechnet wird auf [number withheld] Stichtagen; [number withheld]H2 und [number withheld]H1 sind ausgeschlossen (Z. [number withheld]–[number withheld], [number withheld]).
   - **t-Freiheitsgrade:** G − [number withheld], also [number withheld] für A und [number withheld] für HK (`t083_regressions.csv`, Spalte `cluster_t_df`).
   - **Event Study:**
     - Zehn Interaktionen `D × [number withheld]{date = dyn_j}` mit Referenz [number withheld]H2; die Referenz fällt nicht in `dyn` (Z. [number withheld], [number withheld]–[number withheld]).
     - Der gemeinsame Vortest umfasst genau `event1–[number withheld]`, also die fünf Vorperioden [number withheld]H1–[number withheld]H1 (`t083_joint_pretests.csv`, Spalte `pre_dates`).
     - χ²/[number withheld] stimmt mit dem F-Wert von `fixest::wald` überein; die Abweichung liegt höchstens bei [number withheld] (`t083_validation.csv:16–151`).
   - **Übertragung in die CSV:** Koeffizient und SE werden über den Termnamen ausgelesen, nicht über die Position (Z. [number withheld]–[number withheld]).
   - **Unabhängige Algebraprüfung:** Die Differenz der Firmenänderungen (Post-Mittel minus Pre-Mittel, Entwickler minus Kontrollen) stimmt mit β innerhalb von [number withheld] überein (Z. [number withheld]–[number withheld]).
   - **Keine Post-Treatment-Kontrollen:** Die T066-Kovariaten stammen aus [number withheld]H2 oder früher (`t083_specification.csv`, Schlüssel `T0[number withheld]_covariates`).

[number withheld]. **Überleitung zur DR-DiD: Der Vorzeichenwechsel ist richtig verortet. Die Intervallmethoden unterscheiden sich offen ausgewiesen.**
   - **Schritt (c) gleich (a):** Die Abweichung beträgt [number withheld] (`t083_validation.csv:154`).
   - **Kleine Intervalldifferenz (a) gegen (c):** [number withheld] gegenüber [number withheld] pp. Sie entsteht, weil die Small-Sample-Korrektur von [number withheld] statt [number withheld] Zeilen ausgeht. Das ist erwartbar und ohne Belang.
   - **Unterschiedliche Intervallmethoden:** Die Schritte (a)–(d) verwenden Cluster-t-Intervalle. Schritt (e) übernimmt das akzeptierte T066-Bootstrapintervall. Die Spalte `interval_method` weist das aus; Intervallbreiten zwischen (d) und (e) sind deshalb nicht direkt vergleichbar.
   - **T066 reproduziert:** Fehler [number withheld] (`main`) und [number withheld] (`average`) (`t083_validation.csv:152–153`).

[number withheld]. **Hinweis zur Identifikation, keine Abnahmehürde.** Das A-Ergebnis für L sollte nicht ohne die Vortrend-Diagnostik gelesen werden:
   - Der gemeinsame Vortest für A-L verwirft (F-p = [number withheld]; `t083_joint_pretests.csv:2`).
   - Das simultane [number withheld]H1-Band für A-L schließt in allen vier Seed-Läufen die Null aus, zum Beispiel [[number withheld]; [number withheld]] pp (`t0[number withheld]_seed_stability.csv:[number withheld]`).
   - Der Bericht nennt die verworfenen A-Vortests (`T083_report.md:79`). Für Haupttextentscheidungen sollte der PI das gemeinsam mit dem Cluster-p von [number withheld] betrachten.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt.**
   - Alle [number withheld] TWFE-Gates und [number withheld] Event-Gates sind bestanden; die maximale Abweichung beträgt [number withheld] pp.
   - Die unabhängige Prüfung über Firmenänderungen ist ebenfalls bestanden.
   - Die Ausgaben sind bytegleich mit dem geprüften Stand.
[number withheld]. **Belegt erfüllt.**
   - Cluster-SE, t-Intervalle und p-Werte liegen für L, Z, P6[number withheld], P8[number withheld] und U in beiden Märkten vor. Die T077-Bootstrapintervalle stehen daneben (`t083_regressions.csv`).
   - χ²- und F-Vortests liegen für alle [number withheld] Kombinationen vor (`t083_joint_pretests.csv`).
   - Die fehlende Mehrfachtestkorrektur und die HK-Clusterstruktur von [number withheld] gegenüber [number withheld] Clustern sind offengelegt (`T083_report.md:71`).
[number withheld]. **Belegt erfüllt.**
   - Die Schritte (a)–(e) sind vollständig, und (e) reproduziert T066 innerhalb von [number withheld].
   - Der Wechsel liegt bei d → e und ist mit Kovariatenstruktur und Intervalllage erklärt (`T083_report.md:73`).
[number withheld]. **Belegt erfüllt.**
   - Die Seed-Tabelle hat [number withheld] Zeilen ohne fehlgeschlagene Ziehungen, alle Punktschätzer stimmen mit T077 überein.
   - Der ursprüngliche T077-Lauf (Seed [number withheld]) wird exakt reproduziert (`t083_validation.csv:155–158`).
   - Die Schutzprüfung ist als `stopifnot` umgesetzt (Z. [number withheld]–[number withheld]); laut Laufprotokoll sind alle [number withheld] geschützten Dateien unverändert.
[number withheld]. **Teilweise nicht meine Rolle.**
   - Aus Schätzsicht ist belegt, dass Skript und alle statistischen Ausgaben über Vorzustand, Lauf [number withheld] und Lauf [number withheld] bytegleich sind (`t083_rework_archive_comparison.csv`). Die drei Archive haben denselben Hash (`t083_rework_archive_hashes.csv`).
   - Archivvollständigkeit und Sichtprüfung der Abbildungen beurteilen die Rollen data und consistency.
[number withheld]. **Nicht meine Rolle.** Aus Schätzsicht sind die verlangten Inferenz- und Identifikationsgrenzen im Bericht enthalten (`T083_report.md:71–79`).

## Nicht geprüft

- **Keine eigene Ausführung:** In dieser Sitzung standen nur Lesewerkzeuge zur Verfügung. Ich habe weder R noch Python ausgeführt, die TAR-Archive nicht geöffnet und keine Member-Hashes selbst nachgerechnet.
  - Gleichheitsaussagen stützen sich auf die vom Skript geschriebenen Gate-Werte, die Vergleichs- und Hashtabellen des Workers, die Freeze-Prüfsummen und meine Lesung des Codes.
- **Abbildungen:** Die PDFs und PNG-Previews habe ich nicht visuell geprüft.
- **Coverage:** Die Coverage der Cluster-t-Intervalle bei [number withheld] behandelten HK-Clustern wurde nicht simuliert; die Karte verlangt das nicht.
- **Unabhängigkeit:**
  - Ich bin Claude Opus, der Worker ist Codex, der Co-PI ist ebenfalls Claude Opus. Das ist ein prozessunabhängiger Review, keine Modellunabhängigkeit; korrelierte Fehler mit dem Co-PI sind möglich.
  - Weil die Gewichtung im Haupttext von diesen Schätzungen abhängt, bleibt ein externes Audit durch einen Menschen oder ein anderes Modell eine Option für den PI. Das gilt besonders für die HK-Cluster-Inferenz, die A-Vortrends und die Deutung des DR-DiD-Vorzeichens.
