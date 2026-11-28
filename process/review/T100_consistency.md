## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Der verlangte vollständige Prozessnachweis bis T100 ist zum Freeze-Zeitpunkt nicht herstellbar.** Die Karte verlangt Karten, Worker- und Rollenberichte T098–T100 im Archiv und macht den Prozessnachweis bis T100 zum Abnahmekriterium (`tasks/T1[number withheld].md:[number withheld]–[number withheld]`). Der eingefrorene öffentliche Workerbericht ist jedoch eine Zwischenfassung: Schlussprüfung und Zeilenbelege stehen darin noch aus; die T100-Rollenberichte entstehen erst nach dem Worker (`public_release/process/tasks/T100_report.md:11–23`). Damit ist das Kriterium im vorliegenden Ablauf zirkulär. Der PI muss entscheiden, wie der endgültige Prozessnachweis nach den Reviews aufgenommen und eingefroren werden soll.

[number withheld]. **Die Results Map beschreibt die verfügbaren B4[number withheld]-Ergebnisse widersprüchlich.** Der Eintrag behauptet, die breiteren Grid-Ergebnisse seien nicht im öffentlichen Release enthalten (`public_release/docs/RESULTS_MAP.csv:96`). Die dort selbst verlinkte öffentliche Datei `public_release/outputs/tables/t078_sensitivity.csv` enthält jedoch die ±[number withheld]-SE-Läufe, darunter die [number withheld]er- und [number withheld]er-Gitter; diese entsprechen den breiten Grid-Zeilen in `proposal/tables/t099_sensitivity.tex:38–47`. Die falsche Einschränkung erschwert die Nachverfolgung der Tabelle.

[number withheld]. **Die öffentliche Zwischenfassung des T100-Berichts enthält unbrauchbare Angaben.** In `public_release/process/tasks/T1[number withheld]_report.md:[number withheld]–[number withheld]` sind unter anderem `T1[number withheld]_validation`, der Checkername und „B4[number withheld]“ durch `[number withheld]` innerhalb der Zeichenketten verändert. Der dort abgedruckte Ausführungsbefehl ist so nicht verwendbar; die Tabellenreferenz ist nicht eindeutig lesbar.

## Abnahmekriterien

[number withheld]. **A–C: teilweise belegt; als Gesamtkriterium nicht erfüllt.** Die geänderten Proposal-Stellen enthalten die verlangten Formulierungen. Die Placebo-Rekonstruktion ergibt aus `replication/outputs/tables/t029_compliance.csv:93–96` \([number withheld]{,}[number withheld][number withheld]{,}[number withheld]=[number withheld]{,}[number withheld]\), gerundet [number withheld] Prozentpunkte; die Note steht in `proposal/tables/t050_counterfactuals.tex:26`. Die [number withheld] Hongkong-Firma-Halbjahre stehen in `replication/outputs/tables/t076_hk_support.csv`; die sechs Vorperiodenzellen in `t083_support.csv:90–110` summieren sich zu [number withheld]. Die Archivpunkte weisen die Befunde [number withheld]–[number withheld] auf. Teil C enthält keine weiteren PI-Notizen.

[number withheld]. **Haupttext und Build: hinsichtlich meiner Rolle belegt; übrige Prüfung nicht meine Rolle.** `tasks/T1[number withheld]_validation/build/main.aux:[number withheld]` verortet `sec:main_end` auf Seite [number withheld]; `review/T100_latex.txt` meldet eine fehlerfreie Übersetzung. Die unabhängige Wortzählung und Sichtprüfung des Abstracts habe ich nicht durchgeführt.

[number withheld]. **Nicht erfüllt.** B4[number withheld] ist in der Results Map verzeichnet (`public_release/docs/RESULTS_MAP.csv:96`), und der verlangte README-Satz steht in `public_release/README.md:5`. Der Prozessnachweis ist nicht abschließend und der B4[number withheld]-Map-Eintrag enthält die in Befund [number withheld] beschriebene falsche Aussage. Der abgelegte Checkerbericht meldet null Fehler (`tasks/T100_validation/exact_command_output.txt:2–7`); die Aussagekraft der Sicherheits-, Manifest- und Generatorprüfungen ist nicht meine Rolle.

[number withheld]. **Nicht meine Rolle.** Ein vollständiger unabhängiger Nachweis, dass kein Commit, Push, Tag oder Overleaf-Abgleich stattfand, wurde im Rahmen dieser Konsistenzprüfung nicht geführt.

## Nicht geprüft

- Keine Analyseskripte, Builds oder Checker ausgeführt, da sie Dateien schreiben können. Code- und Datenrichtigkeit, Filter, Kovarianzen und Schätzverfahren fallen außerhalb der Spezialrolle.
- Keine vollständige Prüfung aller unveränderten Zahlen, Tabellen, Abbildungen und Literaturverweise im Proposal; die Karte begrenzt die Zahlenprüfung auf die in A und C geänderten Stellen.
- Keine unabhängige Sichtprüfung sämtlicher geänderter PDF-Seiten und keine vollständige Zuordnung sämtlicher Tabellen- und Abbildungsnummern zur Results Map.
- Prozessunabhängigkeit bedeutet keine Modellunabhängigkeit: Karte und Konfiguration nennen Codex sowohl für Worker als auch für Consistency Review; korrelierte Fehler derselben Modellfamilie bleiben möglich.