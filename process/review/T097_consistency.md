## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: PASS


## Befunde

[number withheld]. Im geprüften Konsistenzumfang keine Abweichung festgestellt. `CARD_INDEX.csv` enthält [number withheld] unterschiedliche Karten-IDs und deckt damit alle [number withheld] öffentlichen Kartendateien ab. Die Statusangaben stimmen mit der jeweils letzten Entscheidung in `process/state/approvals_current.csv` überein. Die [number withheld] Einträge in `CARD_INDEX.md` stimmen hinsichtlich Titel, Übersetzungskennzeichnung und Status mit der CSV überein.
[number withheld]. Die Prüfung ist prozessunabhängig, aber nicht vollständig modellunabhängig: Die Karte nennt Codex als Worker und Consistency Reviewer. Fehler durch gemeinsame Modellfamilie oder ähnliche Annahmen können korreliert sein.

## Abnahmekriterien

[number withheld]. **Nicht meine Rolle:** Vollständigkeit und Klassifikation des Sprachscans.
[number withheld]. **Nicht meine Rolle:** Parservergleich und Verhaltensgleichheit des Codes.
[number withheld]. **Belegt erfüllt, soweit Konsistenz betroffen:** `process/README_EN.md` und beide Indexdateien sind vorhanden. `process/README.md` verlinkt den englischen Leitfaden, dieser den Index. Abdeckung, Status und Übereinstimmung der beiden Indexfassungen wurden wie oben beschrieben geprüft. Die sprachliche Qualität jeder Titelübersetzung ist Aufgabe des Language Review.
[number withheld]. **Nicht meine Rolle:** Vollständige Schreibbereichs- und Byteidentitätsprüfung. Der lesende Git-Diff der versionierten `process/`-Dateien gegen `e5b5[number withheld]c7` zeigte ausschließlich die zusätzliche README-Zeile.
[number withheld]. **Nicht meine Rolle:** Sicherheits- und Sprachreview.

## Nicht geprüft

- Korrektheit von Analysecode, Forschungsdaten, Schätzungen und Stichproben sowie die vollständige Sicherheitssuche; dies fällt außerhalb der Spezialrolle.
- Zahlenprüfung zwischen `proposal/` und `replication/outputs/`: T097 ändert diese Dateien nicht und verlangt keine neue Ergebnisübertragung.
- Visuelle mobile Darstellung und vollständige semantische Prüfung der englischen Übersetzungen; hierfür sind die jeweiligen spezialisierten Prüfungen erforderlich.
- Eine erneute Ausführung des Prüfscripts: Es schreibt Validierungsdateien und das Manifest und war in dieser Sitzung daher nicht zulässig.