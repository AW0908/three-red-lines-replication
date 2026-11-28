## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der verlangte quelltext- und zellgebundene Abgleich erfasst nicht jede Zahlenstelle in geändertem Text.** `tasks/T099_validation/check_numbers.py:364–386` behandelt Zahlenfolgen, die gegenüber dem früheren Text unverändert sind, als `unchanged_numeric_sequence`, ohne sie deshalb mit einer Outputzelle zu vergleichen. Das Inventar zählt [number withheld] solche Tokens (`tasks/T099_validation/number_coverage_summary.json`); darunter stehen etwa die Bootstrapzahlen [number withheld] und [number withheld] in `proposal/sections/04_empirical_model.tex:19`. Nicht jedes Token ist eine empirische Zahl, aber die pauschale Behandlung belegt den in Rework [number withheld] C verlangten Vergleich **für jede in T099 geänderte Zahlenstelle** nicht. Die gemeldeten [number withheld] bestandenen Prüfungen schließen diese Lücke nicht aus. Der Worker sollte die betroffenen empirischen Zahlenstellen quelltextgebunden gegen die passenden Outputzellen prüfen und die Abdeckung entsprechend nachweisen.

[number withheld]. **Die Hierarchie der Vergleichsgrößen ist im Proposal nicht durchgehend eindeutig.** Die Einleitung und die Note zu Tabelle [number withheld] bezeichnen den marktangepassten gepoolten Kontrast [number withheld] als primären deskriptiven Kontrast (`proposal/sections/01_introduction.tex:21`, `proposal/tables/t051_robustness.tex:33`). Die Online-Appendix-Tabelle nennt dagegen sowohl „All developers“ mit [number withheld] als auch „Balanced developers“ mit [number withheld] „Co-primary“; ihre Note wiederholt diese Einstufung (`proposal/tables/t061_results.tex:111–116`). Ohne Einordnung, dass sich diese Bezeichnung allenfalls auf die frühere Familie der A-Kontrollvergleiche bezieht, ist die Rangfolge zwischen Haupttext und Anhang widersprüchlich. Das betrifft K1.[number withheld] und die ausdrücklich verlangte Streichung von „co-primary“ in Rework [number withheld].

## Abnahmekriterien

[number withheld]. **K1–K4 und Reworks: nicht erfüllt**, soweit Konsistenz betroffen ist. Die genannten Punkte zur Hierarchie und zum vollständigen Zahlenabgleich sind offen. Im Übrigen sind unter anderem die Einschränkung des Konzentrationsbefunds und der Verweis auf B4[number withheld] in `proposal/sections/06_preliminary_analysis.tex:46–50` vorhanden; B4[number withheld] enthält das Gitter und die Inputkoeffizienten (`proposal/tables/t099_sensitivity.tex:21–65`). Die sprachliche Gesamtprüfung ist nicht meine Rolle.

[number withheld]. **Haupttext höchstens [number withheld] Seiten und sauberer Build: teilweise belegt, im Übrigen nicht meine Rolle.** `tasks/T0[number withheld]_validation/build/main.aux` setzt `sec:main_end` auf Seite [number withheld]; `review/T099_latex.txt` meldet eine fehlerfreie Übersetzung. Einen eigenen Build habe ich wegen des Schreibverbots nicht ausgeführt.

[number withheld]. **Keine neue Zahl ohne Quelle; kein Befund gestrichen: nicht vollständig belegt.** Stichprobenweise passen die Tabellenwerte zu den angegebenen Outputs: etwa Tabelle [number withheld] für A-Aktien, $Z=[number withheld]$ mit clusterbasiertem Intervall $[[number withheld]]$, zu `t083_regressions.csv`. Die vollständige geforderte Zahlenabdeckung ist wegen Befund [number withheld] nicht nachgewiesen. Der Erhalt sämtlicher Befunde wurde nicht vollständig unabhängig nachvollzogen.

[number withheld]. **Kein Mirror-Link; GitHub- und Projektlink korrekt: lokal belegt erfüllt.** Die beiden in der Karte vorgegebenen Adressen und der Release-Name stehen in `proposal/sections/05_context_data.tex:26`; die lokale Suche nach `anonymous.[number withheld]open` in den Proposal-TeX-Dateien ergab keinen Treffer. Die Erreichbarkeit wurde nicht geprüft.

[number withheld]. **Kein Overleaf-Abgleich durch den Worker: nicht meine Rolle.** Der zur Verfügung gestellte Schreibbereichsbefund meldet keine Änderungen außerhalb des Schreibbereichs; daraus allein lässt sich kein externer Abgleich ausschließen.

## Nicht geprüft

- Korrektheit der Schätzverfahren, Daten und zugrunde liegenden Analyseskripte sowie deren Filter- und Kovarianzeigenschaften: außerhalb der Consistency-Spezialrolle.
- Vollständiger unabhängiger Abgleich sämtlicher unveränderter Proposalzahlen, aller Abbildungen und aller Literaturverweise. Der Review konzentrierte sich auf T099 und die vorgelegten Nachweise.
- Netzwerk-Erreichbarkeit der Links, tatsächlicher Release-Tag und ein erneuter Build: wegen des Verbots von Netz- und Schreibzugriffen nicht ausgeführt.
- Die Sitzung ist prozessunabhängig vom Worker-Verlauf. Worker und Reviewer können dieselbe Codex-Modellfamilie verwenden; korrelierte Fehler bleiben möglich. Ein externes menschliches oder anderes Modell-Audit bleibt als zusätzliche Option für den PI offen.