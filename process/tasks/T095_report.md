## Ergebnis

T095 wurde mit den PI-Korrekturen an der Entity-Map vollständig neu ausgeführt. Der Kartenbefehl erzeugt wieder die v2-Analyse und die nachträglichen Detection- und HC3-Diagnosen; zwei vollständige Läufe erzeugten [number withheld] verglichene Artefakte bytegleich.

Für die primäre beobachtete Distress-Differenz bis [number withheld] ist der Erfassungseffekt zentral: Die Wind-Datei enthält nur Rechtsträger mit Ereignissen. Die Ergebnisse belegen daher kein höheres tatsächliches Ausfallrisiko der MI-route-Firmen.

## Dateien

- `replication/code/33_defaults.R` – vollständiger Analysepfad, korrigierter Syntaxfehler und HC3-Diagnose.
- `replication/data/raw/manual/t095_entity_map.csv` – drei PI-Korrekturen; `PI_verified` bleibt `pending`.
- `replication/data/processed/t095_*_v2.csv` – erneut erzeugte Klassifikationen, lokale Ereigniszuordnungen, Risikomengen und Prüfdateien.
- `replication/outputs/tables/t095_*_v2.csv` – erneut erzeugte Gruppenaggregate, Kontraste, LPM- und KM-Tabellen.
- `replication/outputs/tables/t095_detection_rw1.csv` – nachträgliche Detection-Diagnosen.
- `replication/outputs/tables/t095_lpm_hc3_rw1.csv` – nachträgliche HC3-Standardfehler und p-Werte.
- `replication/outputs/figures/t095_km_*_v2.png` – acht erneut erzeugte KM-Abbildungen.
- `tasks/T095_validation/run_rw2/parse.log` – Syntaxprüfung.
- `tasks/T095_validation/run_rw2/run1.log`, `tasks/T095_validation/run_rw2/run2.log` – Protokolle der vollständigen Läufe.
- `tasks/T095_validation/run_rw2/run1_hashes.csv`, `tasks/T095_validation/run_rw2/two_run_comparison_rw2.csv` – Hashes und Vergleich der [number withheld] Artefakte.
- `tasks/T095_validation/run_rw2/v2_changes.csv` – Hashvergleich der [number withheld] ursprünglichen v2-Artefakte mit der korrigierten Fassung.
- `tasks/T095_validation/run_rw2/execution_order_rw2.log`, `tasks/T095_validation/run_rw2/schema_check_v2.csv`, `tasks/T095_validation/run_rw2/checks_rw1.csv` – Reihenfolge, Schema- und Diagnoseprüfungen.
- `tasks/T095_validation/run_rw2/protected_integrity_v2.csv`, `tasks/T095_validation/run_rw2/worker_baseline_integrity_v2.csv` – Integritätsprüfungen geschützter Dateien und Eingaben.

## Ausführung

Der exakte Kartenbefehl wurde zweimal vollständig mit Exit-Code [number withheld] ausgeführt:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgabezeilen beider Läufe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Die Syntaxprüfung bestand. Verglichen wurden die [number withheld] im ursprünglichen v2-Manifest genannten Artefakte, die beiden Diagnose-Tabellen, die Map und fünf neu erzeugte Prüfdateien; alle [number withheld] Hashes und beide Konsolenausgaben waren zwischen den abschließenden Läufen identisch.

## Abnahmekriterien

[number withheld]. **Erfüllt anhand des erhaltenen Protokolls.** `tasks/T095_validation/run_v2/execution_order_v2.log` dokumentiert die v2-Spezifikation vor erneuter Wind-Lektüre. Ihr SHA-[number withheld] lautet `1870af25433d6a671e1b1cbf3d9c3d43543f33bcba47ad12fe9dc3d8f977f23f`. Historische Zugriffe lassen sich darüber hinaus nicht unabhängig rekonstruieren.

   Vor der zweiten Ergebnissicht änderte Nachtrag [number withheld] gegenüber v1 den Mapping-Gate-Nenner und die Behandlung von Out-of-sample- und Kompositnamen; ergänzte Mutter-/Schwester-Robustheit und PI-Zuordnungshinweise; definierte das Not-below-Datum samt H1-Fallback und einen gemeinsamen Start; legte den Ersatzvergleich bei fehlender Other-route-Erfassung sowie den Exportschutz fest. Rework [number withheld] und HC3 wurden **nach Sicht auf v2-Ergebnisse ergänzt: diagnostic, not part of the pre-specification**.

