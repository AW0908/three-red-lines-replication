## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Eine nur lesbar vorgesehene Eingabe wurde während der Ausführung verändert.** Die Karte führt `AI_USAGE_LOG.md` als Eingabe und nicht im Schreibbereich (`tasks/T098.md`, „Eingaben“ und „Schreibbereich“). Der übergebene SHA-[number withheld]-Befund meldet eine Änderung seit Ausführungsbeginn. `agents/TEAM.md:43` schreibt bei Eingabeänderungen ein `ESCALATE` vor. Rework [number withheld] führt die Änderung auf Korrekturen des Co-PI zurück und weist die Entscheidung dem PI zu. Das aktuelle Original und die Prozesskopie sind bytegleich; dies ersetzt die ausstehende PI-Entscheidung zur Änderung der Eingabe nicht.

[number withheld]. **Die nach Rework [number withheld] verlangte Sichtprüfung ist nicht belegt.** Das vorgeschriebene Verzeichnis `tasks/T0[number withheld]_validation/copi_render/` fehlt. Damit lässt sich anhand der vorgesehenen Belege nicht abschließend beurteilen, ob die Gestaltung nach den letzten Änderungen unverändert ist.

[number withheld]. **Der vollständige Konsistenzabgleich ist nicht belegt.** Der gespeicherte Check meldet zwar null Zahlenfehler (`tasks/T098_validation/check_summary.json`), verlangt aber nach der Karte für Website-Zahlen nur eine Textsuche im PDF. Diese Suche belegt weder die richtige Spezifikation noch Einheit, Stichprobe oder Kontext. Die unten genannten Stichproben stimmen überein; ein vollständiger Abgleich aller Zahlen und Diagrammdaten wurde nicht abgeschlossen.

Die im früheren Consistency-Review dokumentierten Fehler bei den Skriptlinks und bei `fig:bunching_date` sind im eingefrorenen Stand behoben: `public_release/docs/index.html:[number withheld]` zerlegt die Skriptliste in einzelne Links; `public_release/docs/RESULTS_MAP.csv:5` ordnet die Abbildung dem Online-Anhang und `proposal/appendix/results.tex` zu.

## Abnahmekriterien

[number withheld]. **Teilweise belegt.** Die Results Map nennt Tabelle [number withheld] samt zugehörigen Skripten und aggregierten Outputs (`public_release/docs/RESULTS_MAP.csv:91`). Tabelle [number withheld] verweist auf das veröffentlichte Aggregat und seine Herkunft (`RESULTS_MAP.csv:9`). Die darin aufgeführten Kategorien, Beträge und Quoten stimmen bei der Stichprobe mit `proposal/sections/06_preliminary_analysis.tex` und `public_release/outputs/tables/t098_table5_aggregates.csv` überein. Die vollständige Rückverfolgung jeder Haupttext-Tabelle und -Abbildung wurde nicht abgeschlossen.

[number withheld]. **Nicht meine Rolle.** Materielle Wind-Freiheit und Datenfreigabe prüft die Data-Rolle. Der gespeicherte Sicherheitsscan meldet null Fehler; das allein ist kein vollständiger Herkunftsnachweis.

[number withheld]. **Teilweise belegt.** Der Vergleich der Website mit dem Proposal und den veröffentlichten Outputs bestätigt insbesondere den gewichteten Kontrast **[number withheld] [[number withheld]; [number withheld]]**, die Veränderung der Compliance um **[number withheld] Prozentpunkte [[number withheld]; [number withheld]]** sowie **[number withheld] von [number withheld]** Transaktionen mit klassifizierbaren Bedingungen. Die Website bezeichnet die [number withheld] Prozentpunkte als buchhalterischen Vergleich und nennt Pläne und historische Bedingungen bei den [number withheld] Transaktionen (`public_release/docs/index.html:[number withheld]–[number withheld]`; `proposal/sections/06_preliminary_analysis.tex`; `proposal/tables/t050_counterfactuals.tex`; `public_release/outputs/tables/t076_hk_control.csv`). Ein Abgleich sämtlicher Zahlen und Diagrammdaten fehlt.

[number withheld]. **Teilweise belegt; im Übrigen nicht meine Rolle.** `AI_USAGE_LOG.md` und `public_release/process/AI_USAGE_LOG.md` sind aktuell bytegleich. Die Vollständigkeit des gesamten Prozessnachweises bis zum [number withheld]. November habe ich nicht unabhängig geprüft. Zur geänderten Eingabe siehe Befund [number withheld].

[number withheld]. **Nicht abschließend prüfbar.** Der Code erzeugt für die Skriptpfade getrennte Links; der gespeicherte Linkcheck meldet null Fehler. Die geforderten Renderbelege fehlen. Die Erreichbarkeit externer Links wurde ohne Netz nicht geprüft.

[number withheld]. **PI-Entscheidung offen.** Der übergebene Schreibbereichsbefund meldet keine seit Ausführungsbeginn außerhalb des Schreibbereichs geänderten Projektdateien; die gesondert gemeldete Eingabeänderung erzwingt dennoch `ESCALATE`. Commit und Push habe ich nicht unabhängig anhand der Historie geprüft.

## Nicht geprüft

- Vollständiger Abgleich aller Proposal-Zahlen, Diagrammdaten und Results-Map-Einträge mit den jeweiligen Outputs und Spezifikationen.
- Korrektheit der Daten und Schätzungen, Filter, Kovarianzen und Wind-Freiheit; diese Aspekte liegen außerhalb der Consistency-Spezialrolle.
- Gerenderte Gestaltung nach den letzten Änderungen sowie Erreichbarkeit externer Links.
- Der schreibende Release-Check wurde in dieser lesenden Sitzung nicht erneut ausgeführt.

Die Prüfung ist prozessunabhängig, beansprucht aber keine vollständige Modellunabhängigkeit: Worker und Reviewer können derselben Modellfamilie angehören; korrelierte Fehler bleiben möglich.