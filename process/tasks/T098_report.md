## Ergebnis

Rework [number withheld] von T098 ist umgesetzt: Die Website verlinkt Skripte einzeln, die Results Map ordnet `fig:bunching_date` dem Online-Anhang zu, und die beiden Dokumentationsdateien sind lesbar formatiert. Der vorgeschriebene Release-Check meldet null Fehler. Die erneute Co-PI-Sichtprüfung und die PI-Entscheidung zur Änderung des KI-Protokolls stehen noch aus.

## Dateien

- `public_release/docs/index.html` – einzelne Skriptlinks und korrigierte eingebettete Results Map.
- `public_release/release/release_tools/site_template.html` – einzelne Skriptlinks in der Vorlage.
- `public_release/docs/RESULTS_MAP.csv` – Abschnitt und Quelle von `fig:bunching_date` korrigiert.
- `public_release/docs/REPRODUCIBILITY.md` – Tabellenzeilen zusammengeführt.
- `public_release/docs/WITHHELD.md` – Einleitung und Gründe für Zurückhaltungen lesbar formatiert.
- `public_release/release/release_tools/t098_check.py` – Prüfung aller einzelnen Skriptpfade der Results Map ergänzt.
- `public_release/release/MANIFEST.csv` – durch den Check neu erzeugt.
- `tasks/T098_validation/security_scan.csv`, `links.csv`, `completeness.csv`, `website_numbers.csv`, `names.csv`, `withheld_conflicts.csv`, `check_summary.json` – erneuerte Prüfbelege.
- `tasks/T098_report.md` – dieser Bericht.

Firmenspezifische Dateien einschließlich `t047_coding.csv` und `t047_attribution_totals.csv` bleiben aus den in `public_release/docs/WITHHELD.md` genannten Gründen zurückgehalten.

## Ausführung

`PYTHONDONTWRITEBYTECODE=[number withheld] python3 -B public_release/release/release_tools/t0[number withheld]_check.py` endete mit Exit [number withheld]:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Zusätzlich geprüft: Die eingebettete Map entspricht mit [number withheld] Zeilen der CSV; alle [number withheld] einzelnen Skriptpfade bestehen, darunter die vier Pfade für Tabelle [number withheld]. Die Markdown-Tabelle in `REPRODUCIBILITY.md` hat durchgehend vier Spalten.

## Abnahmekriterien

[number withheld]. **Teilweise belegt:** Der Check findet die Dateien und Labels der Gap-Liste. Die als Haupttext markierten Tabellen- und Abbildungslabels wurden mit den Proposal-Quelldateien abgeglichen; `fig:bunching_date` steht nun im Online-Anhang. Eine vollständige erneute Rekonstruktion aller Ergebnisse erfolgte nicht.
[number withheld]. **Scan erfüllt, materielle Prüfung offen:** Der Sicherheitsscan meldet null Fehler. Er ersetzt keine vollständige unabhängige Herkunftsprüfung sämtlicher veröffentlichter Werte auf Firmenebene und Wind-Felder.
[number withheld]. **Automatische Prüfung erfüllt:** Der Check meldet null Zahlen- und Namensfehler. In diesem Rework wurden keine neuen Website-Zahlen eingeführt; ein vollständiger semantischer Zahlenabgleich wurde nicht erneut vorgenommen.
[number withheld]. **Mit zeitlicher Grenze belegt:** Das Original des KI-Protokolls und die Prozesskopie sind bytegleich; der bisherige Prozess-Snapshot endet am [number withheld]. November um [number withheld]:[number withheld]:[number withheld] Uhr. Die Änderung der geschützten Eingabe gegenüber der Baseline bleibt eine PI-Entscheidung.
[number withheld]. **Lokale Links erfüllt; Sichtprüfung offen:** Der Check meldet null Linkfehler einschließlich der dynamischen Skriptpfade. Die nach Rework [number withheld] vorgesehenen Co-PI-Renderbilder fehlen noch; externe Erreichbarkeit wurde ohne Netz nicht geprüft.
[number withheld]. **Für diesen Lauf erfüllt:** Kein Commit, Push, Tag oder Aufruf von `agents/pi.sh`; keine beabsichtigte Änderung außerhalb des Schreibbereichs.

## Offene Fragen

Die Co-PI-Sichtprüfung unter `tasks/T0[number withheld]_validation/copi_render/`, getrennte Reviews und die PI-Abnahme stehen aus. Der Review-Eskalationsgrund zur Änderung von `AI_USAGE_LOG.md` bleibt nach Rework [number withheld] zur Beurteilung durch den PI bestehen; die geschützte Eingabe wurde in diesem Lauf nicht geändert.

Nach Prüfung und PI-Abnahme kann der PI selbst ausführen:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]
