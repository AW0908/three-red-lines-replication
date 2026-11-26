## Rolle: data (declared=codex, effective=codex, medium, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der vorgeschriebene Nachweis der Änderungen gegenüber v2 ist unvollständig.** `tasks/T095_validation/run_rw2/v2_changes.csv:1–35` enthält ausschließlich Dateinamen, Hashes und Änderungskennzeichen. Bei [number withheld] von [number withheld] Artefakten unterscheiden sich die Hashes; konkrete Änderungen von Ereignissen, Risikomengen oder Zahlen werden nicht aufgeführt. Beispielsweise sind die Firmenergebnisse der Hauptvariante und die Risikomengen verändert (Zeilen [number withheld] und [number withheld]), ohne die betroffenen Felder zu zeigen. Damit ist Rework [number withheld] Punkt [number withheld] nicht vollständig belegt: Aus Hashunterschieden allein folgt nicht, dass sämtliche Zahlenänderungen ausschließlich auf den freigegebenen Map-Korrekturen beruhen. Die aktuelle Datenrekonstruktion zeigt keinen eigenständigen Datenfehler. **Behebung innerhalb der Karte:** Vergleich mit einer anhand der ursprünglichen v2-Hashes validierten Rekonstruktion liefern; geänderte Schlüssel, Felder, Alt-/Neuwerte und Zusammenhang mit der jeweiligen Map-Korrektur dokumentieren. Firmenbezogene Wind-Zeilen bleiben im zugelassenen lokalen Datenbereich.

[number withheld]. **Die aktuelle Datenaufbereitung besteht die unabhängigen Rekonstruktionen.** Alle [number withheld] Firmenklassifikationen, die relevanten Quelldatenfelder der [number withheld] Wind-Ereignisse, beide Ereigniszuordnungsvarianten, erste Ereignisse und sämtliche [number withheld] Risikomengenzeilen in [number withheld] Zellen stimmen. Alle [number withheld] Gruppenfallzahlen sind nachvollziehbar; keine verlorenen oder verdoppelten Firmen in diesen Prüfungen gefunden. Der frühere Syntax-/Abbruchmangel ist im aktuellen Code behoben (`replication/code/33_defaults.R:312–327`).

[number withheld]. **Detection misst weiterhin ereignisselektierte Erfassung.** Die Kennzeichen beruhen auf Zuordnungen im gesamten Export (`33_defaults.R:182–184`), einschließlich späterer Ereignisse. Fehlende Ereigniszuordnung wird bei den beobachteten Ereignisindikatoren als Null behandelt; sie beweist keine Ereignisfreiheit außerhalb dieser Quelle. `tasks/T0[number withheld]_report.md:[number withheld]–[number withheld]` legt diese Grenze inzwischen ausdrücklich offen. Daraus folgt kein Nachweis höheren tatsächlichen Ausfallrisikos.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt anhand der erhaltenen Protokolle.** Beide Spezifikationshashes stimmen aktuell. `tasks/T095_validation/execution_order.log` und `run_v2/execution_order_v2.log:1–5` dokumentieren Spezifikation beziehungsweise v2-Spezifikation vor der jeweiligen Wind-Lektüre. Eine lückenlose historische Zugriffsprüfung ist damit nicht möglich.

[number withheld]. **Belegt erfüllt.** Unabhängige algebraische Rekonstruktion aller elf T029-Vergleiche: zwei gepoolte Prüfungen mit [number withheld] beziehungsweise [number withheld] Paarbeobachtungen und neun Stichtagsprüfungen stimmen. Alle Firmenklassifikationen stimmen:

   | Markt | MI route | Other route | Not below | Unklassifiziert | Nicht adressiert |
   |---|---:|---:|---:|---:|---:|
   | A | [number withheld] | [number withheld] | [number withheld] | [number withheld] | [number withheld] |
   | HK | [number withheld] | [number withheld] | [number withheld] | [number withheld] | [number withheld] |

   Unklassifizierte Firmen sind in `replication/data/processed/t095_unclassified_v2.csv` gelistet. Fehlende Anker werden nicht als Other route behandelt. Nichtpositive oder fehlende relevante Nenner ergeben keine gültige RL1-Klassifikation (`[number withheld]_defaults.R:[number withheld]–[number withheld]–[number withheld]`).

