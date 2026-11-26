## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der vollständige Diff des eingefrorenen Proposal-Stands ist nicht abschließend geprüft.** Die Karte verlangt in Etappe [number withheld] die Prüfung des vollständigen Diffs. `tasks/T087_validation/p7_diff_review.md:1–3` bewertet die vier gesicherten Ausgangsdiffs; die späteren Änderungen stehen zusätzlich in den `current_*.diff`-Dateien. Für diese fehlt eine abschließende Hunk-Bewertung. Damit ist nicht vollständig belegt, dass alle Änderungen zulässige Korrekturen sind. Der Worker sollte den aktuellen Gesamtdiff einschließlich der späteren Hunks prüfen und dokumentieren.

[number withheld]. **Die Konsistenzprüfung aller Zahlen ist durch diesen Review nicht vollständig belegt.** `tasks/T087_validation/number_audit.csv` enthält eine umfangreiche Prüftabelle, ersetzt aber nicht den unabhängigen Abgleich jeder Zahl und Tabellenzelle. Stichprobenweise stimmt die korrigierte Aussage in `proposal/sections/06_preliminary_analysis.tex:165` mit `replication/outputs/tables/t055_falsification.csv` überein: Der Nachher-Wert des unadjustierten Verhältnisses beträgt gerundet [number withheld]; die Veränderung der Differenz zu RL1 beträgt [number withheld] mit Intervall [[number withheld]; [number withheld]] und ist unpräzise. Der separate Niveauunterschied nach der Politik ist dagegen präzise. Für die übrigen Zahlen und Tabellenzellen fehlt in diesem Review ein vollständiger unabhängiger Abgleich.

## Abnahmekriterien

[number withheld]. **Etappe [number withheld] vollständig umgesetzt und belegt: nicht vollständig prüfbar.** Die Tabellennote in `proposal/sections/06_preliminary_analysis.tex:43` nennt den Übergang ab [number withheld]H2, definiert „pp“ und begrenzt die Holm-Familie wie verlangt. Die vollständige projektweite Umsetzung aller Punkte wurde in diesem Review nicht unabhängig geprüft.

[number withheld]. **Formale Checkliste und höchstens Seite [number withheld]: teilweise belegt; im Übrigen nicht meine Rolle.** `tasks/T0[number withheld]_validation/build/main.aux:[number withheld]` setzt `sec:main_end` auf Seite [number withheld]. Die übrigen Format- und Layoutvorgaben gehören nicht zum Schwerpunkt dieses Consistency Reviews.

[number withheld]. **Keine offenen Zahlenabweichungen beziehungsweise inhaltliche Abweichungen gemeldet: nicht vollständig prüfbar.** Die Klarstellung zu RL1 in Abschnitt [number withheld] ist anhand des angegebenen Outputs konsistent. Die vollständige unabhängige Prüfung aller Haupttextzahlen und Tabellen ist offen.

[number withheld]. **Sauberer Build ohne undefinierte Referenzen; nur Korrekturen, Diff geprüft: nicht erfüllt.** Das vorgelegte Buildprotokoll zeigt bei gezielter Suche keine Warnung zu undefinierten Referenzen; `p7_references.md` inventarisiert die Verweisziele. Die vollständige Diff-Prüfung bleibt jedoch gemäß Befund [number withheld] offen. Eine Warnung zur ersetzten SongtiSC-Kursivschrift steht in `tasks/T087_validation/build/main.log:1920`; ihre visuelle Auswirkung wurde hier nicht beurteilt.

[number withheld]. **Kein Overleaf-Abgleich durch den Worker: nicht unabhängig prüfbar.** Die vorliegenden Skriptangaben melden keine Änderungen außerhalb des Schreibbereichs; daraus allein folgt kein Nachweis über sämtliche externen Aktionen.

## Nicht geprüft

Die vollständige Übereinstimmung aller Zahlen, Tabellen, Abbildungen und Querverweise mit ihren jeweiligen Outputs wurde nicht abschließend unabhängig geprüft. Ebenso wurden Code- und Datenrichtigkeit, Stichprobenfilter, Schätzverfahren, visuelles Layout und die vollständige Versionshistorie nicht geprüft; diese fallen außerhalb der Spezialrolle beziehungsweise waren im Rahmen dieses Reviews nicht vollständig belegbar.

Dieser Review ist prozessunabhängig vom Worker-Verlauf. Worker und Reviewer können derselben Codex-Modellfamilie angehören; korrelierte Fehler bleiben möglich. Ein externes menschliches oder anderes Modell-Audit bleibt für die Schätzungen eine Option des PI.