## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: PASS


## Befunde

[number withheld]. **Keine Konsistenzmängel im Prüfbereich von T091 gefunden.** Meine eigene, lesende Rekonstruktion des LaTeX-Einbindungsbaums ergibt **[number withheld] eindeutige Darstellungen aus [number withheld] Dateien**. Labels und Reihenfolge stimmen vollständig mit `docs/RESULTS_MAP.csv`, README und Startseite überein. Auch Skriptlinks, Output-/Quellenlinks, Wind-Kennzeichnungen und Manual-/Inline-Platzhalter stimmen zeilenweise überein.

[number withheld]. **Die beiden zuvor fehlenden Tabellen sind korrekt ergänzt.** `proposal/appendix/results.tex:348` und `:[number withheld]` binden die Tabellen ein; `public_release/docs/RESULTS_MAP.csv:54` und `:[number withheld]` ordnen sie den richtigen Outputs und Produzenten zu. Alle **[number withheld] dargestellten Zahlen der DiD-Tabelle** und **[number withheld] Zahlen der RD-Tabelle** stimmen einschließlich Rundung, Vorzeichen, Spalten und Stichprobenzahlen mit den jeweiligen CSV-Dateien unter `replication/outputs/tables/` überein.

[number withheld]. **Die Nacharbeit verändert die bisherigen Navigationseinträge nicht.** Nach Entfernung ausschließlich der beiden ergänzten Zeilen lassen sich CSV, README und HTML bytegenau gegen ihre Ausgangsprüfsummen in `T091_MACRO_BEFORE.json` rekonstruieren. Die [number withheld] veröffentlichten skriptbezogenen Einträge verweisen auf bytegleiche interne Outputs; die beiden ausgeschlossenen Darstellungen sind in `docs/WITHHELD.md` dokumentiert.

## Abnahmekriterien

| Kriterium | Bewertung und Beleg |
|---|---|
| **[number withheld] – Rootstruktur** | **Nicht meine Rolle:** strukturelle Gesamtabnahme durch Data Review. Keine widersprüchliche Navigation festgestellt. |
| **[number withheld] – Erhaltung wissenschaftlicher Dateien** | **Belegt erfüllt hinsichtlich Konsistenz:** eigener SHA-[number withheld]-Abgleich aller [number withheld] ursprünglichen Code-/Daten-/Outputdateien gegen `T091_BASELINE.json`, gegebenenfalls über `PATH_MAP.csv`: keine Abweichung. Keine Bewertung ihrer wissenschaftlichen Richtigkeit. |
| **[number withheld] – Vollständige Ergebniskarte** | **Belegt erfüllt:** unabhängig [number withheld] Labels aus [number withheld] tatsächlich eingebundenen Dateien; keine fehlenden, zusätzlichen oder doppelten Einträge. [number withheld] Skript-, zwölf Inline- und drei manuelle Darstellungen. Mehrseitige Abbildungen sind mit Seitenangaben erfasst; ausgeschlossene Outputs haben Ausschlussnachweise. |
| **[number withheld] – Vollständige Indizes** | **Belegt erfüllt:** eigener Dateiabgleich findet alle [number withheld] Skripte und [number withheld] Outputs jeweils genau einmal verlinkt; der Outputindex verlinkt zusätzlich sich selbst einmal. Ziehungen und Verifikationsdateien werden ausdrücklich unterschieden (`outputs/README.md:3`). |
| **[number withheld] – Aussagen und bisherige Einschränkungen** | **Belegt erfüllt:** README und Startseite enthalten keine Ergebniszahlen. Forschungsfrage und Zusammenfassung entsprechen den ursprünglichen T076-Formulierungen in `review/T0[number withheld]_proposal.diff`; der Status grenzt diese von den noch nicht abgenommenen T081-Textrevisionen ab. Gegenüberstellung der bisherigen Einschränkungen unten. |
| **[number withheld] – Gesamtchecker, Sicherheit, Manifest** | **Belegt erfüllt hinsichtlich Datei-/Verweiskonsistenz:** der geprüfte lesende Inspektionsbefehl besteht mit [number withheld] Manifestdateien. **Nicht meine Rolle:** vollständige Sicherheits-, Lizenz- und Wind-Werteprüfung; ein gespeichertes Scanner-PASS ersetzt diese Prüfung nicht. |
| **[number withheld] – Schnellstart und Links** | **Belegt erfüllt:** `python3 -B release/release_tools/inspect_release.py` aus `public_release/` ausgeführt, Exit [number withheld]: [number withheld] Manifestdateien, [number withheld] Darstellungen, [number withheld] Dokumentationslinks, keine Duplikatpfade. Die zusätzlich erforderlichen Abhängigkeiten und Grenzen wissenschaftlicher Läufe sind ausdrücklich dokumentiert. |
| **[number withheld]a – Startseite** | **Belegt erfüllt hinsichtlich Konsistenz:** fünf Einstiegskacheln vorhanden; alle [number withheld] Kartenzeilen entsprechen CSV und README. Lokale Ziele bestehen, GitHub-Dateiziele sind im lokal geprüften Payload vorhanden; keine externen Ressourceneinbindungen gefunden. Die Erzeugungslogik steht in `t091_layout.py:614`. |
| **[number withheld] – Schreibbereich, kein Commit/Tag/Push** | **Nicht meine Rolle hinsichtlich vollständiger Prozesskontrolle.** Die vorgegebene Scope-Prüfung meldet keine Abweichung. Alle [number withheld] eingefrorenen Dateien waren bei meinem ersten und abschließenden SHA-[number withheld]-Abgleich unverändert. Ich habe keine Datei geändert und keine Netz- oder Git-Aktion ausgeführt. |
| **N1 – Unabhängiger Zähler und Einstiegsgleichheit** | **Belegt erfüllt:** eigene Rekonstruktion bestätigt [number withheld]; vollständiger Zeilenabgleich bestätigt CSV/README/HTML. Zusätzlich den bekannten synthetischen Sollfall lesend nachgeprüft: vier Labels bei Einbindungsmakros, transitivem Alias, verschachteltem optionalem Argument und auskommentiertem Aufruf. |
| **Zusatz – Zwei zeitversetzte Pfadprüfungen** | **Belegt dokumentiert:** `T091_path_check.csv:8–9` enthält zwei bestandene Abschlusskontrollen über jeweils [number withheld] Dateien mit **[number withheld] Sekunden Abstand**. Aktuelle lesende Manifestprüfung ebenfalls bestanden. |

