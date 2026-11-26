## Rolle: estimation (declared=claude, effective=claude, medium, Modell=opus) – VERDICT: PASS

## Befunde

[number withheld]. **Kein Schätzfehler gefunden. Die Mängel aus dem Vorreview sind für die Estimation-Rolle behoben.**
   - `replication/code/33_defaults.R` hat kein vorzeitiges `quit()` mehr. Die fehlende Klammer ist ergänzt (Zeile [number withheld]: `unlist(fromJSON(...)))`). Der vollständige v2-Pfad und `run_detection_rw1()` (Zeile [number withheld]) laufen über den Kartenbefehl.
   - Ich habe den Schätzblock (Zeilen [number withheld]–[number withheld]) mit dem archivierten `tasks/T095_validation/run_rw1/33_defaults_before_rw1.R:125–202` verglichen. Er ist inhaltlich gleich. Neu ist nur die HC3-Ergänzung (Zeilen [number withheld]–[number withheld]). `vcovHC` verbraucht keine Zufallszahlen, die Bootstrap-Reihenfolge bleibt also unverändert.
   - Seed [number withheld] wird einmal gesetzt (Zeile [number withheld]). Die Bootstrap-Ziehungen erfolgen getrennt je Gruppe, [number withheld] Ziehungen, Perzentil-Intervall.

[number withheld]. **Die Hauptschätzungen sind gegenüber dem Vorreview unverändert.** Das stimmt mit der Map-Korrektur überein, die die Hauptvariante nicht berührt.
   - Primäres Distress bis [number withheld], Hauptmapping, Routenstart:
     - Raten [number withheld]/[number withheld] gegen [number withheld]/[number withheld] (`t0[number withheld]_rates_v2.csv:[number withheld]`).
     - Differenz [number withheld] mit Bootstrap-Intervall [[number withheld]; [number withheld]] und Fisher-p [number withheld] (`t095_contrasts_v2.csv:9`).
     - LPM `routeMI_route`: [number withheld], HC1-SE [number withheld], p [number withheld] (`t095_lpm_v2.csv:16`).
   - Diese Werte sind identisch mit den Zahlen im vorherigen Estimation-Review.
   - Warum die Hauptvariante unberührt bleibt:
     - Die drei korrigierten Rechtsträger waren in der Vorfassung alle `unmapped` (`state/run_archive/.../T0[number withheld]_data.log:[number withheld]`). Sie zählten also in der Hauptvariante nie.
     - 新华联 ist jetzt `parent_holding` und damit nur in der Robustheitsvariante.
[firm-specific excerpt withheld in public process copy]
     - Folgerichtig sind `t095_attributed_events_main_v2.csv`, die Klassifikation und alle vier Haupt-KM-Abbildungen laut `v2_changes.csv` bytegleich.
   - Die geänderten Hauptdateien (`firm_outcomes_main`, `rates`, `coverage`, `risk_sets`) ändern sich nachvollziehbar über die Spalte `mapped_onshore_entity`, die jede Verknüpfung zählt. Beispiel: Not below `mapped_at_risk` = [number withheld] gegenüber `main_mapped_at_risk` = [number withheld].
   - `other_uncovered` (Zeile [number withheld]) bleibt FALSE-frei: Other route hat auch nach der Korrektur keinen Link (`t0[number withheld]_coverage_v2.csv:[number withheld]`). Regel E und die Referenzgruppe Not below ändern sich deshalb nicht.

[number withheld]. **Die Worker-Aussage „nicht vollständig nachgewiesen“ zu `v2_changes.csv` ist aus Schätzsicht weitgehend aufgelöst. Ein zeilenweiser Wertevergleich fehlt aber.**
   - `v2_changes.csv` vergleicht nur Hashes. Die alten v2-CSV-Inhalte sind überschrieben und nicht als Kopie erhalten.
   - Die Zuordnung „nur durch die Map-Korrektur“ habe ich oben logisch aus Code und Eingaben hergeleitet und an den Hauptzahlen stichprobenartig belegt. Einen Wertevergleich Zelle für Zelle der Robustheitszeilen habe ich nicht gemacht.
   - Das ist kein Blocker. Es sollte aber dem PI berichtet werden: Künftig vor dem Überschreiben Kopien sichern.

[number withheld]. **Die HC3-Diagnose ist korrekt umgesetzt.**
   - Gleiche `lm`-Fits, `vcovHC(type='HC3')`, p-Wert aus der t-Verteilung mit `df.residual`.
   - Primärwert SE [number withheld], p [number withheld] (`t095_lpm_hc3_rw1.csv:16`). Kontrolle: t = [number withheld], df [number withheld], p ≈ [number withheld]. HC3 > HC1 ist bei N = [number withheld] plausibel.
   - Die Datei enthält keine Inf- oder NaN-Werte. Alle Zeilen tragen den Vermerk „added after seeing v2 results“.

