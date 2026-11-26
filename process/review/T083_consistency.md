## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: PASS


## Befunde

[number withheld]. **Keine inhaltliche Inkonsistenz im geprüften Umfang festgestellt.** Die zehn Regressionskoeffizienten stimmen mit den entsprechenden T077-Werten bis auf höchstens [number withheld] × [number withheld]⁻¹⁵ Prozentpunkte überein; bei den [number withheld] Ereignisstudienpunkten beträgt die größte Abweichung [number withheld] × [number withheld]⁻¹² Prozentpunkte. Beleg: eigener lesender Vergleich von `t083_regressions.csv` mit `t077_estimates.csv` und von `t083_event_study.csv` mit `t077_dynamics.csv`.

[number withheld]. **Der T083-Bericht gibt die geprüften Ergebnisse konsistent wieder.** Die Folge [number withheld] → [number withheld] → [number withheld] → [number withheld] → [number withheld] Prozentpunkte und der Vorzeichenwechsel zwischen d und e entsprechen `t083_reconciliation.csv` und `tasks/T083_report.md:73`. Die [number withheld] Seed-Zeilen und die im Bericht genannte Spanne der neuen A-Z-p-Werte von [number withheld] bis [number withheld] stimmen mit `t083_seed_stability.csv` überein.

[number withheld]. **Die Abbildungsvorschauen sind konsistent beschriftet.** Beide zeigen dieselbe Prozentpunktskala, die in den Tabellen ausgewiesenen Firmenzahlen und eine Legende für Konfidenzintervalle und Stützungsmarkierungen. Die Markerregel und die Referenzperiode sind in `t083_figure_notes.csv` dokumentiert; die Darstellungen in den bereitgestellten PNG-Vorschauen waren lesbar.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt, soweit Konsistenz betroffen ist.** Der eigene Tabellenvergleich bestätigt für L und Z in beiden Märkten sowie für alle weiteren ausgewiesenen Outcomes die Gleichheit innerhalb der vorgegebenen Toleranz. Auch alle [number withheld] abgelegten Ereignisstudienpunkte stimmen innerhalb der Toleranz mit T077 überein.

[number withheld]. **Belegt erfüllt, soweit Konsistenz und Vollständigkeit betroffen sind.** `t083_regressions.csv` und `t083_joint_pretests.csv` enthalten jeweils zehn Kombinationen aus zwei Märkten und fünf Outcomes einschließlich der Placebos. Die Regressionstabelle weist Cluster- und T077-Bootstrapintervalle aus. Die rechnerische Gültigkeit der Inferenz ist nicht meine Rolle.

[number withheld]. **Belegt erfüllt, soweit Konsistenz und Vollständigkeit betroffen sind.** `t083_reconciliation.csv` enthält die Schritte a–e mit Schätzern, Intervallen und Fallzahlen. Der Wert für Schritt e entspricht nach Umrechnung in Prozentpunkte dem `average`-Wert in `t066_drdid.csv`; der Bericht lokalisiert den Vorzeichenwechsel zutreffend bei d → e. Die Korrektheit der Reproduktion und der Adjustierung ist Sache des Estimation Reviews.

[number withheld]. **Belegt erfüllt, soweit die Tabelle und der Bericht betroffen sind.** `t083_seed_stability.csv` enthält [number withheld] Zeilen für die vier zusätzlichen Läufe und A/HK × L/Z. Die Aussage zum unveränderten T077-Bestand beruht hier auf der vom Skript gemeldeten Eingabeprüfung; eine eigenständige historische Prüfung des gesamten Schreibbereichs ist nicht meine Rolle.

[number withheld]. **Belegt hinsichtlich der vorgelegten Vergleichs- und Sichtungsnachweise.** `t083_rework_archive_comparison.csv` dokumentiert gleiche Hashes der Ausgaben für beide Läufe und den Vorzustand. Beide PNG-Vorschauen wurden in diesem Review angesehen. Die unabhängige Prüfung der tatsächlichen Reproduzierbarkeit der Berechnung ist nicht meine Rolle.

[number withheld]. **Belegt erfüllt, soweit die Berichterstattung betroffen ist.** `tasks/T083_report.md:79–83` unterscheidet deskriptive Konzentrationsänderung und bedingte kausale Interpretation, nennt Identifikationsgrenzen und legt die outcome-informierte Fensterwahl offen. Die Wahl der Haupttextstruktur bleibt beim PI.

## Nicht geprüft

- T083 beauftragt ausdrücklich keinen Proposaltext; T083-Zahlen wurden daher nicht in `proposal/` integriert. Ein umfassender Abgleich bestehender Proposalzahlen, Tabellen, Abbildungen und Querverweise mit älteren Outputs gehört nicht zum Konsistenzumfang dieser Karte.
- Datenkonstruktion, Stichprobenfilter, algebraische und synthetische Schätztests, Kovarianzberechnung sowie tatsächliche Coverage wurden in dieser Spezialrolle nicht unabhängig beurteilt. Die Analyseskripte wurden wegen ihrer Schreibnebenwirkungen nicht ausgeführt.
- Dieser Review ist prozessunabhängig, aber nicht vollständig modellunabhängig: Karte und Konfiguration nennen Codex für Worker und Consistency Review; korrelierte Fehler derselben Modellfamilie bleiben möglich. Für die entscheidungsrelevante Schätzung bleibt ein externes menschliches Audit oder ein Audit durch eine andere Modellfamilie eine Option für den PI.