## Ergebnis

Etappe J und die Rework-Punkte wurden umgesetzt: Die mobile ESCALATE-Beschriftung wurde verschoben, die englischen Texte wurden überarbeitet und die Reviewer-Kästen vereinheitlicht. Der Nachzähler prüft Tokenwerte nun gegen Quell-Logs und deren SHA-[number withheld]-Hashes; eingefrorene Kartenköpfe dienen als Statusbelege. Für den historischen Proposal-Abgleich und synthetische Fälle liegen nachvollziehbare Prüfdateien vor.

## Dateien

- `public_release/docs/architecture.html`, `public_release/docs/index.html`, `public_release/release/release_tools/site_template.html` – Diagramm und sprachliche Korrekturen.
- `public_release/docs/ai-usage.html`, `public_release/docs/data/ai_usage_summary.json` – überarbeitete Seite und aktualisierter Snapshot.
- `public_release/process/state/runs_current.csv`, `public_release/process/state/approvals_current.csv` – bereinigte Ereignisse zum neuen Stichtag.
- `public_release/release/release_tools/build_ai_usage_summary.py`, `public_release/release/release_tools/t096_check.py` – Snapshot-Erzeugung und erweiterte Prüfungen.
- `public_release/release/validation/T096_scan.csv`, `public_release/release/MANIFEST.csv` – Scanergebnis und aktualisiertes Manifest.
- `tasks/T0[number withheld]_validation/card_front_matter/` – eingefrorene Kartenköpfe als Statusbelege.
- `tasks/T096_validation/card_source_checks.csv`, `tasks/T096_validation/token_source_checks.csv`, `tasks/T096_validation/synthetic_tests.csv` – Quellenabgleich und Sollwerttests.
- `tasks/T096_validation/historical_recount.py`, `tasks/T096_validation/historical_events.csv`, `tasks/T096_validation/consistency.md` – reproduzierbarer historischer Abgleich und dokumentierte Widersprüche.
- `tasks/T096_validation/recount.csv`, `tasks/T096_validation/runs_reconciliation.csv`, `tasks/T096_validation/index_diff.txt`, `tasks/T096_validation/design_scope.csv`, `tasks/T096_validation/offline_runtime.json`, `tasks/T096_validation/path_check_design.csv` – Nachzählung und weitere Prüfbelege.

## Ausführung

Exakter Kartenbefehl:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgabezeilen:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Der historische Abgleich wurde zusätzlich mit `python3 -B tasks/T096_validation/historical_recount.py` ausgeführt: `Historical counts: [number withheld] [number withheld] [number withheld]`.

## Abnahmekriterien

[number withheld]. **Erfüllt für den neuen Snapshot:** [number withheld] nachgezählte Maße stimmen laut `recount.csv` überein. Die [number withheld] Ereigniszeilen bestehen aus [number withheld] Abschlusszeilen und [number withheld] Startvermerken; [number withheld] Vermerke sind gepaart, [number withheld] ungepaart. Alle [number withheld] bekannten Tokenwerte und [number withheld] Kartenstatus stimmen bei der aktuellen Quellenprüfung überein.
[number withheld]. **Erfüllt:** [number withheld] von [number withheld] Läufen haben bekannte Tokenwerte; ihre Summe beträgt [number withheld]. Fehlende Werte werden nicht imputiert; Claude-Modelle werden nur bei protokollierter Modellangabe ausgewiesen.
[number withheld]. **Erfüllt:** Ausschlüsse, Prozess- statt Modellunabhängigkeit und datierte Rollenverteilung stehen auf den Seiten.
[number withheld]. **Teilweise geprüft:** Offline-Skriptausführung, Reduced Motion und rechnerische Rechteckabstände bestehen die automatisierte Prüfung. Ein echter Browser mit Layout- und Netzwerküberwachung wurde nicht ausgeführt.
[number withheld]. **Erfüllt nach automatisiertem Scan:** `T096_scan.csv` enthält keine Treffer. Dateiregeln, Links und Manifestprüfung bestanden.
[number withheld]. **Erfüllt:** Der historische Abgleich ergibt [number withheld] Karten, [number withheld] Rework-Runden und [number withheld] Overrides; die Ereigniszeilen stehen in `historical_events.csv`. Der Widerspruch zur Werkzeugunabhängigkeit im Proposal bleibt als Folgepunkt für T086 dokumentiert.
[number withheld]. **Teilweise erfüllt:** Die Bereichsprüfung bestätigt unter anderem [number withheld] unveränderte `agents/`-Dateien und beide historischen Ereignislog-Kopien. Eine erneute unabhängige Sprachprüfung steht aus.

## Offene Fragen

Die echte Browserprüfung bei [number withheld] px sowie im Hell- und Dunkelmodus bleibt wie in der Karte vorgesehen beim Co-PI. Die frühere Snapshot-Summe von [number withheld] Tokens lässt sich für die zwei im Review genannten, inzwischen überschriebenen Logs weiterhin nicht historisch verifizieren; der neue Snapshot verwendet die zum neuen Stichtag vorhandenen Logwerte.

Der vom Data Review erwähnte `.git/index`-Befund stammt laut Karte vom vorherigen PI-Commit. Die ungenauere Formulierung zu PI-Entscheidungen außerhalb des freigegebenen Startseitenbereichs und die gewünschte Datumsvariante bleiben Entscheidungen des PI. Der Status der Karte wurde nicht geändert; eine erneute getrennte Review und PI-Abnahme stehen aus.