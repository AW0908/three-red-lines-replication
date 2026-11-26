## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Für die T078-spezifische Datenrekonstruktion fehlt ein dokumentierter synthetischer Sollwerttest.** `replication/code/27_honest_sensitivity.R:57–77` konstruiert die elf Differenzvektoren und ihre Kovarianz; ein Test dieses konkreten Rechenwegs an einem kleinen Panel mit vorab bekannten Koeffizienten und Kovarianzen ist dort nicht enthalten. Der synthetische Test in `replication/code/26_identification.R:415–440` betrifft die T077-Implementierung und deren zehn dynamische Koeffizienten. Er belegt deshalb nicht unmittelbar die zusätzliche Übergangsperiode und die gemeinsame [number withheld]×[number withheld]-Kovarianz von T078. Meine unabhängige Rekonstruktion der tatsächlichen Daten stimmt zwar sehr genau überein; der ausdrücklich verlangte synthetische Sollwerttest für den T078-Rechenweg bleibt dennoch offen. Der Test muss im zulässigen Verfahren und Schreibbereich nachgereicht werden.

[number withheld]. **Die Kovarianzdatei steht nicht unmittelbar auf der übergebenen Freeze-Liste.** `review/T078_frozen.sha256` enthält `t078_input_coefficients.csv`, aber nicht `t078_input_covariance.csv`. Der aktuelle SHA-[number withheld] der Kovarianzdatei stimmt allerdings mit dem Archiv- und Lauf-Hash in der eingefrorenen `t078_adoption_check.csv` überein (`b7[number withheld]…`). Damit ist der geprüfte Inhalt indirekt an den eingefrorenen Vergleich gebunden; für einen vollständigen unmittelbaren Freeze sollte die Kovarianzdatei beim erneuten Review aufgenommen werden.

[number withheld]. **Die HK-Messgrenze bleibt für die Dateninterpretation relevant.** `state/LIMITATIONS.md:[number withheld]` dokumentiert die Nullsetzung fehlender Vorauszahlungen und deren mögliche Wirkung auf RL1; Zeile [number withheld] nennt für die balancierte HK-Stichprobe [number withheld]/[number withheld] Kontroll- und [number withheld]/[number withheld] Entwickler-Firma-Halbjahre mit entsprechender Kennzeichnung. T078 übernimmt das bereits erzeugte RL1 aus dem T077-Panel und führt keine neue Imputation durch. Der Sensitivitätslauf behebt diese potenziell gruppenabhängige Messung nicht.

## Abnahmekriterien

[number withheld]. **Isolierte Abhängigkeiten und geschützte Eingaben:** Datenbezogen teilweise belegt. Der Offline-Code liest das gespeicherte Panel und schreibt keine Roh- oder T077-Daten (`[number withheld]_honest_sensitivity.R:[number withheld]–[number withheld]–[number withheld]`). Die gemeldete Prüfung des Schreibbereichs und der unveränderten Karteneingaben ist ein Prozessbeleg. Installationsherkunft und globale Bibliotheken sind nicht meine Rolle.

[number withheld]. **Elf Koeffizienten, Gewichte und T077-Abgleich:** **Nicht vollständig belegt**, weil der T078-spezifische synthetische Sollwerttest fehlt. Die übrigen Datenprüfungen ergaben:

   - Im primären Panel liegen für A [number withheld] Entwickler und [number withheld] Kontrollen mit jeweils [number withheld] Halbjahresbeobachtungen vor; für HK sind es [number withheld] und [number withheld]. Es gab keine doppelten Firmen-Datum-Schlüssel und keine fehlenden RL1-Werte in diesen Zeilen.
   - Die unabhängige Rekonstruktion aus dem Panel reproduziert die gespeicherten elf Koeffizienten mit maximaler Abweichung von `[number withheld]×[number withheld]⁻¹⁶` und die gespeicherte Kovarianz mit höchstens `[number withheld]×[number withheld]⁻¹⁷`. Der Vergleich der zehn gemeinsamen T077-Koeffizienten und Kovarianzelemente liegt ebenfalls innerhalb von `[number withheld]×[number withheld]⁻¹⁰`.
   - [number withheld]H2 ist die Referenz; [number withheld]H1 ist enthalten und erhält Zielgewicht null. Die fünf Zielperioden erhalten je [number withheld]. Die rekonstruierten referenzbasierten Ziele betragen [number withheld] pp für A und [number withheld] pp für HK.
   - Der Z-Code setzt die Zielregion `[[number withheld]; [number withheld])` auf [number withheld], die beiden Vergleichsregionen `[[number withheld]; [number withheld])` und `[[number withheld]; [number withheld])` auf [number withheld] und Werte außerhalb auf [number withheld]. Fehlendes RL1 würde zu fehlendem Z führen; die Vollständigkeitsprüfung bricht in diesem Fall ab (`[number withheld]_honest_sensitivity.R:[number withheld]–[number withheld]`).

[number withheld]. **Autorenbeispiel und Normalintervall:** Nicht meine Rolle; Estimation-Review erforderlich.

[number withheld]. **Mbar-Raster und numerische Sensitivität:** Nicht meine Rolle; Estimation-Review erforderlich.

[number withheld]. **Reproduzierbarkeit und Schutz der Eingaben:** Datenbezogen teilweise belegt. Die eingefrorene `t078_adoption_check.csv` dokumentiert gleiche Hashes für die statistischen Dateien beider Läufe und des Archivs. Die aktuelle Kovarianzdatei stimmt mit ihrem dort festgehaltenen Hash überein. Die Läufe wurden im Review nicht erneut ausgeführt; Grafikprüfung und vollständige Prüfung der übrigen Artefakte sind nicht meine Rolle.

## Nicht geprüft

- Die vorgelagerte Erstellung des bereits abgenommenen T077-Panels aus Rohdaten, einschließlich sämtlicher Rohdateien, Joins und ursprünglicher Ausschlussstufen, wurde nicht erneut auditiert. T078 verwendet dieses Panel als Karteneingabe.
- Die HonestDiD-Methodik, Solver, Konfidenzintervalle und Grafik wurden nicht bewertet. Für diese High-Stakes-Schätzung bleibt ein unabhängiger Estimation-Review erforderlich; ein externes menschliches oder anderes Modell-Audit ist eine zusätzliche Option für den PI.
- Der Review ist prozessunabhängig, aber nicht notwendigerweise modellunabhängig: Worker und Data Reviewer verwenden laut Karte beziehungsweise Rollenangabe Codex. Korrelierte Fehler derselben Modellfamilie bleiben möglich.