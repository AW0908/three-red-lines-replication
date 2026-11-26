## Ergebnis

Die Haichuan-Quellenzuordnung wurde berichtigt: Die FY2[number withheld]-Seiten [number withheld] und [number withheld] nennen denselben Rechtsträger; Seite [number withheld] führt ihn unter gemeinsamer Mutterkontrolle auf. Die ursprünglichen Amendments bleiben erhalten und sind in der Ausgabe als ersetzt markiert; die neue Korrektur ist separat eingefroren und mit Claim `T079-C0[number withheld]` konsistent.

Die fachlichen Prüfungen bestehen und beide Läufe erzeugen [number withheld] bytegleiche Zusammenfassungen. Der Gesamtbuild bleibt jedoch blockiert: Der historische Integritätsvergleich findet **[number withheld] nicht freigegebene Abweichungen**, darunter [number withheld] fehlende Dateien.

## Dateien

- `replication/code/28_contract_trace.R` – Quellenkorrektur und enger Rework-Guard.
- `replication/data/processed/t079_rework1_amendments.csv` – separat eingefrorene Korrekturen mit Verweisen auf die ursprünglichen Amendments.
- `replication/outputs/audit/T079/guard_exceptions_rework1.csv` – [number withheld] aus der Co-PI-Zuordnung abgeleitete historische Ausnahmen.
- `replication/outputs/tables/t079_rework1_amendments.csv` – ausgegebene Korrekturen.
- `replication/outputs/tables/t079_worker_amendments.csv` – ursprüngliche Amendments mit `superseded_by`-Verweisen.
- `replication/outputs/tables/t079_case_summary.csv` und `replication/outputs/tables/t079_terms.csv` – berichtigte Fall- und Vertragsbeschreibung.
- `replication/outputs/tables/t079_historical_differences.csv` und `replication/outputs/tables/t079_protected_files.csv` – aktueller Hashvergleich mit angewandten Ausnahmen und Blockern.
- `replication/outputs/audit/T079/case_memo.md` – konsistentes englisches Fallmemo.
- `replication/outputs/audit/T079/rework1_run1.log` und `replication/outputs/audit/T079/rework1_run2.log` – Ausgaben der beiden Kartenläufe.
- `replication/outputs/audit/T079/rework1_run1_hashes.csv` und `replication/outputs/audit/T079/rework1_reproducibility.csv` – Hashvergleich der Zusammenfassungen.
- `replication/outputs/audit/T079/rework1_backup/` – Sicherung des vorgefundenen Skripts, Memos, Amendments, der Baseline und aller [number withheld] vorgefundenen T079-Tabellen vor diesem Rework.

## Ausführung

Zweimal ausgeführt; beide Läufe endeten mit Exit [number withheld] am Integritäts-Guard:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Zeilen des zweiten Laufs:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

## Abnahmekriterien

[number withheld]. **Erfüllt:** Die eingefrorene Auswahl umfasst sieben Firmenjahre und **[number withheld] %** von D = **[number withheld] RMB**; die ersten sechs erreichen nur [number withheld] %. Auswahl-, Zahlungs- und Klassifikationsnenner stehen getrennt in `t079_coverage.csv`.

[number withheld]. **Erfüllt für die vorhandene lokale Suche:** Alle sieben Fälle haben Such- und Evidenzzeilen; ungelöste Fragen bleiben in der [number withheld]-zeiligen `t079_retrieval_queue.csv`.

[number withheld]. **Fachlich erfüllt, Gesamtintegrität blockiert:** Keine der [number withheld] Zahlungs-/Lückenzeilen wird als bestätigter Zufluss gezählt; bestätigte und klassifizierte Zahlungen betragen jeweils null. Der globale Hashvergleich weist jedoch [number withheld] blockierende Abweichungen aus.

[number withheld]. **Erfüllt als Worker-Prüfung:** Die Rubrikrekonstruktion ergibt unverändert **D2 = [number withheld], G = [number withheld], U = [number withheld]**. Quellenprüfungen bestehen; die [number withheld] Claims bleiben PI-offen. Unabhängiger Review und PI-Prüfung stehen aus.

[number withheld]. **Teilweise erfüllt:** **[number withheld]/[number withheld]** Zusammenfassungen sind bytegleich; die fachlichen Prüfungen bestehen und die Retrieval-Queue liegt vor. Beide Gesamtläufe enden wegen des Integritäts-Guards mit Exit [number withheld].

- **R1 erfüllt:** Seiten [number withheld] und [number withheld] wurden am Originaltext abgeglichen; die frühere Behauptung verschiedener Rechtsträger ist als ersetzt gekennzeichnet. Fallübersicht und Memo sind berichtigt.
- **R2 nicht erfüllt:** Die Baseline ist bytegleich und die [number withheld] Ausnahmen sind aus der Zuordnungsdatei abgeleitet. Ein Exit [number withheld] ist wegen weiterer, nicht freigegebener Abweichungen nicht möglich.
- **R3 erfüllt für die verglichenen Ergebnisse:** Auswahl, Zahlungsledger, Kategorien und Abdeckung sind gegenüber dem gesicherten Vorzustand unverändert. Geändert wurden die Haichuan-Beschreibungen, Amendment-Ausgabe und Integritätsberichte; der Vorzustand ist gesichert.

## Offene Fragen

- Die **[number withheld] blockierenden Abweichungen** benötigen eine Zuordnung und Entscheidung im bestehenden PI-Prozess. Darunter haben sechs bereits historisch aufgeführte Proposaldateien inzwischen andere Hashes als die für Rework [number withheld] dokumentierten Werte; zahlreiche weitere Abweichungen betreffen `public_release/`. Die vollständigen Pfade stehen in `t079_historical_differences.csv`. Die Ausnahmen wurden nicht erweitert.
- Fehlende Verträge, Registerhistorien und Zahlungsbelege bleiben offen. **Null bestätigte Zuordnung ist kein Nachweis fehlender Kapitalzuflüsse oder fehlender schuldenähnlicher Konditionen.**
- Das Estimation-Review und die unabhängige Prüfung der korrigierten Fassung stehen aus. Alle Quellenbehauptungen bleiben bis zu Antons Prüfung `PI_verification=pending`.