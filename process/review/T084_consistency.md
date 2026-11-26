## Rolle: consistency (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die geschützte Eingabebaseline weist weiterhin drei Abweichungen auf; die formale Klärung liegt beim PI.** Unabhängige SHA-[number withheld]-Prüfung bestätigt Änderungen an `replication/README.md`, `state/STATE.md` und `tasks/T082.md` gegenüber `review/T0[number withheld]_baseline.sha2[number withheld]:[number withheld]`. Die Karte benennt diese als bekannte historische Abweichungen (`tasks/T084.md:90–91`); `public_release/validation/T084_R1_SCOPE.json:6–11` erklärt ausdrücklich, dass sie nicht erlassen wurden. Nach `agents/TEAM.md:43` und `agents/review.sh:121–124` erzwingt Eingabedrift ESCALATE. Dies ist kein neu nachgewiesener wissenschaftlicher Fehler und kein Beleg für einen Schreibverstoß des aktuellen Workers. Nächster Schritt: ausdrückliche PI-Disposition der historischen Abweichungen bei erhaltener Baseline.

[number withheld]. **Die überprüfte Release-Konsistenz ist ansonsten belegt.** Alle [number withheld] Freeze-Dateien blieben unverändert. Unabhängig geprüft: [number withheld] manifestierte Payload-Dateien ohne fehlende Dateien, zusätzliche Dateien, Größen- oder Hashabweichungen; keine Pfade mit Endung „ [number withheld]“. Genau [number withheld] Inhaltsänderungen entsprechen dem Änderungsverzeichnis; [number withheld] wissenschaftliche Code-, Daten- und Ergebnisdateien sind gegenüber dem historischen Manifest bytegleich.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt, soweit Consistency betroffen.** Die sechs in `T084_ACCEPTANCE.json` genannten Builddateien sind bytegleich mit `replication/`; die dokumentierte Reihenfolge umfasst [number withheld] Schritte. Alle [number withheld] HK-Dateien entsprechen dem Prüfinventar. Die [number withheld] akzeptierten Ergebnisprüfsummen stimmen; sämtliche [number withheld] davon öffentlich vorhandenen Kopien sind bytegleich. T077 ist ausdrücklich als „not yet in the proposal“ gekennzeichnet (`public_release/README.md:27–36`). Die Zahlen und Rundungen der T076-HK-Tabelle stimmen mit den zugehörigen CSV-Dateien überein.

[number withheld]. **Belegt erfüllt hinsichtlich Inventar und Dokumentation.** `process/` enthält [number withheld] Dateien; alle [number withheld] öffentlichen Quellenhashes stimmen mit `SOURCE_INVENTORY.csv` überein. Workflow, Rollen und historische Bedeutung sind in `process/README.md` erläutert. Keine im Manifest als withheld geführte Datei ist vorhanden. Vollständige Lizenz- und Datenprovenienzprüfung: **nicht meine Rolle**.

[number withheld]. **Belegt erfüllt hinsichtlich dokumentierter Behandlung; Datenfreiheit nicht abschließend geprüft.** Scanergebnisse und Redaktionsverzeichnis liegen vor. Die abweichende öffentliche Kopie von `t024_dependency_check.txt` ist durch zwei Pfadredaktionen dokumentiert (`T084_REDACTIONS.csv:2–3`). Der vollständige Ausschluss aller Wind-abgeleiteten Einzelwerte ist **nicht meine Rolle**; hierzu ist der Data-Review maßgeblich.

[number withheld]. **Belegt erfüllt für die definierten Rohtextmuster.** Unabhängig rekonstruierte [number withheld] Namens-, Account- und Initialentreffer in [number withheld] Dateien stimmen vollständig mit `T084_ANONYMITY.csv` überein. Die Dokumentation behauptet keine zertifizierte Anonymität des tatsächlichen Spiegels.

[number withheld]. **Formal nicht erfüllt wegen Befund [number withheld].** Die [number withheld] Git-Verwaltungsdateien stimmen mit dem Sitzungsausgangszustand überein. Kein zusätzlicher Schreibverstoß des aktuellen Workers nachgewiesen; daraus folgt jedoch keine Aufhebung der historischen Eingabedrift.

[number withheld]. **R1: belegt erfüllt.** Die [number withheld] dokumentierten Duplikatdateien stimmen mit den historischen Manifesthashes überein; sechs weitere Verzeichnisbäume sind als leer dokumentiert.

[number withheld]. **R2: belegt erfüllt.** Beide Prüfungen sind mit [number withheld] Sekunden Abstand dokumentiert (`T084_R1_path_check.csv:2–3`). Die aktuelle unabhängige Vollprüfung bestätigt Manifest und Pfade erneut.

[number withheld]. **R3: belegt erfüllt.** Tatsächliche und dokumentierte Änderungsmenge umfassen jeweils genau [number withheld] Dateien, ohne fehlende oder zusätzliche Einträge.

## Nicht geprüft

- Keine Analyseskripte, Build- oder Schreibprüfungen ausgeführt. Der dokumentierte Dry-Run zeigt erwartete Eingabestopps; ein vollständiger wissenschaftlicher Rebuild wird zutreffend nicht behauptet.
- Keine erneute Prüfung sämtlicher Proposal-Zahlen, Gleichungen und Literaturverweise: T084 verändert keinen Proposaltext. Geprüft wurden die Release-Dokumentation und die einschlägigen Outputkopien.
- Keine eigenständige Schätzungs-, Identifikations-, Lizenz- oder vollständige Wind-Provenienzprüfung; keine OCR sämtlicher Abbildungen und keine Prüfung des entfernten anonymen Spiegels.
- Frische, lesende Codex-Reviewer-Sitzung ohne Beteiligung an der Ausführung. Worker und Reviewer gehören derselben Modellfamilie an; korrelierte Fehler bleiben möglich. Dies ist Prozessunabhängigkeit, keine vollständige Modellunabhängigkeit.