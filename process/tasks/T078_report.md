## Ergebnis

Die freigegebene Offline-Übernahme von T078 wurde zweimal vollständig ausgeführt. Alle [number withheld] archivierten statistischen Artefakte einschließlich der Grafik sind zwischen beiden Läufen und gegenüber der Sicherung byteidentisch. Ein unabhängiger Estimation-Review und die PI-Abnahme stehen weiterhin aus.

**Historisches Ergebnis:** HonestDiD [number withheld] berechnet die festgelegte Rambachan–Roth-Sensitivität für A-Shares und Hongkong. A-Shares schließen null bereits bei Mbar = [number withheld] ein; HK bleibt dort positiv, schließt null aber beim nächsten geprüften Wert Mbar = [number withheld] ein. Die Ergebnisse erlauben keine robuste kausale Verschärfung des bisherigen Befundes.

**Referenz und Zielgröße:** Die Sensitivität verwendet elf zeitlich korrekt geordnete Koeffizienten: fünf Vorperioden, Referenz [number withheld]H2 ausgelassen, sechs Nach-/Übergangsperioden ab [number withheld]H1. Die Gewichte für die sechs Nachperioden sind `([number withheld], [number withheld], [number withheld], [number withheld], [number withheld], [number withheld])`: [number withheld]H1 wird als mögliche Übergangs-/Antizipationsperiode berücksichtigt, erhält aber kein Zielgewicht. Ziel ist der durchschnittliche Z-Kontrast [number withheld]H2–[number withheld]H2 relativ zu Ende [number withheld]. Dies ist nicht T0[number withheld]s Kontrast relativ zum gesamten Vorperiodendurchschnitt.

| Markt | Referenzbasierter Kontrast, pp | Gewöhnliches [number withheld]%-Normalintervall | T077: gepoolte Vorperiode, pp |
|---|---:|---|---:|
| A | [number withheld] | [[number withheld]; [number withheld]] | [number withheld] |
| HK | [number withheld] | [[number withheld]; [number withheld]] | [number withheld] |

Quelle: `t078_original_targets.csv`. Die Veränderung gegenüber T077 folgt rechnerisch der anderen Referenz; die Stichprobe wurde nicht geändert. Die zehn gemeinsamen dynamischen Koeffizienten und ihre Kovarianz stimmen mit T077 innerhalb [number withheld] überein. Die Hauptpopulationen bleiben A: [number withheld]/[number withheld] und HK: [number withheld]/[number withheld] Entwickler/Kontrollen.

**Robuste [number withheld]%-Intervalle in Prozentpunkten, [number withheld]-Punkte-Gitter:**

| Markt | Mbar | Robustes Intervall, pp | Null enthalten? |
|---|---:|---|---|
| A | [number withheld] | [[number withheld]; [number withheld]] | ja |
| A | [number withheld] | [[number withheld]; [number withheld]] | ja |
| A | [number withheld] | [[number withheld]; [number withheld]] | ja |
| A | [number withheld] | [[number withheld]; [number withheld]] | ja |
| A | [number withheld] | [[number withheld]; [number withheld]] | ja |
| HK | [number withheld] | [[number withheld]; [number withheld]] | nein |
| HK | [number withheld] | [[number withheld]; [number withheld]] | ja |
| HK | [number withheld] | [[number withheld]; [number withheld]] | ja |
| HK | [number withheld] | [[number withheld]; [number withheld]] | ja |
| HK | [number withheld] | [[number withheld]; [number withheld]] | ja |

Quelle: `t078_sensitivity.csv`; die vollständigen Ergebnisse beider Gitterauflösungen sind gespeichert. Mbar begrenzt Änderungen des unbeobachteten unbehandelten Gruppenunterschieds in den Nachperioden relativ zur größten entsprechenden Änderung zwischen aufeinanderfolgenden Vorperioden. Mbar = [number withheld] ist eine Annahme über die zulässige Gegenentwicklung, kein geschätzter tatsächlicher Störfaktor; die Unsicherheit der Vorperioden wird berücksichtigt.

