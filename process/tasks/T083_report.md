## Ergebnis

Der fehlende Archivnachweis aus dem Review vom [number withheld] wurde ergänzt: Zwei vollständige Läufe des unveränderten Skripts bestanden jeweils alle [number withheld] Prüfungen. Alle [number withheld] Ausgaben einschließlich Laufmanifest und PDFs sind zwischen beiden Läufen sowie gegenüber dem gesicherten Vorzustand bytegleich. Beide Laufstände und der Vorzustand sind mit je [number withheld] Dateien archiviert; [number withheld] Member-Hashes wurden geprüft und beide Abbildungen erneut gerendert und visuell kontrolliert.

## Dateien

Die folgenden [number withheld] Ausgaben wurden erneut erzeugt, mit unveränderten Bytes:

- `replication/outputs/tables/t083_regressions.csv` – TWFE, Cluster- und T077-Bootstrapintervalle.
- `replication/outputs/tables/t083_event_study.csv` – Ereignisstudienpunkte und Intervalle.
- `replication/outputs/tables/t083_event_covariance.csv` – geordnete Cluster-Kovarianzen.
- `replication/outputs/tables/t083_joint_pretests.csv` – gemeinsame Vorperiodentests aller Outcomes.
- `replication/outputs/tables/t083_reconciliation.csv` – Überleitungsschritte a–e.
- `replication/outputs/tables/t083_reconciliation_sample.csv` – Firmen, Kovariaten und Trimming.
- `replication/outputs/tables/t083_t066_reproduction.csv` – Reproduktion der T066-Schätzer.
- `replication/outputs/tables/t083_seed_stability.csv` – vier zusätzliche Bootstrapläufe.
- `replication/outputs/tables/t083_bootstrap_draws.csv` – Kontrastziehungen.
- `replication/outputs/tables/t083_dynamic_draws.csv` – gemeinsame dynamische Ziehungen.
- `replication/outputs/tables/t083_bootstrap_covariance.csv` – Bootstrap-Kovarianzen.
- `replication/outputs/tables/t083_support.csv` – Fensterstützung und Sparse-Flags.
- `replication/outputs/tables/t083_figure_notes.csv` – Bildunterschriften und Markerregeln.
- `replication/outputs/tables/t083_specification.csv` – unveränderte Spezifikation.
- `replication/outputs/tables/t083_validation.csv` – [number withheld] bestandene Prüfungen.
- `replication/outputs/tables/t083_protected_files.csv` – [number withheld] unveränderte geschützte Dateien.
- `replication/outputs/tables/t083_run_manifest.csv` – SHA-[number withheld] von Skript, Eingaben und Ausgaben.
- `replication/outputs/figures/t083_event_A.pdf` – Ereignisstudien A.
- `replication/outputs/figures/t083_event_HK.pdf` – Ereignisstudien HK.

Neu erzeugte Nachweise und aktualisierter Bericht:

- `replication/outputs/tables/t0[number withheld]_rework_archive_before.tar` – gesicherter Vorzustand einschließlich bisherigen Berichts.
- `replication/outputs/tables/t0[number withheld]_rework_archive_run1.tar` – vollständiger erster Laufstand.
- `replication/outputs/tables/t0[number withheld]_rework_archive_run2.tar` – vollständiger zweiter Laufstand.
- `replication/outputs/tables/t083_rework_archive_members.csv` – [number withheld] geprüfte Member-Hashes und Dateigrößen.
- `replication/outputs/tables/t083_rework_archive_hashes.csv` – SHA-[number withheld] der drei Archive.
- `replication/outputs/tables/t083_rework_archive_comparison.csv` – direkte Byte- und Hashvergleiche für alle [number withheld] Snapshotdateien.
- `replication/outputs/tables/t083_rework_archive_run1_execution.txt` – vollständige Ausgabe, Exitcode und Laufdauer des ersten Laufs.
- `replication/outputs/tables/t083_rework_archive_run2_execution.txt` – entsprechende Belege des zweiten Laufs.
- `replication/outputs/tables/t083_rework_archive_protocol.md` – Ablauf, Archivinhalt und lesender Prüfcode.
- `replication/outputs/tables/t083_rework_visual_qa.csv` – Sichtprüfung und Hashes von PDFs und Previews.
- `replication/outputs/figures/t083_event_A_rework_preview.png` – erneut gerenderte, visuell geprüfte A-Abbildung.
- `replication/outputs/figures/t083_event_HK_rework_preview.png` – entsprechender HK-Nachweis.
- `tasks/T083_report.md` – dieser fortgeführte Worker-Bericht.

