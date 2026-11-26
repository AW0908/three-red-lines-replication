## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Die korrigierte Haichuan-Begründung und ihre maschinenlesbaren Quellenverweise stimmen nicht vollständig überein.** `replication/outputs/tables/t079_terms.csv:2` begründet die G-Zuordnung mit der gemeinsamen Mutterkontrolle auf Seite [number withheld], verweist unter `source_evidence_ids` aber nur auf `T079-W-E0[number withheld];T079-E0[number withheld]`, also die Seiten [number withheld] und [number withheld]. Der Beleg für Seite [number withheld] ist `T079-E0[number withheld]` (`replication/data/processed/t079_evidence.csv:1254`) und fehlt auch in den entsprechenden `own_group`-Zeilen von `t079_feature_sources.csv`. Zudem markiert `t079_rework1_amendments.csv:2` das frühere Amendment `T079-W-A0[number withheld]` als ersetzt, obwohl dessen Änderung am Feld `source_evidence_ids` im Ergebnis bestehen bleibt. Damit ist die korrigierte Begründung zwar lesbar, aber über die ausgewiesenen Feature-Quellen nicht vollständig nachvollziehbar. Die Belegverweise und die Ersetzungsbeziehung müssen konsistent berichtigt werden.

[number withheld]. **Der Gesamtbuild ist laut den abgelegten Protokollen blockiert.** Beide Läufe enden am historischen Integritäts-Guard; `replication/outputs/audit/T079/rework1_run2.log:13`–`[number withheld]` meldet [number withheld] blockierende Abweichungen und einen Fehler. Das ist mit dem Worker-Bericht konsistent. Die Prüfung und Entscheidung über diese Abweichungen liegen außerhalb der Consistency-Rolle; der PI muss den Befund im dafür vorgesehenen Prozess erhalten.

## Abnahmekriterien

[number withheld]. **Auswahl und Abdeckungsnenner: belegt erfüllt, soweit Text-Output-Konsistenz.** `case_memo.md:4`–`[number withheld]` stimmt nach Rundung mit `t079_coverage.csv` und `t079_selection_summary.csv` überein: sieben Firmenjahre, fünf Firmen, [number withheld] % Auswahlabdeckung sowie getrennte Zahlungs- und Klassifikationsbeträge von jeweils null. Die Auswahlbildung selbst ist nicht meine Rolle.

[number withheld]. **Suchlog und Evidenz für jeden Fall: nicht meine Rolle.** Das Memo führt sieben Fälle auf; Vollständigkeit und Qualität der Quellensuche prüft die Data-Rolle.

[number withheld]. **Zahlungsverknüpfung, Doppelzählung und Schutz alter Outputs: nicht meine Rolle.** Die Nullbeträge im Memo stimmen mit `t079_coverage.csv` und `t079_category_amounts.csv` überein. Dokumentarische Verknüpfung und Dateiintegrität sind damit nicht geprüft.

[number withheld]. **Klassifikationen und Quellenbelege: nicht erfüllt, soweit Konsistenz.** Die Haichuan-Begründung und ihre Feature-Quellenverweise sind gemäß Befund [number withheld] nicht vollständig abgestimmt. Das Memo kennzeichnet neue Tatsachenbehauptungen als PI-offen und interpretiert null bestätigte Zahlungen nicht als Nachweis fehlender Zuflüsse (`case_memo.md:3`–`[number withheld]`). Die fachliche Anwendung der Rubrik und Prüfung der Originalseiten sind nicht meine Rolle.

[number withheld]. **Zwei identische Zusammenfassungsläufe und begrenzte Schlussfolgerungen: teilweise belegt.** `rework1_reproducibility.csv` dokumentiert für [number withheld] Dateien gleiche Hashes der beiden Läufe; das Memo grenzt die Schlussfolgerungen ein. Die Gesamtläufe endeten dennoch mit einem Guard-Fehler. Die fachlichen Prüfungen und der Retrieval-Bedarf sind nicht meine Rolle.

- **R1: nicht vollständig erfüllt.** Memo, Fallübersicht und Claim `T079-C0[number withheld]` widersprechen sich in der korrigierten Sachbehauptung nicht. Die Quellen- und Amendment-Verweise sind jedoch gemäß Befund [number withheld] nicht konsistent.
- **R2: nicht erfüllt hinsichtlich des dokumentierten Exit-[number withheld]-Kriteriums.** Beide Protokolle enden mit dem Guard-Fehler. Inhaltliche Prüfung der Ausnahmen und Baseline: nicht meine Rolle.
- **R3: belegt erfüllt, soweit verglichene Ergebnisdateien.** Auswahl, Zahlungsledger, Kategorien und Abdeckung sind gegenüber den gesicherten Vorversionen bytegleich. Fallübersicht, Term- und Amendment-Ausgaben sowie Integritätsberichte unterscheiden sich; die Quellenreferenz-Änderung ist jedoch gemäß Befund [number withheld] nicht konsistent nachgeführt.

## Nicht geprüft

Original-PDF-Seiten, materielle Richtigkeit der Kodierung, Auswahlalgorithmus, Datenintegrität, Schreibbereich und die Ursache der Guard-Abweichungen wurden in dieser Consistency-Rolle nicht unabhängig geprüft. Die Skripte wurden wegen ihrer Schreibnebenwirkungen nicht ausgeführt. T079 integriert laut Karte keine Ergebnisse in das Proposal; eine vollständige Prüfung sämtlicher bestehender Proposalzahlen und Querverweise war daher nicht Gegenstand dieses Reviews.

Dies ist eine prozessunabhängige Prüfung; Worker und Reviewer können derselben Codex-Modellfamilie angehören. Korrelierte Fehler bleiben möglich. Ein externes menschliches oder anderes Modell-Audit bleibt für den PI eine zusätzliche Option.