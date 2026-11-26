## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die historische Datenintegrität ist nicht geklärt; R2 ist nicht erfüllt.** Beide dokumentierten Kartenläufe enden am Integritäts-Guard mit Fehler. `replication/outputs/audit/T079/rework1_run2.log` weist [number withheld] historische Abweichungen aus, davon **[number withheld] blockierend**. Meine Auszählung von `replication/outputs/tables/t079_historical_differences.csv` ergibt [number withheld] fehlende Dateien insgesamt; vier davon stehen bereits als fehlend in der historischen Ausnahmeliste. Die [number withheld] Blocker betreffen damit nicht ausschließlich fehlende Dateien. Der Guard verhindert den Abschluss; aus dem Vergleich allein lässt sich weder ein Schaden durch T079 noch die Unbedenklichkeit der Abweichungen ableiten. Da die Integrität geschützter Projektdateien betroffen ist, geht die Klärung an Anton als PI.

[firm-specific excerpt withheld in public process copy]

[number withheld]. **Auswahl und Zahlungszähler sind in der lesenden Rekonstruktion konsistent.** Aus `t046_firm_years.csv` und der Crosser-Liste ergeben sich [number withheld] Kandidaten, davon [number withheld] zulässig. Der minimale Präfix umfasst sieben Firmenjahre und **[number withheld] RMB** von **[number withheld] RMB** positivem MI-Zuwachs: **[number withheld] %**. Die ersten sechs erreichen [number withheld] %. Das Zahlungsledger enthält [number withheld] eindeutige IDs: elf `candidate`, acht `unresolved`, keine bestätigte Zahlung. Der ausgewiesene bestätigte Zähler von null ist damit rechnerisch konsistent; er ist kein Nachweis, dass keine Zahlungen stattfanden.

[number withheld]. **Die gespeicherten Zusammenfassungen sind reproduzierbar dokumentiert, der Gesamtbefehl jedoch nicht erfolgreich abgeschlossen.** In `rework1_reproducibility.csv` stimmen die Hashes beider Läufe für [number withheld] Dateien überein; alle [number withheld] stimmen auch mit den aktuell abgelegten Dateien überein. Das belegt Bytegleichheit dieser Ausgaben, ersetzt aber nicht den von R2 verlangten Exit [number withheld].

## Abnahmekriterien

[number withheld]. **Auswahl und Nenner: teilweise belegt.** Die Auswahl und der minimale [number withheld]-%-Präfix wurden unabhängig rekonstruiert; die drei Ergebnisgrößen stehen getrennt in `t079_coverage.csv`. Die zeitliche Reihenfolge „Freeze vor neuer Merkmalskodierung“ wurde nicht unabhängig neu festgestellt.

[number withheld]. **Such- und Evidenzzeilen: nicht vollständig erneut geprüft.** Die gespeicherten Such- und Fallübersichten sind vorhanden; eine erneute vollständige Prüfung aller Originaldokumente und Suchprotokolle war in dieser Sitzung nicht Gegenstand meiner Nachprüfung. Fallsubstitution fiel bei der Auswahlrekonstruktion nicht auf.

[number withheld]. **Zahlungszählung und Schutz früherer Outputs: nicht erfüllt.** Es werden keine bestätigten Einzelzahlungen gezählt und die [number withheld] Zahlungs- beziehungsweise Lücken-IDs sind eindeutig. Der geforderte Nachweis unveränderter früherer Outputs ist angesichts der [number withheld] blockierenden Integritätsabweichungen projektweit nicht erbracht.

[number withheld]. **Datenbezogene Quellenkorrektur: teilweise belegt.** Die Haichuan-Zuordnung ist anhand der Originalseiten korrigiert und `T079-C0[number withheld]` bleibt `pending`. Eine erneute vollständige Prüfung aller übrigen klassifizierten Merkmale und Originalseiten erfolgte nicht. Populations-, Kausal- und Textinterpretation: **nicht meine Rolle**.

[number withheld]. **Reproduzierbarkeit und Datenprüfungen: teilweise belegt.** Die [number withheld] dokumentierten Zusammenfassungen sind zwischen den Läufen und gegenüber dem aktuellen Stand hashgleich; der Integritätsblocker ist ausdrücklich berichtet. Der vollständige Kartenbefehl endet laut beiden Logs mit Fehler.

[number withheld]. **R1: belegt erfüllt.** Alte Aussagen sind als ersetzt markiert; Korrektur, Fallübersicht, Memo und `T079-C0[number withheld]` sind miteinander konsistent und die maßgeblichen Originalseiten wurden lesend geprüft.

[number withheld]. **R2: nicht erfüllt.** Die Baseline ist gegenüber der Rework-Sicherung bytegleich; die Ausnahmeliste enthält dieselben [number withheld] Pfade wie die gesicherte historische Differenzdatei. Ein Exit [number withheld] liegt wegen der [number withheld] zusätzlichen Blocker nicht vor. Die vollständige inhaltliche Herleitung jedes einzelnen Ausnahmegrundes aus der Zuordnungsdatei wurde nicht neu verifiziert.

[number withheld]. **R3: für die gesicherten Tabellen belegt.** Von [number withheld] gesicherten Tabellen unterscheiden sich fünf: Amendment-Ausgabe, Fallübersicht, Terms sowie die beiden Integritätsberichte. Die übrigen verglichenen Tabellen, darunter Auswahl, Zahlungen und Abdeckung, sind bytegleich. Eine vollständige Prüfung aller früheren Projektdateien folgt daraus nicht.

## Nicht geprüft

- Kein schreibender R-Gesamtbuild und keine neue Extraktion ausgeführt. Die dokumentierten Laufprotokolle und gespeicherten Hashes wurden lesend geprüft.
- Keine vollständige Neuerhebung des vorgelagerten Panels, aller Originalquellen, Vertragsmerkmale oder Suchläufe; fehlende Verträge und Zahlungsbelege bleiben ungeklärt. Regressionen und Proposaltext sind nicht meine Rolle.
- Die Herkunft und sachliche Unbedenklichkeit der [number withheld] blockierenden Abweichungen sind nicht festgestellt. Sie benötigen eine dokumentierte Prüfung und Entscheidung im bestehenden PI-Prozess; die Baseline darf dafür nicht still ersetzt werden.
- Worker und Reviewer gehören zur Codex-Modellfamilie. Die Prüfung ist prozessunabhängig, aber nicht vollständig modellunabhängig; korrelierte Fehler bleiben möglich. Ein externes menschliches Audit oder ein Audit durch eine andere Modellfamilie bleibt für den PI eine Option.