Das Analyseskript blieb unverändert. Frühere Archive, Logs und Hashdateien bleiben erhalten; die neuen Archive enthalten jeweils den bisherigen Bericht als historische Fassung.

## Ausführung

Zweimal vollständig selbst ausgeführt, jeweils Exitcode [number withheld]; Laufzeiten [number withheld] und [number withheld] Sekunden:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Zeilen des zweiten Laufs:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Der zusätzliche Archivvergleich prüft auch das Laufmanifest: **[number withheld]/[number withheld]** Ausgaben sind bytegleich. Beide PDFs wurden mit `pdftoppm -singlefile -scale-to [number withheld] -png` gerendert und anschließend geöffnet. Poppler meldete fehlende beschreibbare Fontcache-Verzeichnisse, lieferte jedoch beide PNGs mit Exitcode [number withheld]; die Sichtprüfung zeigte keine Darstellungsfehler.

## Abnahmekriterien

[number withheld]. **Erfüllt als Worker-Selbstkontrolle.** Zehn TWFE-Kontraste und [number withheld] Ereignisstudienpunkte stimmen mit T077 überein; maximale Abweichung **[number withheld] × [number withheld]⁻¹² pp**, belegt durch die Validierungsdatei. Im balancierten Panel gilt β = (Postmittel Entwickler − Premittel Entwickler) − (Postmittel Kontrolle − Premittel Kontrolle), mit gleichen Firmen- und Stichtagsgewichten innerhalb jeder Periode. Die festen Firmeneffekte entfernen zeitkonstante Firmenunterschiede, die festen Zeiteffekte gemeinsame Stichtagsänderungen; der verbleibende Interaktionskoeffizient ist damit genau der T077-Kontrast und liefert keine zusätzliche Identifikationsvariation.

[number withheld]. **Erfüllt als Worker-Selbstkontrolle.** Regressionstabelle und Vortestdatei enthalten L, Z, P6[number withheld], P8[number withheld] und U für beide Märkte, jeweils mit Cluster-Inferenz; die Regressionstabelle stellt die T077-Bootstrapintervalle daneben. HK hat **[number withheld] behandelte gegenüber [number withheld] Kontroll-Clustern**; diese Struktur begrenzt die Verlässlichkeit asymptotischer Inferenz. A-L liegt mit Cluster-p **[number withheld]** und Intervalluntergrenze **[number withheld] pp** nahe der [number withheld]-%-Grenze. Die zehn Cluster-p-Werte und zehn gemeinsamen Vortests sind nicht für Mehrfachtests korrigiert.

[number withheld]. **Erfüllt als Worker-Selbstkontrolle.** Die Überleitungstabelle enthält a–e: **[number withheld] → [number withheld] → [number withheld] → [number withheld] → [number withheld] pp**. Der Vorzeichenwechsel liegt bei **d → e**, der bestehenden DR-DiD-Adjustierung nach dem Trimming. Bei zwei Stichtagen ergibt die Adjustierung entsprechend **[number withheld] → [number withheld] pp**. T066 wird für `main` und `average` bis auf **[number withheld] × [number withheld]⁻¹⁶** beziehungsweise **[number withheld] × [number withheld]⁻¹⁸** reproduziert. Die Kovariaten enthalten RL1 Ende [number withheld] und seine Veränderung [number withheld]H2–[number withheld]H2, also Vorperiodenfunktionen der Laufvariablen, aus der Y1 gebildet wird. Die Adjustierung verändert das geschätzte Gegenfaktum; einzelne Kovariatenbeiträge wurden nicht isoliert. **[number withheld] pp** liegt im T066-Intervall **[[number withheld]; [number withheld]] pp**; der Vorzeichenwechsel allein belegt keinen statistischen Widerspruch. T066-Intervalle werden wie ausgewiesen aus dem akzeptierten Lauf übernommen.

[number withheld]. **Erfüllt als Worker-Selbstkontrolle.** Die Seed-Tabelle enthält alle **[number withheld] Zeilen**: drei Seeds mit B = [number withheld] und einen mit B = [number withheld], jeweils A/HK × L/Z, einschließlich Intervallen, rohen und Holm-p-Werten, Vorperioden-Wald-p und simultanem [number withheld]H1-Band; keine fehlgeschlagenen Ziehungen. Alle **[number withheld]** ursprünglichen T077-L/Z-Ziehungen werden bei Seed [number withheld] auf CSV-Schreibgenauigkeit reproduziert. Der T077-A-Z-p-Wert **[number withheld]** liegt unter den vier neuen Werten **[number withheld]–[number withheld]**; der Holm-Wert beträgt bei B = [number withheld] **[number withheld]** gegenüber **[number withheld]** in T077. Aussagen am [number withheld]-%-Niveau sind laufabhängig. Alle **[number withheld]** geschützten Dateien und alle **[number withheld]** Karten-Baseline-Eingaben blieben unverändert.