Die bisherige README wurde gegen ihre T084-Ausgangsprüfsumme verifiziert. Ihre Einschränkungen bleiben folgendermaßen erhalten:

| Bisherige Einschränkung | Aktueller Nachweis |
|---|---|
| Akzeptierter Forschungsstand T076; T082-Override zertifiziert keinen vollständigen Build | `README.md:5`, `:[number withheld]` |
| HK-Kontrollen sind selektierte Überlebende; unterschiedliche Missingness; entwicklerspezifische Schocks bleiben | `README.md:132` |
| T077 separat akzeptiert, anderer Estimand, outcome-informed, Vortrend-/Supportgrenzen; HonestDiD nicht ausgeführt; keine Runnerintegration | `README.md:134` |
| Wind-Daten und firmenspezifische Outputs fehlen; reduziertes Panel ist keine Ersatzstichprobe | `README.md:128`, `:[number withheld]`; `data/README.md:9` |
| Handkodierungen und ausstehende PI-Verifikationen bleiben vorläufig; unzureichend belegte Ownership-Kodierung ausgeschlossen | `README.md:138`; `data/README.md:7–9` |
| Vollständiger Wiederaufbau blockiert; eigene Wind-Lizenz und weitere externe Eingaben nötig; Integritätsprüfungen erhalten; Laufzeit unbekannt | `README.md:128`; `docs/REPRODUCIBILITY.md:5` |
| Komponenten benötigen installierte Abhängigkeiten; Fetcher benötigen Netz-/Providerzugang und werden nicht ausgeführt | `README.md:22–28`, `:[number withheld]` |
| Prozessdarstellungen sind historisch und redigiert; Originale bleiben erhalten; fremde Arbeiten und PDFs ausgeschlossen | `README.md:140` |
| Benanntes Archiv ist nicht automatisch anonym; Bildtext und Git-Autoren benötigen gesonderte Prüfung | `README.md:142` |
| Keine neuen Rechte an Drittanbieterinhalten; Code-/Datenlizenzen unterscheiden | `README.md:138`; `data/README.md:11` |
| Manifest schließt sich selbst und Git-Metadaten aus; Ausschlüsse explizit; kein DOI, Zitation mit Commit und Zugriffstag | `README.md:142`, `:[number withheld]` |

## Nicht geprüft

- Keine erneute vollständige Zahlen-, Literatur- oder Zitationsprüfung des gesamten Proposals. T091 ändert dessen Forschungsinhalt nicht; insbesondere ist dieses Urteil **keine Abnahme der T081-Textrevisionen**.
- Keine Bewertung von Datenaufbereitung, Identifikation, Schätzverfahren oder kausaler Tragfähigkeit; diese liegt außerhalb der Consistency-Rolle.
- Kein schreibender Release-Neubau, keine Schätzung und keine erneute LaTeX-Übersetzung. `review/T091_latex.txt` dokumentiert eine erfolgreiche Übersetzung; dieser Kurzbeleg wurde nicht als vollständige Querverweisprüfung behandelt.
- Keine Live-Prüfung von GitHub/Pages und keine visuelle Mobilgeräteprüfung; Netz war ausgeschlossen.
- Worker und Reviewer verwenden Codex. Dies ist Prozessunabhängigkeit, keine vollständige Modellunabhängigkeit; korrelierte Fehler bleiben möglich. Die konkrete Worker-Modellversion wurde nicht unabhängig verifiziert.