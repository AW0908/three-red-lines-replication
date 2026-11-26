## Ergebnis

T084 Rework [number withheld] ist technisch umgesetzt: `process/` wurde neu exportiert, Manifest und Prüfbelege sind aktualisiert. Beide vollständigen Pfadprüfungen bestanden mit [number withheld] Sekunden Abstand. Die historischen Baselineabweichungen bleiben ausdrücklich offen.

## Dateien

Die vollständige Einzelaufstellung aller [number withheld] Änderungen mit Begründung steht in `public_release/validation/T084_R1_changes.csv`; sämtliche Release-Dateien sind in `public_release/validation/T084_FILE_CHANGES.csv` erfasst.

- `public_release/MANIFEST.csv` – aktuelle Größen und SHA-[number withheld]-Prüfsummen.
- `public_release/process/SOURCE_INVENTORY.csv` – [number withheld] Prozessquellen mit Herkunftsprüfsummen; aktualisierte Prozess- und Auditkopien sind einzeln inventarisiert.
- `public_release/validation/T084_R1_cleanup.csv` – erhaltene Bereinigungsnachweise.
- `public_release/validation/T084_R1_path_check.csv` – beide bestandenen Abschlussprüfungen.
- `public_release/validation/T084_R1_SCOPE.json`, `public_release/validation/T084_SCOPE_CHECK.json` – Schreibbereichs- und Integritätsprüfungen.
- `public_release/validation/T084_R1_continue.py`, `public_release/validation/T084_R1_continuation.json` – Fortsetzung mit separatem Sitzungsausgangszustand und dokumentierten übernommenen Abweichungen.
- `public_release/validation/T084_SESSION_BEFORE.json`, `public_release/validation/T084_R1.md` – Ausgangszustand und Ablauf.
- `public_release/validation/T084_R1_build.txt`, `public_release/validation/T084_R1_dry_run.txt`, `public_release/validation/T084_R1_check.txt`, `public_release/validation/T084_R1_delta.txt` – Ausführungsbelege.
- `public_release/validation/history/T0[number withheld]_R1/stopped_1[number withheld]/` – bytegleich erhaltene Belege des abgebrochenen Laufs; Einzeldateien im Änderungsverzeichnis.
- `public_release/validation/T084_ACCEPTANCE.json`, `public_release/validation/T084_SCAN_SUMMARY.json`, `public_release/validation/T084_ANONYMITY.csv` – erneuerte Struktur-, Sicherheits- und Identitätsnachweise.
- `tasks/T084_report.md` – dieser Bericht.

## Ausführung

Aus dem Projektverzeichnis, mit `PYTHONDONTWRITEBYTECODE=[number withheld]`:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Der Build-Wrapper führte den Kartenbefehl unverändert aus:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Buildzeilen:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Abschlusszeile:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Alle genannten Befehle endeten mit Exit [number withheld].

## Abnahmekriterien

[number withheld]. **Erfüllt:** T076/T082 einschließlich HK enthalten; T077 separat gekennzeichnet. Strukturprüfung bestätigt [number withheld] Buildschritte, [number withheld] akzeptierte Ergebnisprüfsummen und [number withheld] HK-Rohdateien.
[number withheld]. **Erfüllt:** `process/` enthält [number withheld] Dateien aus [number withheld] Quellen; keine fehlende Pflichtquelle.
[number withheld]. **Erfüllt im dokumentierten Scan:** keine offenen Sicherheitstreffer; [number withheld] enthaltene Outputs erneut geprüft. Größte Datei: [number withheld] Bytes.
[number withheld]. **Erfüllt als Offline-Inventar:** [number withheld] Identitätsvorkommen in [number withheld] Dateien; sämtliche inventarisierten Payloadpfade existieren.
[number withheld]. **Für diesen Lauf erfüllt:** keine Änderungen außerhalb des Schreibbereichs; [number withheld] Git-Verwaltungsdateien unverändert. Kein Git-Befehl, Commit, Push oder `pi.sh`. Historische Eingabedrift bleibt offen.

- **R1 erfüllt:** [number withheld] bytegleiche Duplikatdateien und sechs leere Verzeichnisbäume nachgewiesen; Bereinigung nicht wiederholt.
- **R2 erfüllt:** beide Prüfungen bestanden; jeweils [number withheld] Dateien vollständig manifestiert und geprüft.
- **R3 erfüllt:** alle [number withheld] Änderungen einzeln begründet; [number withheld] wissenschaftliche Code-, Daten- und Ergebnisdateien bytegleich zum ersten Manifest.

## Offene Fragen

Die ursprünglichen Baselineabweichungen bei `replication/README.md`, `state/STATE.md` und `tasks/T082.md` benötigen weiterhin PI-Bewertung. Die geschützte Aufgabenbaseline wurde nicht verändert; frühere fehlgeschlagene Prüfungen bleiben erhalten.

Der unveränderte Exporter ersetzt `process/` mittels `shutil.rmtree` und anschließendem `mkdir`. Vollständige wissenschaftliche Reproduktion bleibt wegen fehlender lizenzierter Eingaben unmöglich; der Dry-Run bestätigt die dokumentierten Eingabestopps. Der tatsächliche anonyme Spiegel wurde nicht geprüft. Unabhängiger Freeze, Review und PI-Abnahme stehen aus.