[number withheld]. **Erfüllt als Worker-Selbstkontrolle; aktueller REWORK-Punkt behoben.** Beide vollständigen Laufstände sind separat aufbewahrt. Die drei Archive enthalten je **[number withheld] Dateien**: Skript, **[number withheld] Ausgaben** ([number withheld] CSVs einschließlich Manifest und zwei PDFs), Karte, Review und bisherigen Bericht. **[number withheld]/[number withheld] Member-Hashes** wurden nach erneutem Öffnen der Archive bestätigt. Alle **[number withheld]/[number withheld] Ausgaben** sind zwischen Lauf [number withheld] und [number withheld] sowie gegenüber dem Vorzustand direkt bytegleich; auch Skript und Kontext sind unverändert. Archivhashes und Einzelvergleiche sind gespeichert; die drei TAR-Dateien haben bei festen Headern denselben SHA-[number withheld] **608018f7e9b9d066328a61470fb8829e899f6d5ba492a48ef4df7a18c0ff22c3**. Beide aktuellen Abbildungen sind erneut gerendert und visuell geprüft: gemeinsame Prozentpunktskala, Firmenzahlen, Sparse-Marker und Legenden lesbar, keine abgeschnittenen oder überlagerten Inhalte. Dies sind Laufbelege; der formale Candidate-Freeze und unabhängige Reviews bleiben nachgelagert.

[number withheld]. **Erfüllt hinsichtlich Berichterstattung.** β beschreibt eine Konzentrationsänderung berichteter Quoten in berichtsvollständigen Survivor-Stichproben. Eine kausale Policy-Interpretation erfordert parallele unbehandelte Trends, keine relevante Antizipation, keine Kontrollspillover oder konkurrierenden Entwicklerschocks und vergleichbare Messung. Verworfene A-Vorperiodentests, Survivor-Selektion, dünne HK-Vorperiodenstützung und unterschiedliche Vorauszahlungsimputation begrenzen diese Lesart. Die Fensterwahl war **outcome-informiert**. T077/T083 verwenden das Mittel aller sechs Vorperioden; T078 bewertet ein Post-Mittel gegenüber [number withheld]H2 und beantwortet eine andere Frage. Die Regression identifiziert weder wirtschaftliche Verschuldung noch kausale Minderheitenfinanzierung.

## Offene Fragen

- Die Wahl der Haupttextstruktur bleibt beim PI: L als Hauptregression zeigt die Änderung der Zielfensterwahrscheinlichkeit direkt in Prozentpunkten; Z ergänzt den Bezug zu zwei Placebofenstern und hängt dadurch auch von deren Entwicklung ab. Difference-in-Bunching misst modellabhängige Überschussmasse in anderen Einheiten. Alle drei Darstellungen benötigen ein begründetes Gegenfaktum; die Regressionsform allein stärkt die Identifikation nicht. Der negative, unpräzise T066-ATT gehört zur vollständigen Einordnung.
- Der ursprüngliche Ziehungsvergleich ist exakt nach CSV-Serialisierung; identische interne [number withheld]-Bit-Werte werden damit nicht nachgewiesen. Tatsächliche Intervall-Coverage und vorgelagerte Datenkonstruktion wurden in diesem Archiv-Rework nicht unabhängig auditiert.
- Erneute getrennte Reviews und PI-Abnahme stehen aus. Der Worker hat weder Kartenstatus noch Skript, Spezifikation oder Forschungsentscheidungen geändert.
- **KI-Log-Vorschlag:** „T083-Archiv-Rework: unverändertes Skript zweimal vollständig ausgeführt, je [number withheld] Prüfungen bestanden; beide Laufstände und Vorzustand mit je [number withheld] Dateien aufbewahrt, [number withheld] Member-Hashes bestätigt, alle [number withheld] Ausgaben bytegleich. Zwei PDFs erneut gerendert und visuell geprüft; [number withheld] geschützte Dateien unverändert. Unabhängiger Review und PI-Abnahme ausstehend.“