## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Die vollständige Zahlenübereinstimmung ist für diesen Review nicht belegt.** Der lesende Abgleich bestätigt, dass das in `public_release/docs/ai-usage.html:[number withheld]` eingebettete JSON dem separaten `docs/data/ai_usage_summary.json` entspricht. Die CSV enthält [number withheld] Zeilen: [number withheld] Abschlusszeilen und [number withheld] Startvermerke. Rollen- und Providerzählungen stimmen mit dem JSON überein; die [number withheld] vorhandenen Tokenwerte im Snapshot ergeben [number withheld]. Auch [number withheld]/[number withheld] = [number withheld] % auf `docs/index.html:[number withheld]–[number withheld]` stimmt. Der Abgleich **aller** dargestellten Werte mit den einzelnen Quellereignissen und Tokenzeilen wurde von mir aber nicht abgeschlossen. `tasks/T096_validation/recount.csv` dokumentiert [number withheld] Übereinstimmungen; allein daraus folgt noch kein vollständig unabhängig bestätigter Befund. Ein konkreter Zahlenfehler wurde bei den durchgeführten Stichproben nicht festgestellt.

[number withheld]. **Der Widerspruch zur Werkzeugunabhängigkeit im Proposal bleibt bestehen, ist aber als Folgepunkt dokumentiert.** `proposal/appendix/ai_use.tex:43` schreibt allen übrigen Prüfungen Werkzeuge zu, die sich vom Worker unterscheiden; dieselbe Datei beschränkt die entsprechende Pflicht seit dem [number withheld]. Oktober auf die Estimation-Prüfung. Die spätere Rollenverteilung erlaubt Codex sowohl beim Worker als auch in Review-Rollen. `tasks/T096_validation/consistency.md` benennt den Widerspruch und verweist die Korrektur an T086. Eine Proposal-Änderung gehört laut Karte nicht zu T096.

[number withheld]. **Der historische Abgleich ist gegenüber dem vorigen Review nachvollziehbarer dokumentiert.** `tasks/T096_validation/historical_events.csv` enthält [number withheld] Karten-, [number withheld] Rework-Gruppen- und [number withheld] Override-Einträge; diese Zahlen entsprechen dem Proposal-Anhang. `historical_recount.py` legt Stichtag und Gruppierungsregel offen. Ich habe die zugehörigen Quellzeilen nicht einzeln vollständig gegen die Ereignisdateien geprüft; die bloße Zahl der Belege bestätigt deren inhaltliche Zuordnung nicht vollständig.

## Abnahmekriterien

[number withheld]. **Nicht vollständig prüfbar.** Die oben genannten Summen und die Gleichheit der beiden JSON-Fassungen sind bestätigt. `recount.csv` weist für [number withheld] Maße Übereinstimmung aus. Die Differenz von [number withheld] zu [number withheld] wird durch [number withheld] Startvermerke erklärt; der vollständige unabhängige Abgleich sämtlicher dargestellter Zahlen und Tokenquellen bleibt offen.

[number withheld]. **Teilweise belegt; Quellenvalidierung nicht meine Rolle.** Die Seite zeigt Tokenbeträge mit `runs_with_tokens / runs_total`, erläutert fehlende Werte und weist Claude-Modelle nur bei protokollierter Modellfamilie aus (`ai-usage.html:[number withheld]–[number withheld], [number withheld]–[number withheld]`). Die Prüfung der einzelnen Tokenquellen und ihrer Zuordnung fällt in die Datenrolle.

[number withheld]. **Belegt erfüllt, soweit Konsistenz betroffen ist.** Die Ausschlussliste und die Einschränkung auf Prozess- statt Modellunabhängigkeit stehen auf der AI-Usage-Seite (`ai-usage.html:[number withheld]`). Die Architektur nennt die Rollenverteilung zum [number withheld]. November [number withheld] und ihre Konfigurierbarkeit (`architecture.html:[number withheld]`).

[number withheld]. **Nicht meine Rolle.** Browserdarstellung, Offlinebetrieb, Netzwerkanfragen und Bedienbarkeit sind gesondert zu prüfen. Die spätere Kartenfassung ersetzt die ursprüngliche Pause-Anforderung.

[number withheld]. **Nicht meine Rolle.** Sicherheits-, Dateityp- und Logprüfung gehören zur Daten- beziehungsweise Sicherheitsprüfung.

[number withheld]. **Belegt erfüllt hinsichtlich der Dokumentation.** `tasks/T096_validation/consistency.md` nennt den Proposal-Widerspruch, den Folgepunkt T086 und die zeitliche Einordnung des AI-Usage-Logs. Die historischen Einzelereignisse wurden von mir nicht vollständig nachgeprüft.

[number withheld]. **Nicht meine Rolle.** Schreibbereich, Dateihashes und Sprachabnahme sind getrennt zu prüfen.

## Nicht geprüft

- Vollständige Neuzählung aller Verdict-, PI-Ereignis-, Status- und Tokenwerte aus ihren jeweiligen Einzelquellen sowie jede dynamisch erzeugte Zahl.
- Proposalzahlen außerhalb des T096-Abgleichs, Tabellen und Abbildungen des Papers, Querverweise sowie die Richtigkeit von Analysecode und Forschungsdaten: Sie liegen außerhalb dieser Konsistenzprüfung.
- Tatsächliches Browserverhalten und Netzwerkanfragen. `tasks/T096_validation/offline_runtime.json` bezeichnet den Test als minimale DOM-Simulation ohne echtes Browserlayout und ohne Netzwerküberwachung.
- Eine frische Provider-Sitzung und die konkrete Modellidentität des Workers kann ich nicht unabhängig bestätigen. Worker und Reviewer können derselben Codex-Modellfamilie angehören; Prozessunabhängigkeit beseitigt mögliche korrelierte Modellfehler nicht.