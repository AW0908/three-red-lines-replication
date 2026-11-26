## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: PASS


## Befunde

[number withheld]. **Für die Datenaufbereitung von T083 wurde kein abnahmerelevanter Fehler festgestellt.** Das primäre T077-Panel enthält [number withheld] eindeutige Markt-Firma-Datum-Schlüssel. Die [number withheld] A-Entwickler, [number withheld] A-Kontrollen, [number withheld] HK-Entwickler und [number withheld] HK-Kontrollen haben jeweils [number withheld] Beobachtungen. Ein eigener Vergleich jeder übernommenen Zeile mit den jeweiligen Ausgangspanels fand keine fehlenden Schlüssel und keine Abweichungen bei `rl1` oder `adv_missing`.

[number withheld]. **Die unterschiedliche Vorauszahlungsimputation bleibt eine Messgrenze.** Im primären HK-Panel ist `adv_missing` bei [number withheld] von [number withheld] Entwickler- und [number withheld] von [number withheld] Kontrollbeobachtungen gesetzt. T083 übernimmt diese Flags unverändert. Die unterschiedliche Häufigkeit kann den Gruppenvergleich beeinflussen; sie ist in `state/LIMITATIONS.md`, D1[number withheld] und D-HK, dokumentiert.

[number withheld]. **Der frühere Archivmangel ist für die Datenrolle behoben.** Die drei Archive für Vorzustand und beide Laufstände enthalten je [number withheld] Dateien und haben denselben SHA-[number withheld]-Wert. Auch ihre einzeln ausgelesenen Member-Hashes stimmen überein. Die Ausführungsprotokolle dokumentieren für beide Läufe den Kartenbefehl und Exitcode [number withheld]. Die Archive belegen die aufbewahrten Laufstände; sie ersetzen keinen unabhängigen Neulauf.

[number withheld]. **Prozessunabhängigkeit bedeutet hier keine vollständige Modellunabhängigkeit.** Die Karte nennt Codex als Worker, und dieser Datenreview erfolgt ebenfalls durch Codex. Korrelierte Fehler derselben Modellfamilie bleiben möglich. Ein externes menschliches Audit oder ein Audit durch ein anderes Modell bleibt für den PI eine Option.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt, soweit Datenrolle.** Eine unabhängige Berechnung aus den Panelwerten reproduziert die zehn gespeicherten Gruppenänderungskontraste mit maximaler Abweichung von \([number withheld]{,}[number withheld] \times [number withheld]^{[number withheld]}\) Prozentpunkten und die [number withheld] Ereigniszeitpunkte mit maximal \([number withheld]{,}[number withheld] \times [number withheld]^{[number withheld]}\) Prozentpunkten. Die Fenster sind links geschlossen und rechts offen; insbesondere gehört [number withheld] zu L, [number withheld] zu U. Fehlende RL1-Werte gelangen nicht in das Primärpanel (`26_identification.R:46–54, 105–113`; `29_window_regression.R:67–73`).

[number withheld]. **Nicht meine Rolle**, soweit Cluster-Inferenz und gemeinsame Tests betroffen sind. Die verwendeten Daten enthalten die fünf verlangten, aus RL1 konstruierten Outcomes; deren Fensterdefinitionen stehen in `26_identification.R:46–54`.

[number withheld]. **Belegt erfüllt hinsichtlich der Stichprobenüberleitung.** `t083_reconciliation_sample.csv` enthält für beide T066-Perioden jeweils [number withheld] vollständige Firmen. Nach der gespeicherten Propensity-Score-Regel verbleiben [number withheld] Entwickler und [number withheld] Kontrollen; [number withheld] Entwickler und [number withheld] Kontrollen werden ausgeschlossen. Ein eigener Zeilenvergleich fand keine Abweichung zwischen Retention und dem Intervall [[number withheld]; [number withheld]]. Bewertung der Schätzung, Intervalle und Vorzeichenerklärung: **nicht meine Rolle**.

[number withheld]. **Belegt hinsichtlich des Datenschutzes bestehender T077-Dateien:** Der Ausführungsnachweis meldet [number withheld] unveränderte geschützte Dateien; zusätzlich nennt der vorgegebene Freeze unveränderte Karteneingaben. Bewertung der Bootstrap-Inferenz und Seed-Tabelle: **nicht meine Rolle**.

[number withheld]. **Belegt hinsichtlich der archivierten Wiederholung:** Beide archivierten Laufstände und der Vorzustand stimmen für alle [number withheld] enthaltenen Dateien byteweise überein; beide Laufprotokolle dokumentieren den vollständigen Befehl und Exitcode [number withheld]. Die visuelle Prüfung der Abbildungen ist **nicht meine Rolle**.

[number withheld]. **Nicht meine Rolle:** Berichterstattung und Einordnung kausaler Aussagen.

Der vorgegebene Prüfkontext meldet keine seit Ausführungsbeginn geänderten Projektdateien außerhalb des Schreibbereichs. Das ist ein Änderungszeitnachweis, kein eigener vollständiger historischer Bytevergleich aller Projektdateien.

## Nicht geprüft

- Kein Analyseskript wurde ausgeführt: Der Review ist auf lesende Befehle ohne Schreibnebenwirkungen beschränkt. Insbesondere wurden Zufallsziehungen und Schätzungen nicht unabhängig neu erzeugt.
- Rohdatenbeschaffung, Währungsumrechnung und ursprüngliche HK-Stichtagszuordnung sowie die in T083 nicht neu konstruierten RL2-, RL3-, `mi_share`-, `jv_ta`-, `dose_pre`- und `distance`-Variablen wurden nicht erneut vollständig auditiert.
- Regressions- und Kovarianzinferenz, grafische Darstellung und Berichtstext gehören zu den anderen Reviewer-Rollen.