## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die ursprüngliche Eingabebaseline bleibt verletzt.** Mein SHA-[number withheld]-Abgleich bestätigt Abweichungen für `state/website/website_preview.html` und `state/website/website_template.html` gegenüber `review/T093_baseline.sha256:2–3`. Auch `public_release/release/validation/T093_SCOPE_CHECK.json:7–11` dokumentiert diese Abweichungen und die ausstehende PI-Entscheidung. Die Karte ordnet sie den historischen Co-PI-Revisionen zu (`tasks/T093.md:132–133`). Nach `agents/review.sh:120–124` erzwingt Eingabedrift weiterhin `ESCALATE`. Der aktuelle Lauf beseitigt diese formale Abweichung nicht. **Nächster Schritt: Entscheidung durch Anton; kein weiterer Datenumbau erforderlich.**

## Abnahmekriterien

[number withheld]. **Datenrelevanter Teil belegt erfüllt; Layoutbewertung nicht meine Rolle.** Die erzeugte Seite entspricht exakt der aktuellen Vorlage mit injiziertem `DATA` und der dokumentierten Aufteilung mehrerer Dateilinks. Den Vergleich habe ich unabhängig rekonstruiert. Der Build ruft den deterministischen Generator auf (`public_release/release/release_tools/build_release.py`; `t0[number withheld]_site.py:[number withheld]–[number withheld]–[number withheld]`).

[number withheld]. **Belegt erfüllt.** Unabhängige Rekonstruktion direkt aus den archivierten CSVs, ohne Import des Worker-Moduls:
   - Aus [number withheld] Dichtezeilen werden durch die vorgegebenen Gruppen-, Perioden- und Schwellenfilter genau vier Serien mit jeweils [number withheld] eindeutigen Ausgangsbins ausgewählt. Die Aggregation ergibt jeweils [number withheld] Bins mit Zentren **[number withheld] bis [number withheld]**.
   - Sämtliche eingebetteten Werte stimmen exakt überein; Fallzahlen **[number withheld] / [number withheld] / [number withheld] / [number withheld]**, Anteilsummen jeweils **[number withheld]**.
   - Frozen-Daten: jeweils [number withheld] Ausgangsbins; aggregierte Fenstersummen **[number withheld] offiziell / [number withheld] eingefroren**. Diese Fensterzahlen sind von der vollständigen gepaarten Stichprobe mit **[number withheld] Beobachtungen und [number withheld] Firmen** zu unterscheiden.
   - Alle sieben vorgesehenen Map-Felder stimmen für **[number withheld] eindeutige Einträge** exakt mit `docs/RESULTS_MAP.csv` überein.
   
   Codebeleg: `t093_site.py:41–71`. Keine neuen Firmenmerges oder Imputationen. Isolierte synthetische Tests der Aggregationsfunktion bestätigten bekannte Summen, Endpunkte und Nullwerte; doppelte oder fehlende Bins, `NA` und negative aggregierte Häufigkeiten wurden zurückgewiesen.

[number withheld]. **Im Datenprüfumfang belegt erfüllt.** `T093_NUMBERS.csv` enthält **[number withheld] Prüfzeilen**, alle `match=yes`. Die zentralen Zahlen habe ich zusätzlich direkt gegen Quellen geprüft:
   - **[number withheld] [[number withheld]; [number withheld]]**: `outputs/tables/t076_hk_control.csv:6`.
   - **[number withheld] %, [number withheld] %, Differenz [number withheld] Prozentpunkte [[number withheld]; [number withheld]]**, gepaarte Stichprobe und **[number withheld] Prozentpunkte** Placebo: `outputs/tables/t029_compliance.csv:86–96`. Prozent- und Prozentpunktumrechnung stimmen.
   - Firmenzahlen **[number withheld]/[number withheld]/[number withheld]/[number withheld]**, **[number withheld]** Halbjahresenden, **[number withheld]** Vergleichsfirmen und **[number withheld]** öffentliche Panelfirmen stimmen mit den archivierten Dateien überein.
   - Vertragszahlen einschließlich **D1/D2/unspezifiziert = [number withheld]/[number withheld]/[number withheld]**, **[number withheld]/[number withheld]**, **[number withheld]/[number withheld]** und **[number withheld] %** stimmen mit den erlaubten Proposalstellen überein. Quellhash und alle sieben gespeicherten Auszüge wurden gegen das Original geprüft (`proposal/sections/[number withheld]_preliminary_analysis.tex:[number withheld]–[number withheld]`).
   
   Externe Kontextzahlen sind entsprechend der Kartenfreigabe als externe, auf der Seite zitierte Angaben gekennzeichnet.

[number withheld]. **Datei- und datenbezogener Teil belegt erfüllt.** Unabhängig geprüft: **[number withheld]** Manifest-Payloaddateien, keine fehlenden oder zusätzlichen Dateien, keine Größen- oder Hashabweichung. Payloadgröße **[number withheld] Byte**, passend zu „about [number withheld] GB unpacked“. Alle **[number withheld] statischen und [number withheld] dynamischen Linkziele** sind lokal auflösbar; keine „ [number withheld]“-Pfade gefunden. Pfadprüfungen [number withheld]/[number withheld] liegen **[number withheld] Sekunden** auseinander (`T093_path_check.csv`). Der Sicherheitsbericht dokumentiert null offene Befunde; eine vollständige erneute Sicherheitsprüfung ist nicht meine Rolle.

[number withheld]. **Insgesamt nicht erfüllt wegen Befund [number withheld].** Der wissenschaftliche Bestand ist hingegen belegt unverändert: Alle **[number withheld] Code-, Daten- und Outputdateien** stimmen im unabhängigen Git-Blob-Vergleich mit Commit `[number withheld]ab0[number withheld]d` überein. Alle **[number withheld] eingefrorenen Dateien** bestanden meinen SHA-[number withheld]-Abgleich auch am Prüfungsende.

## Nicht geprüft

- Frühere Rohdatenaufbereitung, Währungsumrechnung und Panelkonstruktion wurden nicht vollständig neu auditiert; T093 verändert diese Dateien nicht.
- Keine erneute Schätzung, Prüfung von Standardfehlern, Kovarianzen oder kausalen Aussagen: nicht meine Rolle.
- Kein schreibender Build, keine Analyse mit Schreibnebenwirkungen, kein Netzwerkzugriff oder Browserrendering. Externe Literaturangaben und HTTP-Erreichbarkeit wurden nicht nachgeprüft.
- Worker und Reviewer gehören zur Codex/GPT-Modellfamilie. Die Prüfung ist prozessunabhängig; korrelierte Modellfehler bleiben möglich. Bei einer späteren High-Stakes-Nutzung bleibt ein externes menschliches oder anderes Modell-Audit eine Option für den PI.