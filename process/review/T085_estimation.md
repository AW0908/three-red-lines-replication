## Rolle: estimation (declared=claude, effective=claude, high, Modell=opus) – VERDICT: PASS


## Befunde

[number withheld]. **Geringfügig, blockiert nicht: Die M̄-Definition lässt den ersten Schritt nach der Politik offen.** In `proposal/sections/06_preliminary_analysis.tex:43` steht: "the absolute change in the deviation from parallel trends between consecutive post-policy periods is at most $\bar M$ times the largest absolute change between consecutive pre-policy periods". Bei Rambachan–Roth Δ^RM gilt die Schranke für alle t ≥ [number withheld]. Sie umfasst also auch den Schritt von der Referenzperiode ([number withheld]H2, δ=[number withheld]) zur ersten Post-Periode. Wörtlich gelesen würde M̄ = [number withheld] einen konstanten Niveausprung nach [number withheld]H2 zulassen. Das widerspricht dem folgenden Satz "without any allowed trend deviation ($\bar M=[number withheld]$)" und den endlichen C-LF-Intervallen in `t078_sensitivity.csv` (A: [[number withheld], [number withheld]] pp). Die Formulierung übernimmt die Karte (Rework [number withheld]) wörtlich. Das Vorzeichen stimmt: Die Schranke bezieht sich auf Änderungen zwischen aufeinanderfolgenden Perioden, und das Pre-Maximum ist max|Δδ_pre|. Keine Zahl ist betroffen. Vorschlag an den PI, kein Abnahmehindernis: den Zusatz "starting from the [number withheld]H2 reference" einfügen.
[number withheld]. **Geringfügig: Die Holm-Familie wird nicht genannt.** In der Tabellenzeile "Holm-adjusted bootstrap $p$" ([number withheld]/[number withheld]) steht nicht, über welche Familie korrigiert wird. Laut `t083_specification.csv` ("Holm: two markets per outcome/run; Z primary") sind es die zwei Märkte. Nachgerechnet: p_raw [number withheld] und [number withheld] → Holm max([number withheld]·[number withheld]; [number withheld]·[number withheld]) = [number withheld] für beide. Der Wert ist richtig, nur der Umfang der Korrektur ist für Lesende nicht sichtbar.
[number withheld]. **Keine Übertragungsfehler.** Alle Schätzzahlen in `tab:t0[number withheld]_window`, in Abschnitt [number withheld] und im Abgleichsabsatz stimmen mit den Modell-Outputs überein:
   - **Z:** A [number withheld], Cluster [[number withheld], [number withheld]], Bootstrap [[number withheld], [number withheld]]; HK [number withheld], [[number withheld], [number withheld]], [[number withheld], [number withheld]]. Quelle: `t083_regressions.csv` Z-Zeilen bzw. t0[number withheld]_ci.
   - **L:** A [number withheld], [[number withheld], [number withheld]], [[number withheld], [number withheld]]; HK [number withheld], [[number withheld], [number withheld]], [[number withheld], [number withheld]].
   - **Vortests:** F-Test-p A Z [number withheld] und L [number withheld], HK Z [number withheld] und L [number withheld]. Quelle: `t083_joint_pretests.csv`, cluster_F_p, df [number withheld]/[number withheld] bzw. [number withheld]/[number withheld].
   - **DR-DiD:** [number withheld] [[number withheld], [number withheld]] mit [number withheld]/[number withheld] Firmen; unbereinigt [number withheld]. Quelle: `t083_reconciliation.csv`, Schritte d und e.
   - **T078-Zielgrößen:** [number withheld] und [number withheld]. Quelle: `t078_original_targets.csv`.
   - **Null im robusten Intervall:** für A schon bei M̄ = [number withheld]; für HK erst ab M̄ = [number withheld], bei M̄ = [number withheld] liegt das HK-Intervall bei [[number withheld], [number withheld]]. Quelle: `t078_sensitivity.csv`. Das gilt bei beiden Gittergrößen ([number withheld] und [number withheld]).
   - **HK-Stützung:** [number withheld] Firmen-Halbjahre vor der Politik ergeben sich aus `t083_support.csv` (L, HK, developer: [number withheld][number withheld][number withheld][number withheld][number withheld][number withheld]), davon [number withheld] Firmen am Stichtag [number withheld]H2.

## Abnahmekriterien

