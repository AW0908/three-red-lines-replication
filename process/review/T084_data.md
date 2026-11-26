## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die geschützte Eingabebaseline weicht weiterhin bei drei Dateien ab.** Mein unabhängiger SHA-[number withheld]-Abgleich gegen `review/T084_baseline.sha256` bestätigt Änderungen an `replication/README.md`, `state/STATE.md` und `tasks/T082.md`. Dies entspricht `public_release/validation/T084_R1_SCOPE.json:6–11`. Die Karte dokumentiert die historische Abweichung (`tasks/T084.md:90–91`), hebt die Integritätsregel aber nicht auf. Nach `agents/TEAM.md:43` und `agents/review.sh:120–124` erzwingt sie ESCALATE. **Der PI muss diese Abweichungen formal behandeln; ein PASS ist derzeit ausgeschlossen.** Daraus folgt keine nachgewiesene Veränderung wissenschaftlicher Daten durch den aktuellen Worker.

Weitere inhaltliche Fehler im geprüften Datenexport wurden nicht gefunden. Der aktuelle Freeze stimmt auch am Ende dieser Prüfung vollständig.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt, soweit Datenexport und Datenaufbereitung betroffen.**
   - Alle [number withheld] enthaltenen Manifestpfade existieren mit passender Größe und SHA-[number withheld]; keine zusätzlichen Payload-Dateien und keine vorhandene Datei aus den [number withheld] Withheld-Einträgen.
   - Öffentlicher Panelauszug unabhängig vollständig rekonstruiert: [number withheld] → [number withheld] Zeilen, [number withheld] → [number withheld] Firmen, [number withheld] → [number withheld] Spalten. Genau [number withheld] Wind-Firmen und zwölf dokumentierte Spalten entfernt; sämtliche behaltenen Werte entsprechen dem Original. Keine doppelten Firma-Datum-Schlüssel und keine Firmen mit gemischter EastMoney-/Wind-Quellenhistorie. Beleg: `release_tools/build_release.py:[number withheld]–[number withheld]–[number withheld]` unter `public_release/`.
   - Alle [number withheld] HK-Rohdateien stimmen mit Manifest und internen Quellen überein. Die beiden HK-Panel-/Mitgliedschaftsdateien sind bytegleich mit den internen Outputs.
   - HK-Aufbereitung unabhängig nachgerechnet: [number withheld] Registerfirmen, [number withheld] zugelassen, [number withheld] mit Bilanzdaten, [number withheld] Panelzeilen, [number withheld] vollständig balancierte Firmen. Alle [number withheld] Bilanzwerte einschließlich fehlender Werte stimmen mit den einzelnen Rohdateien überein; keine widersprüchlichen oder wiederholten relevanten Join-Schlüssel.
   - Datumszuordnung, Firmenkennungen, Vorauszahlungssumme, Missingness-Flags, Nenner und RL1 stimmen für sämtliche HK-Panelzeilen. Bestätigt: [number withheld] imputierte Zeilen unter den balancierten Kontrollen und [number withheld] vollständig ohne diese Imputation beobachtete Kontrollfirmen. Beleg: `public_release/code/25_hk_control.R:144–207`.
   - Endpunktprüfung der Formel: Bei Aktiva [number withheld], Verbindlichkeiten [number withheld] und Vorauszahlungen [number withheld] beziehungsweise [number withheld] ergeben sich RL1 = [number withheld] beziehungsweise [number withheld]; Nenner ≤ [number withheld] bleibt fehlend.
   - T077 ist separat gekennzeichnet (`public_release/README.md:27–36`). Schätzverfahren und Ergebnisinterpretation: **nicht meine Rolle**.

[number withheld]. **Belegt erfüllt hinsichtlich Datenintegrität und Ausschlüssen.** Alle [number withheld] öffentlichen Kopien entsprechen ihren inventarisierten öffentlichen Prüfsummen. Die [number withheld] manifestierten gesperrten Dateien fehlen tatsächlich. Vollständigkeit und inhaltliche Qualität der Governance-Dokumentation: **nicht meine Rolle**.