Für HK liegt die erste Null-Einschließung im festgelegten Raster bei [number withheld]: Das ist eine Rastereingrenzung zwischen [number withheld] und [number withheld], keine exakt geschätzte Belastbarkeitsgrenze. Beide Auflösungen ergeben dieselbe Null-Einschluss-Aussage. Die Intervalle gelten je Markt und Annahmewert, nicht simultan über alle Märkte und Mbar-Werte.

## Dateien

- `replication/code/t078_setup.R` – historisches Setup; im Übernahmelauf nicht ausgeführt.
- `replication/code/27_honest_sensitivity.R` – Offline-Analyseskript; die Schutzliste wurde ausschließlich um die drei kartengemäßen Ausnahmen angepasst.
- `replication/outputs/tables/t078_all_grid_results.csv` – Ergebnisse aller berechneten Gitter.
- `replication/outputs/tables/t078_author_example.csv` und `t078_author_example_warnings.csv` – Autorenbeispiel und Warnungen.
- `replication/outputs/tables/t078_grid_convergence.csv` – Vergleich der Gitterauflösungen.
- `replication/outputs/tables/t078_input_coefficients.csv` und `t078_input_covariance.csv` – Koeffizienten, Gewichte und Kovarianzen.
- `replication/outputs/tables/t078_original_targets.csv` – Zielgrößen und gewöhnliche Normalintervalle.
- `replication/outputs/tables/t078_protected_files.csv` – Schutzinventar des letzten Laufs.
- `replication/outputs/tables/t078_reproducibility.csv` – historischer Reproduzierbarkeitsbeleg.
- `replication/outputs/tables/t078_sensitivity.csv` und `t078_zero_inclusion.csv` – robuste Intervalle und Rastereingrenzungen.
- `replication/outputs/tables/t078_solver_messages.csv`, `t078_specification.csv` und `t078_validation.csv` – Warnungen, Spezifikation und Validierungen.
- `replication/outputs/tables/t078_adoption_check.csv` – SHA-[number withheld]-Vergleich der beiden Übernahmeläufe mit der Sicherung.
- `replication/outputs/figures/t078_sensitivity.pdf` – Sensitivitätsgrafik mit gemeinsamer Skala.
- `replication/software/t0[number withheld]/library/` – vorhandene isolierte Paketbibliothek.
- `replication/software/t0[number withheld]/downloads/`, `downloads_manifest.csv` – historische offizielle Paketquellen mit Herkunft und Prüfsummen.
- `replication/software/t078/dependencies.csv`, `cran_binary_index.rds`, `sessionInfo.txt`, `STATUS.txt`, `setup.log`, `global_library_guard.csv` – historische Installations- und Abhängigkeitsbelege.
- `replication/software/t078/*arguments*.R.txt`, `*_function.txt`, `*_formals.txt`, `*.Rd.txt`, `installed_solvers.txt` – Aufrufe, Funktionen, Dokumentation und Solverinventar.
- `replication/software/t078/analysis_adoption_run1.log` und `analysis_adoption_run2.log` – Protokolle der vollständigen Übernahmeläufe.
- `tasks/T078_report.md` – Bericht; der Kartenstatus blieb unverändert.

## Ausführung

Der historische Lauf umfasste Setup und Analyse. Gemäß späterem Übernahmemodus wurde bei diesem Lauf **kein Setup** ausgeführt. Der tatsächliche Befehl lautete zweimal:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Die letzten Prüfzeilen beider vollständigen Läufe waren:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Danach gibt das Skript die Tabelle der [number withheld] Intervalle aus; die vollständigen Ausgaben stehen in den beiden Laufprotokollen.

## Abnahmekriterien