[number withheld]. **Gleichung, Bedeutung, Annahmen, Zahlen: belegt erfüllt, soweit meine Rolle reicht.**
   - Gl. `eq:window_twfe` entspricht der Spezifikation in `t083_specification.csv` ("Y ~ Developer*Post | firm + date"). Abhängige Variable, Interaktion, Firmen- und Datumseffekte und die Referenz [number withheld]H2 für die Event Study stimmen überein.
   - Die Deutung von β als Differenz der Veränderung vom mittleren Pre- zum mittleren Post-Wert ist durch `t083_reconciliation.csv` belegt: Schritt a = Schritt c = [number withheld]. Das Panel ist balanciert: [number withheld] = [number withheld]·[number withheld] und [number withheld] = [number withheld]·[number withheld].
   - Die Cluster-Intervalle sind t-Intervalle mit G−[number withheld] Freiheitsgraden ([number withheld] bzw. [number withheld]); der F-Test hat [number withheld] Restriktionen.
   - Die Annahmen sind genannt: parallele Trends, keine Antizipation oder Spillover, gleiche Messung und Selektion, keine entwicklerspezifischen Schocks. Ebenso die Grenzen der festen Effekte, die ergebnisinformierte Fensterwahl und die Survivor-Selektion.
   - Rest siehe Befund [number withheld], nicht blockierend.
[number withheld]. **Märkte getrennt, Vortest, keine kausale Überzeichnung: belegt erfüllt, soweit meine Rolle reicht.**
   - Spalten für A und HK getrennt.
   - Die A-Ablehnung des Vortests steht in der Tabelle ([number withheld]/[number withheld]), in der Note und in `04_empirical_model.tex:89`. Die Nicht-Ablehnung wird dort ausdrücklich nicht als Beleg paralleler Trends gewertet.
   - Die dünne HK-Stützung steht in der Note.
   - Die Sensitivität ist richtig Z und der [number withheld]H2-Referenz zugeordnet und von der gepoolten Pre-Referenz der Regression abgegrenzt.
   - Das Vorzeichen des DR-DiD wird als angepasstes Gegenfaktum erklärt, nicht als Widerspruch.
[number withheld]. **Seitenzahl, Referenzen, Overfull Boxes, Abstract: nicht meine Rolle.**
   - Nur kurz geprüft: `tasks/T085_validation/build/main.log` enthält keine "Overfull"-Meldungen und keine undefinierten Referenzen. Es gibt nur eine Font-Shape-Warnung für SongtiSC kursiv.
   - `review/T085_latex.txt` meldet eine fehlerfreie Übersetzung.
[number withheld]. **Schreibbereich: nicht meine Rolle.** Das Skript meldet keine Änderungen außerhalb des Schreibbereichs. Laut `review/T0[number withheld]_proposal.diff` liegen alle Änderungen in Dateien des Schreibbereichs.

## Nicht geprüft

- Die Schätzungen habe ich nicht neu gerechnet; es gilt nur die Lesepflicht, ich habe keine Skripte ausgeführt. Geprüft habe ich die Übertragung aus den abgenommenen CSVs und die rechnerische Konsistenz der Holm-Korrektur, Freiheitsgrade, Balanciertheit und Stützungszahlen.
- Die HonestDiD-Gewichte (num_post = [number withheld], Gewicht [number withheld] auf der ersten Post-Periode, vermutlich [number withheld]H1) habe ich nicht gegen die T077-Dynamics-Datumsliste abgeglichen. Das wurde bei T078 abgenommen.
- Die Event-Study-PDFs habe ich nicht visuell geprüft.
- Zahlen außerhalb der Fensterregression habe ich nicht geprüft: Bunching, D = [number withheld], Audit, Einleitung, Abstract. Sie gehören zur Rolle consistency.
- Sprache und Seitenlimit gehören nicht zu meiner Rolle.
- Unabhängigkeit: Ich gehöre zur selben Modellfamilie wie der Co-PI (Claude). Prozessunabhängigkeit ist gegeben, Modellunabhängigkeit nicht. Korrelierte Fehler bleiben möglich, etwa dass die Paraphrase der Karte zu Δ^RM übernommen wurde. Für die High-Stakes-Aussage zur Sensitivität bleibt dem PI als Option ein Abgleich der M̄-Definition an Rambachan und Roth ([number withheld]). Der Bib-Eintrag ist als UNVERIFIED markiert.