[number withheld]. **Belegt erfüllt im geprüften Datenpfad und dokumentierten Scanumfang.** Die Sicherheitsbefundtabellen enthalten keine offenen Treffer. Ein zusätzlicher unabhängiger Rohbyte-Scan über die [number withheld] Dateien einschließlich Manifest fand keine E-Mail-Adressen, unredigierten Benutzerpfade, geprüften Tokenmuster oder Dateien ≥ [number withheld] MB. Wind-Firmen und gesperrte Felder sind aus dem öffentlichen Panel vollständig entfernt; die beiden identifizierten Wind-haltigen Beobachtungsdiagramme fehlen. Eine universelle Aussage über beliebig kodierte Inhalte ist damit nicht bewiesen.

[number withheld]. **Nicht meine Rolle.** Das vorhandene Anonymitätsinventar meldet [number withheld] Vorkommen in [number withheld] Dateien; dessen vollständige inhaltliche Prüfung obliegt Consistency.

[number withheld]. **Nicht erfüllt hinsichtlich der unveränderten geschützten Eingabebaseline**, siehe Befund [number withheld]. Für den aktuellen Fortsetzungslauf dokumentieren `T084_R1_SCOPE.json` und `T084_SCOPE_CHECK.json` keine zusätzlichen Änderungen außerhalb des Schreibbereichs und unveränderte Git-Verwaltungsdateien. Dies beseitigt die historische Abweichung nicht.

[number withheld]. **R1 – belegt erfüllt.** Alle [number withheld] im Bereinigungsprotokoll aufgeführten Duplikatdateien stimmen nach Größe und SHA-[number withheld] mit dem erhaltenen früheren Manifest überein. Sechs weitere Verzeichnisbäume sind als leer dokumentiert. Beleg: `public_release/validation/T084_R1_cleanup.csv`; Prüfungen vor Löschung in `T084_R1_verify.py:54–86`.

[number withheld]. **R2 – belegt erfüllt.** Zwei bestandene Kontrollen mit [number withheld] Sekunden Abstand stehen in `public_release/validation/T084_R1_path_check.csv:2–3`. Meine aktuelle vollständige Manifestprüfung bestätigt weiterhin null fehlende Dateien, Prüfsummen-/Größenfehler, unmanifestierte Dateien oder Pfade mit Endung „ [number withheld]“.

[number withheld]. **R3 – belegt erfüllt hinsichtlich Datenintegrität.** Alle [number withheld] zuvor manifestierten Code-, Daten- und Ergebnisdateien sind bytegleich. Der unabhängige Vergleich ergibt genau die [number withheld] im Änderungsverzeichnis aufgeführten Änderungen; keine fehlt, jede besitzt eine Begründung. Beleg: `public_release/validation/T084_R1_changes.csv` und `validation/history/T084_R1/MANIFEST_before.csv`.

## Nicht geprüft

- Kein Build oder Analyseskript ausgeführt: Diese schreiben Dateien. Die dokumentierten Dry-Runs stoppen erwartungsgemäß an fehlenden lizenzierten Eingaben; sie belegen keine vollständige wissenschaftliche Reproduktion.
- Keine erneute Gesamtprüfung früher abgenommener Entwickleraufbereitung, Regressionen, Kovarianzen oder Identifikationsannahmen. T084 exportiert bestehende Daten; die Exportfilter und neu mitgelieferte HK-Datenkette wurden unabhängig geprüft.
- Keine Netzabfragen, Prüfung des tatsächlichen anonymen Spiegels, vollständige OCR oder unabhängige rechtliche Lizenzprüfung. Vertrauliche fremde Arbeiten wurden nicht gelesen.
- Worker und Reviewer verwenden Codex. Dies ist Prozessunabhängigkeit, keine vollständige Modellunabhängigkeit; korrelierte Fehler bleiben möglich.
- Keine Datei geändert.