[number withheld]. **Belegt erfüllt gemäß freigegebener Map, mit ausstehender juristischer Verifikation.** Die direkt aus dem Workbook rekonstruierte Immobilienmenge umfasst [number withheld] Rechtsträger: [number withheld] sample-related, sämtlich zugeordnet, und [number withheld] out_of_sample. Entity-Schlüssel sind eindeutig; Zuordnungen besitzen Basis und Evidenzangabe; alle `PI_verified`-Felder bleiben `pending`. Die drei PI-Korrekturen sind umgesetzt. Mutter-/Schwesterereignisse bleiben aus der Hauptvariante ausgeschlossen (`33_defaults.R:200–209`).

[number withheld]. **Für die Datenrolle belegt erfüllt; Schätzverfahren und Text nicht meine Rolle.** Vier Outcomes, beide Fenster, beide Start- und Mappingvarianten sowie all/A/HK sind in den Daten vorhanden. Vollständige Risikomengenmitgliedschaft, Ereignisindikatoren, Beobachtungsdauer und [number withheld] Gruppenfallzahlen unabhängig bestätigt. Sämtliche [number withheld] exakten Intervalle sowie [number withheld] Detection-Gruppenzeilen mit [number withheld] Intervallen stimmen. Bekannte synthetische Sollwerte für [number withheld]/[number withheld], [number withheld]/[number withheld] und den undefinierten Fall [number withheld]/[number withheld] bestanden. Bootstrap, LPM/HC3 und grafische Darstellung sind nicht Gegenstand dieses Datenurteils.

[number withheld]. **Teilweise belegt erfüllt.** Alle zwölf Freeze-Hashes und neun Baseline-Hashes stimmen aktuell. Die [number withheld] Einträge des Zweilaufvergleichs besitzen identische Laufhashes und stimmen mit den aktuellen Dateien überein. Die T095-Ausgabetabellen enthalten keine Firmen-/Rechtsträgerkennungen; die aktuelle Codekonstruktion gibt Gruppenaggregate aus. Der vollständige Datenpfad ist wieder erreichbar. **Nicht erfüllt bleibt die Dokumentation und ausschließliche Erklärung der v2-Änderungen gemäß Rework [number withheld] Punkt [number withheld]**, siehe Befund [number withheld].

## Nicht geprüft

- Keine Analyse- oder Prüfskripte mit Schreibnebenwirkungen ausgeführt. Eigene Rekonstruktionen liefen ausschließlich lesend im Speicher.
- Keine erneute Prüfung der vorgelagerten Panel-Rohdatenaufbereitung oder ihrer historischen Imputationen; T095 übernimmt das bestehende Panel.
- Keine vollständige juristische Prüfung aller Konzernverbindungen oder erneute Originalquellenprüfung sämtlicher Map-Belege; diese bleibt beim PI. Der zweite Wind-Export wurde hier nicht unabhängig vollständig rekonstruiert.
- Keine unabhängige Neuberechnung von Bootstrap, Regressionen, Kovarianzmatrizen oder KM-Kurven.
- Historische Schreibvorgänge lassen sich nachträglich nicht vollständig rekonstruieren; die globale Schreibbereichsprüfung wurde vom aufrufenden Skript geliefert.
- Worker und Reviewer verwenden Codex, also dieselbe Modellfamilie. Die frische Sitzung schafft Prozessunabhängigkeit; korrelierte Fehler bleiben möglich. Für weitreichende Aussagen zum Ausfallrisiko bleibt ein externes menschliches oder anderes Modell-Audit eine Option für den PI.