[number withheld]. **Konsistenzprüfung der Startvarianten.**
   - Die LPM-Zeilen für Routenstart und gemeinsamen Start sind in der Hauptvariante identisch.
   - Das stimmt mit den Daten überein: Kein MI-Ereignis liegt zwischen Klassifikationsdatum und [number withheld] (`t095_rates_v2.csv:83`: N = [number withheld], `prior_events` = [number withheld]).
   - Die KM-Zeiten verschieben sich wie erwartet (`t095_km_v2.csv:449–457` gegenüber [number withheld]–[number withheld]).
   - Die Bootstrap-Obergrenze weicht leicht ab ([number withheld] gegenüber [number withheld]). Grund ist der fortlaufende RNG-Strom. Das ist korrekt und reproduzierbar.

[number withheld]. **Die Interpretation im Bericht entspricht den Schätzhinweisen aus dem Vorreview** (`tasks/T095_report.md`).
   - Zeile [number withheld]: bedingte Quoten mechanisch selektiert, Distress [number withheld] = [number withheld]/[number withheld] und [number withheld]/[number withheld] konstruktionsbedingt, kein Risikotest.
   - Zeile [number withheld]: Gewichte der Zerlegung als Konvention benannt.
   - Zeile [number withheld]: keine Mehrfachtestkorrektur.
   - Zeile [number withheld]: HC1 und HC3 nebeneinander.
   - Die Markttabelle (Zeilen [number withheld]–[number withheld]) stimmt Zelle für Zelle mit `t095_rates_v2.csv:23–73` überein.

## Abnahmekriterien

[number withheld]. Nicht meine Rolle (Reihenfolge der Vorab-Spezifikation).
[number withheld]. Nicht meine Rolle. Aus Schätzsicht: Die LPM-Kovariaten `rl1_2[number withheld]` und `log_ta_2[number withheld]` stammen von Ende [number withheld]. Es gibt keine Post-Treatment-Kontrollen, und die Gruppenzuordnung wird nicht aus dem Outcome gebaut.
[number withheld]. Nicht meine Rolle (Entity Map). Die Auswirkung der Map-Korrektur auf die Schätzung ist oben unter Befund [number withheld] geprüft.
[number withheld]. **Für meine Rolle belegt erfüllt.**
   - Vorhanden sind:
     - alle vier Outcomes, beide Fenster, beide Startvarianten und Mappings, all/A/HK;
     - Clopper–Pearson-Intervalle (Stichprobe [number withheld]/[number withheld] = [[number withheld]; [number withheld]]);
     - Bootstrap-Differenzen und Fisher-p;
     - KM je Gruppe mit log-log-Intervall;
     - LPM mit Markt (nur gepoolt), log TA [number withheld] und RL1 [number withheld], HC1 plus nachträglich HC3.
   - Nullergebnisse und nicht schätzbare Zellen sind ausgewiesen (`not_estimable_with_onshore_events`, `empty_detected_cell`).
   - Regel E ist umgesetzt: MI − Other ist ohne Onshore-Link als nicht schätzbar markiert. Für Delisting bleibt Other route Referenz (`t095_lpm_hc3_rw1.csv:29`).
[number withheld]. **Für meine Rolle belegt erfüllt.**
   - Die Ausgabetabellen enthalten nur Gruppenaggregate. Für die Detection-Tabelle prüft eine Assertion, dass keine `firm_id`/`name`/`entity`-Spalten vorkommen (Zeile [number withheld]).
   - Der Zweilaufvergleich liegt laut `two_run_comparison_rw2.csv` vor. Seine Ergebnisse habe ich nicht unabhängig nachgerechnet, siehe unten.

## Nicht geprüft

- R und die Analyseskripte habe ich nicht ausgeführt, weil sie Schreibnebenwirkungen haben und der Review read-only läuft. LPM-Koeffizienten, HC1/HC3-Kovarianzen und Bootstrap-Quantile habe ich nicht neu berechnet. Geprüft habe ich Code-Äquivalenz zum archivierten Stand, Übereinstimmung mit den im Vorreview verifizierten Werten und eine t-Verteilungs-Kontrolle des HC3-p-Werts.
- Kein zellweiser Wertevergleich der geänderten Robustheitszeilen gegen die alte Fassung, weil die alten Inhalte nicht erhalten sind (Befund [number withheld]).
- `two_run_comparison_rw2.csv` und `run1_hashes.csv` habe ich nicht gegen die aktuellen Dateien gehasht.
- Die KM-Abbildungen habe ich nicht visuell geprüft.
- Datenaufbereitung, Entity-Map-Richtigkeit und Sprache: nicht meine Rolle.
- Modellabhängigkeit: Dieser Review stammt von Claude (Opus [number withheld]), der Worker und die übrigen Reviewer von Codex. Das ist Prozessunabhängigkeit, keine volle Modellunabhängigkeit. Wegen kleinem N ([number withheld] MI-Firmen), vieler Zellen ohne Mehrfachtestkorrektur und der Erfassungsselektion bleibt ein externes menschliches oder anderes Modell-Audit der Inferenz eine Option für den PI, bevor Zahlen in Proposal oder Folien gehen.