[number withheld]. **Erfüllt.** Zwei gepoolte und neun stichtagsbezogene T029-Vergleiche bestanden. Die Gruppenverteilung ist:

   | Markt | MI route | Other route | Not below | Unklassifiziert | Nicht adressiert |
   |---|---:|---:|---:|---:|---:|
   | A | [number withheld] | [number withheld] | [number withheld] | [number withheld] | [number withheld] |
   | HK | [number withheld] | [number withheld] | [number withheld] | [number withheld] | [number withheld] |

   Sechs Firmen verwenden den H1-Fallback. Die fünf unklassifizierten Firmen stehen mit Gründen in `replication/data/processed/t095_unclassified_v2.csv`.

[firm-specific excerpt withheld in public process copy]

[firm-specific excerpt withheld in public process copy]

[number withheld]. **Erfüllt für die erzeugten Ausgaben, mit den unten genannten Interpretationsgrenzen.** Die Tabellen enthalten vier Outcomes, beide Fenster, beide Start- und Mappingvarianten sowie all/A/HK; leere oder nicht schätzbare Zellen sind ausgewiesen. Es gibt [number withheld] Gruppenraten, [number withheld] Kontraste, LPM-Ergebnisse und acht KM-Abbildungen. Other route hat keinen zugeordneten Onshore-Rechtsträger; der Onshore-Vergleich MI minus Other ist deshalb nicht schätzbar. MI minus Not below ist der ausdrücklich **zweitbeste Vergleich verschiedener Firmen**, keine Routenvariation.

   Hauptmapping, Routenstart, gepooltes Distress bis Ende [number withheld]: MI [number withheld]/[number withheld] = [number withheld] % [[number withheld]; [number withheld]], Not below [number withheld]/[number withheld] = [number withheld] % [[number withheld]; [number withheld]], jeweils exaktes [number withheld]%-Intervall. Die Differenz beträgt [number withheld] Prozentpunkte, Bootstrap-[number withheld]%-Intervall [[number withheld]; [number withheld]], Fisher-p = [number withheld]. Das adjustierte LPM ergibt [number withheld] mit HC1-SE [number withheld] und p = [number withheld]; die nachträgliche HC3-Diagnose ergibt SE [number withheld] und p = [number withheld].

   **Detection** bedeutet, dass die Firma irgendwo im gesamten Ereignisexport bis [number withheld] einen zugeordneten Rechtsträger hat. Für die primäre Distress-Risikomenge sind dies [number withheld]/[number withheld] MI- und [number withheld]/[number withheld] Not-below-Firmen; unter ihnen liegen die Quoten bei [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld], Fisher-p = [number withheld]. Da die Datei nur Ereignisrechtsträger enthält, sind diese bedingten Quoten mechanisch nach dem Outcome selektiert: Bis [number withheld] beschreiben sie hier den Zeitpunkt des Ereignisses; die Distress-Zellen bis [number withheld] sind [number withheld]/[number withheld] und [number withheld]/[number withheld] konstruktionsbedingt. Sie sind keine Tests tatsächlicher Risikounterschiede.

   Die deskriptive Zerlegung verwendet `p = d·q + ([number withheld]−d)·r` und die symmetrische Konvention der Mittelwerte als Gewichte: `Δp = Δd·(q̄−r̄) + d̄·Δq + ([number withheld]−d̄)·Δr`. Für primäres Distress ergibt sich [number withheld] = [number withheld] − [number withheld] + [number withheld] Prozentpunkte. Dies ist eine Rechenidentität und keine kausale Erklärung.

   Vorhandene Marktzeilen, Hauptmapping und Routenstart, jeweils MI gegenüber Not below:

   | Markt | Ende | Delisting | Any failure |
   |---|---|---|---|
   | A | [number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] |
   | HK | [number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] |
   | A | 2026-11-18 | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] |
   | HK | 2026-11-18 | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] | [number withheld]/[number withheld] gegenüber [number withheld]/[number withheld] |

   MI route ist überwiegend HK ([number withheld]/[number withheld]); A-Share- und HK-Delistings folgen unterschiedlichen Regeln. Die beobachteten Any-failure-Quoten sind in diesen kleinen Zellen für MI nicht niedriger. Das belegt weder statistische Nichtunterlegenheit noch, dass MI-Firmen häufiger scheitern.

