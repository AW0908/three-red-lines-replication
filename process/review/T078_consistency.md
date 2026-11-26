## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Die Sensitivitätsgrafik konnte nicht visuell geprüft werden.** `replication/outputs/figures/t078_sensitivity.pdf` enthält laut Textextraktion getrennte Markt-Panels, eine Prozentpunktachse und Legenden für beide Gitter. Der Versuch, die PDF für diesen Review als Bild darzustellen, war jedoch nicht erfolgreich. Damit konnte ich insbesondere die Lage der Intervalle, Lesbarkeit und mögliche Überlagerungen nicht unabhängig mit `t078_sensitivity.csv` vergleichen. Das ist ein Prüfdefizit, kein nachgewiesener Grafikfehler. Eine visuelle Prüfung der eingefrorenen PDF ist für PASS nachzuholen.

[number withheld]. **Im Proposal ist keine T078-Integration erkennbar.** Eine Suche in den TeX- und Bib-Dateien unter `proposal/` nach T078, HonestDiD, Rambachan und einschlägigen Sensitivitätsbezeichnungen ergab keine T078-Stelle. Ein Zahlen-, Tabellen-, Abbildungs- oder Querverweisabgleich zwischen Proposal und T078 entfällt daher; die Karte untersagt diese Integration ausdrücklich.

[number withheld]. **Die geprüften Ergebnisangaben stimmen mit den CSV-Dateien überein.** In `replication/outputs/tables/t078_original_targets.csv` stehen für A und HK [number withheld] bzw. [number withheld] Prozentpunkte gegenüber [number withheld] bzw. [number withheld] Prozentpunkten für den gepoolten T077-Vorperiodenkontrast. Die Werte und gewöhnlichen Intervalle im Ergebnisbericht sind korrekt auf zwei Dezimalstellen gerundet. Die zehn dort angegebenen robusten Intervalle entsprechen den jeweiligen [number withheld]-Punkte-Zeilen in `t078_sensitivity.csv`; Vorzeichen und Null-Einschluss stimmen. `t078_zero_inclusion.csv` weist für A bereits bei Mbar = [number withheld] und für HK erstmals bei [number withheld] einen Null-Einschluss aus.

## Abnahmekriterien

[number withheld]. **Nicht meine Rolle:** Isolation, Herkunft und Integrität der Abhängigkeiten sowie geschützte Eingaben.
[number withheld]. **Soweit Konsistenz betroffen, belegt erfüllt:** `t078_original_targets.csv` unterscheidet die referenzbasierte Zielgröße vom gepoolten T077-Kontrast. Die dort ausgewiesene Beziehung stimmt rechnerisch: [number withheld] − ([number withheld]) = [number withheld] und [number withheld] − [number withheld] = [number withheld] Prozentpunkte. Reihenfolge, Kovarianzkonstruktion und Rekonstruktion aus den Daten: nicht meine Rolle.
[number withheld]. **Nicht meine Rolle:** Validität des Autorenbeispiels und des analytischen Normalintervalls.
[number withheld]. **Soweit Konsistenz betroffen, belegt erfüllt:** `t078_sensitivity.csv` enthält je Markt beide Gitter und alle fünf Mbar-Werte; `t078_zero_inclusion.csv`, `t078_grid_convergence.csv` und `t078_solver_messages.csv` dokumentieren die entsprechenden Rasteraussagen, Endpunktdifferenzen und Warnungen. Die größte ausgewiesene Differenz beträgt [number withheld] Prozentpunkte. Die im Bericht genannten Werte stimmen mit diesen Dateien überein. Die fachliche Richtigkeit der Schätzung und Solverprüfung ist nicht meine Rolle.
[number withheld]. **Teilweise nicht prüfbar:** `t078_adoption_check.csv` dokumentiert übereinstimmende Hashwerte für beide Läufe und das Archiv, einschließlich der Grafik. Die eigenständige visuelle Prüfung der Grafik gelang nicht. Die technische Überprüfung der Reproduzierbarkeit und Eingabeintegrität ist nicht meine Rolle. Eine T078-Integration ins Proposal wurde bei der genannten Suche nicht gefunden.

## Nicht geprüft

- Die grafische Darstellung der PDF und ihre visuelle Übereinstimmung mit den CSV-Endpunkten; die Bilddarstellung war in dieser Sitzung nicht verfügbar.
- Die inhaltliche Korrektheit von Code, Daten, Stichprobenfiltern, Kovarianzen und Schätzverfahren sowie die Vollständigkeit historischer Schreibbereichsprüfungen; diese Punkte liegen außerhalb der zugewiesenen Konsistenzrolle.
- Es wurden keine Analyseskripte ausgeführt und keine Dateien verändert. Dieser Review ist prozessunabhängig; Worker und Reviewer können derselben Modellfamilie angehören und daher korrelierte Fehler teilen. Für die inferenzielle Bewertung bleibt ein externes menschliches Audit oder ein Audit durch ein anderes Modell eine Option für den PI.