[number withheld]. **Erfüllt:** Die vorhandene isolierte Bibliothek enthält [number withheld] Dateien; alle stimmen per SHA-[number withheld] mit der Übernahmesicherung überein. Die historische Installation von HonestDiD [number withheld] und ihren Abhängigkeiten ist mit Herkunft und Prüfsummen dokumentiert. Im Übernahmelauf erfolgten keine Installation und kein Download.
[number withheld]. **Erfüllt:** Elf aufeinanderfolgende Halbjahreskoeffizienten mit ausgelassener Referenz und Zielgewicht null für die Übergangsperiode. Rang [number withheld], positive Eigenwerte und Rekonstruktion der gemeinsamen T077-Inputs innerhalb [number withheld] bestanden. Das referenzbasierte Ziel und T0[number withheld]s gepoolter Vorperiodenkontrast sind getrennt ausgewiesen.
[number withheld]. **Erfüllt mit offengelegten Warnungen:** Das mitgelieferte Autorenbeispiel `BCdata_EventStudy` wurde ausgeführt; Original-Normalintervalle wurden algebraisch und in beiden Einheiten validiert. Die Dokumentation gibt für den robusten Beispielaufruf keinen gedruckten numerischen Sollwert vor; zwei Endpunktwarnungen des Beispiels sind gespeichert. Dies ersetzt keinen externen Review des C-LF-Verfahrens.
[number withheld]. **Erfüllt:** Alle fünf Mbar-Werte und beide Märkte wurden mit C-LF, [number withheld] %, Seed [number withheld] und `parallel=FALSE` gerechnet. Das anfängliche Gitter von ±[number withheld] SE berührte in beiden Märkten den Rand und wurde wie vorgegeben für alle Mbar-Werte auf ±[number withheld] SE erweitert. Im endgültigen Gitter gab es keine Randberührung und keine Solverwarnungen; die maximale Endpunktdifferenz zwischen [number withheld] und [number withheld] Punkten beträgt [number withheld] pp und liegt unter [number withheld] pp. Der öffentliche Paketaufruf gibt keine zusätzlichen Solver-Statusfelder aus.
[number withheld]. **Erfüllt:** Beide vollständigen Übernahmeläufe und die Sicherung stimmen für alle [number withheld] archivierten statistischen Artefakte einschließlich PDF SHA-[number withheld]-genau überein. Je Lauf blieben [number withheld] geschützte Dateien unverändert; das zulässig abweichende Schutzinventar wurde vom Archivvergleich ausgenommen. Die Grafik wurde gerendert und visuell geprüft. Es erfolgte keine Integration in Proposal oder öffentliches Archiv.

### Übernahmeprüfung

Die Schutzliste nimmt gemäß Karte `state/terminal.log`, `state/runs.log` und `presentation/slides/` aus. Ein vor dieser Änderung versehentlich gestarteter Versuch wurde abgebrochen und zählt nicht als einer der zwei vollständigen Läufe. Die Einzelvergleiche stehen in `t078_adoption_check.csv`; die Übernahme ersetzt weder unabhängigen Review noch PI-Abnahme.

## Offene Fragen

- **Unabhängiger Review steht aus.** Technische Selbstprüfungen und das Autorenbeispiel ersetzen den Estimation-Review nicht. Die Ergebnisse sind noch kein abgenommener Hauptbefund.
- **Identifikation bleibt begrenzt.** HK hat nur [number withheld] berichtsvollständige Entwickler und dünne Zielfensterstützung vor [number withheld]; der A-Vortrend war bereits auffällig. Unterschiede bei Krise, Bankenregulierung und Messung bleiben mögliche Ursachen. Die Sensitivität beweist weder einen Null-Effekt noch einen Politik-Effekt.
- Große Mbar führen zu sehr breiten, teils über natürliche Outcomegrenzen hinausgehenden Gaussian-Intervallen. Es wurden keine nachträglichen Outcome-Restriktionen hinzugefügt.
- Beobachtete Schwellenkonzentration, rechnerische Abhängigkeit von Minderheitseigenkapital und tatsächlich schuldenähnliche Verträge bleiben unterschiedliche Evidenzarten. Letztere erfordern verknüpfte Vertragsbelege.
- Die Integration in `environment.lock`, `run_all`, Proposal oder öffentliches Paket lag nicht im Schreibbereich.
- KI-Log-Vorschlag nach Abnahme: „T078: isolierte Installation von HonestDiD [number withheld] aus CRAN; korrekte Halbjahresfolge einschließlich Übergangsperiode; Originalbeispiel, Kovarianz-, Normalintervall- und Einheitenvalidierung; Sensitivität über festes Mbar-Raster, numerische Gitterprüfung, Byteidentität und Sichtprüfung. A bereits bei Mbar = [number withheld] unpräzise, HK schließt null bei geprüftem Mbar = [number withheld] ein; unabhängiger Review separat.“