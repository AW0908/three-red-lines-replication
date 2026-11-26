## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: PASS


## Befunde

[number withheld]. **Keine datenbezogene Änderung gegenüber T084 festgestellt.** Unabhängig geprüft: alle [number withheld] bisherigen wissenschaftlichen Dateien — [number withheld] Skripte, [number withheld] Datendateien und [number withheld] Outputs — stimmen mit der Ausgangsbaseline und den direkt gelesenen Git-Objekten des Commits `[number withheld]a7fdee6bd3[number withheld]c6[number withheld]c6fddd4[number withheld]ba5[number withheld]ae` überein. Die entfernte Preiskopie ist bytegleich zur erhaltenen Datei und dokumentiert (`public_release/release/PATH_MAP.csv:129`). Neue Dateien in diesen Verzeichnissen sind ausschließlich die drei README-Indizes. Damit verändert T091 weder Variablenkonstruktion noch Filter, Imputationen oder Ergebnisse.

[number withheld]. **Öffentliches Panel unabhängig vollständig rekonstruiert.** Aus dem lokalen Quellpanel ergeben sich nach Ausschluss der [number withheld] Firmen mit Wind-Quellzeilen und der zwölf dokumentierten Spalten exakt die abgelegten **[number withheld] Zeilen, [number withheld] Firmen und [number withheld] Spalten**. Firmenschlüssel und Datum sind in Quelle und öffentlichem Panel eindeutig. Alle Zellen, fehlenden Werte und die Zeilenreihenfolge stimmen überein. Die ausgeschlossenen [number withheld] Zeilen entsprechen vollständig den Wind-Quellzeilen. Belege: `public_release/data/processed/PUBLIC_PANEL.md:3–7`, `REMOVED_FIRMS.csv`, `REMOVED_COLUMNS.csv` und eigener lesender Vergleich.

[number withheld]. **Ergebniskarte und Integrität bestätigt.** Ein eigener TeX-Durchlauf zählt [number withheld] eindeutige Darstellungen aus [number withheld] eingebundenen Dateien. Reihenfolge und Labels stimmen mit CSV, README und HTML überein; die bisherigen [number withheld] CSV-Zeilen lassen sich bytegleich rekonstruieren. Die ergänzten Tabellen haben belegte Produzenten (`public_release/docs/RESULTS_MAP.csv:[number withheld]`; `code/02_estimate.R:191`; `code/07_rd.R:370`). Der synthetische Test mit optionalem verschachteltem Argument, Makroalias und auskommentiertem Aufruf besteht.

## Abnahmekriterien

[number withheld]. **Nicht meine Rolle:** Gestaltung der Rootstruktur. Die vorhandenen Einträge wurden ergänzend kontrolliert; keine unerlaubten Top-Level-Verzeichnisse gefunden.

[number withheld]. **Belegt erfüllt:** [number withheld] bisherige Code-/Daten-/Outputdateien unabhängig gegen Baseline und T084-Commit geprüft; keine Inhaltsabweichung. Duplikatentfernung mit identischem Hash dokumentiert (`release/PATH_MAP.csv:129`).

[number withheld]. **Belegt erfüllt im datenbezogenen Umfang:** Alle [number withheld] Darstellungen erfasst; Skript- und Outputziele vorhanden beziehungsweise ausdrücklich zurückgehalten. Manuelle und Inline-Quellen sind gekennzeichnet. Belege: `docs/RESULTS_MAP.csv`, `docs/WITHHELD.md`, eigener Eingabegraph.

[number withheld]. **Belegt erfüllt hinsichtlich Vollständigkeit:** [number withheld] Skripte und [number withheld] Outputs jeweils genau einmal indexiert; zusätzlich führt der Outputindex sich selbst genau einmal auf. Belege: `code/README.md`, `outputs/README.md`, eigener Dateiabgleich. Sprachliche Beschreibungen: **nicht meine Rolle**.

[number withheld]. **Nicht meine Rolle:** Aussagen, Ergebniszahlen und vollständiger Vorher-nachher-Vergleich der README-Vorbehalte.

[number withheld]. **Belegt erfüllt im datenbezogenen Prüfbereich:** Manifest mit [number withheld] enthaltenen Dateien und [number withheld] zurückgehaltenen Einträgen unabhängig geprüft; keine Hash-, Größen- oder Abdeckungsabweichung. Alle [number withheld] zurückgehaltenen Outputs fehlen tatsächlich im Payload. Öffentliche CSV-Outputs enthalten keine ausgeschlossenen Firmenkennungen. Eigener Rohbytescan aller Payloaddateien findet keine E-Mail-, Zugangsdaten-, unredigierten lokalen Pfad- oder Größenbefunde. Ergänzende Scanbelege: `release/validation/CHECKS.json`, `T084_SCAN_SUMMARY.json`.

[number withheld]. **Belegt erfüllt für den Offline-Schnellstart:** Den lesenden Inspector mit deaktivierter Bytecode-Erzeugung ausgeführt: Exit [number withheld], [number withheld] Manifestdateien, [number withheld] Darstellungen und [number withheld] Dokumentationslinks bestanden. Vollständige wissenschaftliche Reproduktion wird dort ausdrücklich nicht zugesagt.

[number withheld]a. **Nicht meine Rolle:** Gestaltung und sprachlicher Inhalt der Startseite. Datenziele, Eintragsgleichheit und Linkprüfung sind unter [number withheld], [number withheld] und N1 geprüft.

[number withheld]. **Belegt erfüllt hinsichtlich überprüfbarer Dateiintegrität:** Keine Metadatenabweichung bei [number withheld] Forschungs-/Governance-Dateien außerhalb der laufenden Verwaltungsbereiche gegenüber dem Rundenausgangsstand; sämtliche [number withheld] erfassten Git-Dateien hashgleich. Alle neun Baseline- und [number withheld] Freeze-Dateien unverändert, auch am Prüfende.

**Zusätzliche Pfadkontrolle — belegt erfüllt:** Abschlussprüfungen [number withheld] und [number withheld] dokumentieren jeweils [number withheld] Dateien ohne Pfad-/Hashfehler; unabhängig berechneter Abstand [number withheld] Sekunden (`release/validation/T091_path_check.csv:8–9`). Aktuell keine „ [number withheld]“-Pfade gefunden.

**N1 — belegt erfüllt:** Eigener Zähler, Ergebniskarte, README und HTML stimmen mit [number withheld] Einträgen einschließlich Reihenfolge überein.

## Nicht geprüft

- Historische Rohdatenaufbereitung, Kennzahlenformeln und numerische Endpunktfälle wurden nicht erneut fachlich validiert. T091 verändert sie nach vollständigem Bytevergleich nicht; dieses PASS betrifft deren Erhaltung.
- Regressionen, Identifikation, Inferenz, Proposaltext, Sprachqualität und visuelle Browser-/Mobilansicht liegen außerhalb der Datenrolle.
- Schreibende Build-, Gesamtcheck- und Pfadprüfprogramme wurden nicht ausgeführt; ihre Nachweise wurden gelesen und durch eigene lesende Kontrollen ergänzt.
- Musterprüfungen beweisen keine Abwesenheit beliebig kodierter Geheimnisse oder versteckter Bildinhalte.
- Worker und Reviewer gehören zur Codex-Modellfamilie. Dies ist Prozessunabhängigkeit; korrelierte Modellfehler bleiben möglich. Ein externes menschliches oder anderes Modell-Audit der Schätzungen bleibt Option des PI.