[number withheld]. **Teilweise erfüllt.** Die zwei vollständigen Läufe sind für die oben genannten [number withheld] Artefakte bytegleich; [number withheld] geschützte Dateien und neun Baseline-Eingaben bestanden die Integritätsprüfung. Die Outputtabellen enthalten Gruppenaggregate, keine Wind-abgeleiteten Firmen- oder Rechtsträgerzeilen.

   `v2_changes.csv` weist [number withheld] von [number withheld] ursprünglichen v2-Artefakten als hashverändert aus. Die Map-Korrektur betrifft insbesondere die Mutter-/Schwester-Robustheit; eine vollständige zeilenweise Zuordnung **aller** geänderten Werte zu dieser Korrektur konnte anhand der vorhandenen ursprünglichen Hashes allein nicht nachgewiesen werden. Damit ist die Forderung, alle sonstigen v2-Ausgaben als bytegleich beziehungsweise jede Zahlenänderung als durch die Map-Korrektur verursacht nachzuweisen, **nicht vollständig erfüllt**.

## Offene Fragen

**Detection ist die erste Einschränkung.** Eine fehlende Zuordnung unterscheidet nicht zwischen fehlenden Onshore-Anleihen und fehlendem Kreditereignis; Detection kann auch auf Ereignissen nach dem jeweiligen Auswertungsfenster beruhen. Zur Auflösung wäre eine vollständige Liste aller Onshore-Anleiheemittenten der Stichprobenfirmen einschließlich solcher ohne Ereignis nötig. Eine zusätzliche Variante „detected before the start date“ wurde nicht erzeugt, da ihre Formulierung und die Behandlung früherer Ereignisse ohne zusätzliche Festlegung nicht eindeutig genug waren.

Die Routenwahl ist endogen; Firmenqualität, Partner, Region und weitere Unterschiede können die Vergleiche prägen. Die Stichproben und insbesondere Markt-Zellen sind klein, es gibt keine Mehrfachtestkorrektur, und die vorab ausgeschlossenen Ereignisse beeinflussen die jeweiligen Risikomengen. Wind erfasst hier Onshore-Ereignisse, keine Offshore-USD-Bond-Ausfälle; Distress umfasst Verlängerungen, Default nicht. Delisting ist kein harmonisiertes Insolvenzmaß. Keine Auswertung belegt schuldenähnliches Eigenkapital bei einer konkreten Firma.

Die Map ist nicht vollständig juristisch verifiziert; Mutter- und Schwesterereignisse zählen nur in der Robustheitsvariante. Vor Nutzung in Proposal oder Folien stehen Co-PI-Prüfung, regulärer Freeze, getrennte read-only Reviews und PI-Abnahme aus. Wind-abgeleitete Zeilen in `data/processed/` und `data/raw/manual/` dürfen nicht nach `public_release/` exportiert werden.

Vorschlag für das außerhalb des Schreibbereichs liegende `AI_USAGE_LOG.md`: „[number withheld], Codex Worker T095 Rework [number withheld]: vollständigen Analysepfad wiederhergestellt, PI-Map-Korrekturen umgesetzt, Detection- und HC3-Diagnosen ergänzt und zwei vollständige Läufe verglichen; Interpretation durch Ereignisdatei und kleine Stichprobe begrenzt.“