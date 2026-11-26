## Rolle: consistency (declared=codex, effective=codex, medium, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der Bericht enthält weiterhin keine vollständige Darstellung der Hauptergebnisse mit Unsicherheit.** Rework [number withheld] verlangt diese ausdrücklich (`tasks/T095.md:184`). Im Bericht werden nur für gepooltes Distress bis [number withheld] Raten, exakte Intervalle, Bootstrap-Differenz, Fisher-p und LPM-Inferenz zusammen dargestellt (`tasks/T095_report.md:67`). Die Markttabelle enthält lediglich Ereigniszahlen und Nenner. Beispielsweise fehlen die vorhandenen Default-Ergebnisse bis [number withheld]: MI [number withheld]/[number withheld] gegenüber Not below [number withheld]/[number withheld], Differenz [number withheld] Prozentpunkte, Bootstrap-KI [[number withheld]; [number withheld]], Fisher-p [number withheld] (`replication/outputs/tables/t095_rates_v2.csv:2`, `t095_contrasts_v2.csv:3`). Auch die sekundären Distress-Ergebnisse fehlen als vollständige Ergebnisdarstellung. Damit sind Nullbefunde und Unterschiede zwischen Outcomes und Fenstern aus dem Bericht nicht vollständig ersichtlich. Eine kompakte Ergebnistabelle für alle vier Outcomes und beide Fenster einschließlich Unsicherheit und LPM-Inferenz ist nachzutragen.

[number withheld]. **Der Änderungsnachweis dokumentiert Dateihashes, aber keine konkreten Zahlenänderungen und deren Zuordnung zu den genehmigten Map-Korrekturen.** `tasks/T095_validation/run_rw2/v2_changes.csv:1` enthält ausschließlich `file`, `v2_sha2[number withheld]`, `corrected_sha2[number withheld]` und `changed`; [number withheld] von [number withheld] Dateien sind verändert. Rework [number withheld] verlangt die Auflistung der Abweichungen und Bytegleichheit aller sonstigen v2-Ausgaben (`tasks/T095.md:173`). Der Bericht benennt diese Nachweislücke selbst korrekt (`tasks/T095_report.md:86`), behebt sie jedoch nicht. Erforderlich sind ein Vergleich betroffener Tabellenzellen mit alten und neuen Werten sowie eine nachvollziehbare Erklärung ihrer Änderungen. Dies ist eine Dokumentationslücke, kein hier nachgewiesener Datenintegritätsfehler.

## Abnahmekriterien

[number withheld]. **Spezifikation vor Datenlektüre: nicht meine Rolle hinsichtlich historischer Zugriffe.** Bericht und erhaltenes Reihenfolgenprotokoll stimmen überein; der unabhängig berechnete SHA-[number withheld] der v2-Spezifikation entspricht dem berichteten Hash. Die Änderungen v1 → v2 und der nachträgliche Charakter der Diagnosen sind jetzt aufgeführt (`tasks/T095_report.md:48` und `:[number withheld]`).

[number withheld]. **Gruppenzahlen und Darstellung: belegt erfüllt.** Die zehn Markt-Gruppen-Zahlen stimmen mit `t095_group_counts_v2.csv` überein. Sechs H1-Fallbacks entsprechen `t095_coverage_v2.csv`; die Unklassifizierten-Datei enthält fünf Firmen. Materielle Klassifikationsrichtigkeit und T029-Rekonstruktion: **nicht meine Rolle**.

[number withheld]. **Entity-Map-Darstellung: belegt erfüllt.** Die berichteten [number withheld] Immobilienrechtsträger, [number withheld] Zuordnungen und [number withheld] Out-of-sample-Fälle stimmen mit `t095_mapping_gate_v2.csv` überein. Verifikationsvorbehalt und PI-Korrekturen sind ausgewiesen. Rechtliche Zuordnungsrichtigkeit und Quellenprüfung: **nicht meine Rolle**.

[number withheld]. **Output- und Textkonsistenz: teilweise belegt erfüllt; Berichtsvollständigkeit nicht erfüllt, siehe Befund [number withheld].**
   - Alle im Bericht genannten Ergebniszahlen einschließlich Rundung, Vorzeichen und Spezifikation stimmen mit den jeweiligen CSV-Zeilen überein.
   - Die Detection-Definition, Outcome-Selektion und Interpretationsgrenzen sind jetzt ausdrücklich beschrieben.
   - Alle [number withheld] Detection-Gruppenzeilen stimmen hinsichtlich N, Ereignissen, Raten und Intervallen mit der Ratentabelle überein.
   - Alle [number withheld] Zerlegungen wurden unabhängig algebraisch aus den abgelegten Zählern und Nennern rekonstruiert.
   - Die [number withheld] HC3-Zeilen stimmen bei Koeffizienten, Referenzgruppe und N mit HC1 überein.
   - Die KM-Tabelle stimmt in [number withheld] Gruppenzellen bei Ereignis- und Zensierungszahlen mit den Raten überein; ihre [number withheld] Überlebenswerte lassen sich aus den abgelegten Risikomengen rekonstruieren.
   - Die Markttabelle und die zurückhaltende Interpretation entsprechen den Outputs.

[number withheld]. **Wiederholungsdarstellung: belegt erfüllt; Änderungsnachweis nicht erfüllt, siehe Befund [number withheld].** Alle [number withheld] dokumentierten Hashpaare sind identisch und stimmen mit den aktuellen Dateien überein; beide Konsolenprotokolle sind bytegleich. Auch die zwölf Freeze-Dateien stimmen mit ihren Prüfsummen überein. In den T095-Outputtabellen wurden keine Firmen- oder Rechtsträgerzeilen gefunden. Vollständige historische Schreibbereichskontrolle: **nicht meine Rolle**.

## Nicht geprüft

- Keine Analyseskripte ausgeführt; kein eigener vollständiger Reproduktionslauf.
- Keine Bewertung von Datenrichtigkeit, Entity-Mapping, Schätzmethodik oder Angemessenheit der Inferenz. Die algebraischen Prüfungen bestätigen interne Übereinstimmung.
- Keine vollständige visuelle Prüfung der acht KM-PNGs. Im Proposal wurde keine T095-Integration gefunden; zugehörige Paper-Captions und Querverweise waren daher nicht zu prüfen.
- Worker und Reviewer verwenden Codex beziehungsweise dieselbe Modellfamilie. Die getrennte Sitzung schafft Prozessunabhängigkeit; korrelierte Fehler bleiben möglich. Ein externes menschliches oder anderes Modell-Audit der Schätzung bleibt eine Option für den PI.