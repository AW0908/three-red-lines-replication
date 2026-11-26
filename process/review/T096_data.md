## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der unabhängige Nachzähler prüft fehlende Tokenwerte nicht gegen die Quelldateien.** In [t0[number withheld]_check.py](</Users/<local>/Desktop/UNI/[number withheld]. Semester PKU/Policy Analysis/public_release/release/release_tools/t0[number withheld]_check.py:[number withheld]>) liest er eine Quelldatei nur für einen im Snapshot bereits als bekannt ausgewiesenen Wert. Bei `null` verlangt er lediglich leere Quellenfelder, Zeile [number withheld]. Damit kann ein beim Erzeugen übersehener Tokenwert unbemerkt bleiben; der ausgewiesene Anteil bekannter Werte wäre dann zu niedrig. Die synthetischen Tests in Zeile [number withheld] prüfen Hilfsfunktionen des Nachzählers, aber nicht diese Vollständigkeit zwischen Generator, Quelldatei und Nachzähler. Der Worker sollte einen unabhängigen Vollständigkeitstest samt synthetischem Sollwert für einen vorhandenen, aber im Snapshot fehlenden Tokenwert liefern.

[number withheld]. **Ein Tokenwert ist zum Prüfzeitpunkt nicht mehr unabhängig aus der ursprünglichen Quelle nachprüfbar.** Für CSV-Zeile [number withheld] enthält der Snapshot [number withheld] Tokens aus `review/T096_data.log`. Diese Datei hat inzwischen einen anderen Hash und aktuell keine entsprechende Tokenzeile. Von [number withheld] ausgewiesenen Werten konnte ich [number withheld] anhand von aktuellem Datei-Hash und Tokenzeile bestätigen. Der vorhandene [Tokenquellenabgleich](</Users/<local>/Desktop/UNI/[number withheld]. Semester PKU/Policy Analysis/tasks/T0[number withheld]_validation/token_source_checks.csv>) dokumentiert noch den früheren Stand. Das Überschreiben kann durch den laufenden Review bedingt sein; es belegt für sich keinen falschen Snapshotwert. Der historische Wert bleibt jedoch ohne erhaltene Quelle unbestätigt und muss beim nächsten Quellenabgleich ausdrücklich als überschrieben ausgewiesen werden.

[number withheld]. **Die Unabhängigkeit ist prozessbezogen.** Worker und dieser Data Review verwenden Codex; korrelierte Fehler derselben Modellfamilie bleiben möglich. Dies ist keine behauptete Modellunabhängigkeit.

## Abnahmekriterien

[number withheld]. **Nicht vollständig belegt.** Lesend nachgezählt: [number withheld] Ereigniszeilen bestehen aus [number withheld] Abschlusszeilen und [number withheld] Startvermerken; [number withheld] Vermerke sind als gepaart ausgewiesen. Die [number withheld] Snapshotwerte summieren sich auf [number withheld] Tokens. Für die Vollständigkeit fehlender Werte und einen überschriebenen Quellenbeleg gelten die Befunde [number withheld] und [number withheld]. Die [number withheld]-gegen-[number withheld]-Differenz wird durch die [number withheld] Startvermerke erklärt. Die Dateien mit synthetischen Tests und Nachzählung liegen unter `tasks/T0[number withheld]_validation/`.

[number withheld]. **Teilweise belegt, nicht vollständig prüfbar.** Der Generator zählt `null` nicht als bekannten Wert und verwendet für Claude nur protokollierte Modellangaben: [build_ai_usage_summary.py](</Users/<local>/Desktop/UNI/[number withheld]. Semester PKU/Policy Analysis/public_release/release/release_tools/build_ai_usage_summary.py:[number withheld]>). Bekannte Tokens stehen mit [number withheld] von [number withheld] Läufen im Snapshot. Die Vollständigkeit der als fehlend behandelten Werte ist gemäß Befund [number withheld] nicht unabhängig belegt.

[number withheld]. **Nicht meine Rolle.** Inhalt und Formulierungen der Seiten prüft der zuständige Konsistenz- beziehungsweise Sprachreview.

[number withheld]. **Nicht meine Rolle.** Browserdarstellung, Offline-Verhalten und Bedienbarkeit prüft der zuständige Review.

[number withheld]. **Nicht meine Rolle.** Sicherheitsscan und veröffentlichte Dateien prüft der zuständige Konsistenzreview.

[number withheld]. **Nicht meine Rolle.** Der dokumentierte Abgleich mit AI-Log und Proposal ist Gegenstand des Konsistenzreviews.

[number withheld]. **Nicht vollständig prüfbar.** Der Auftrag meldet einen erfolgreichen automatisierten Schreibbereichs- und SHA-[number withheld]-Abgleich. Ich habe keinen eigenen historischen Vergleich aller Dateien durchgeführt; Sprachprüfung ist nicht meine Rolle.

## Nicht geprüft

Den Ausführungsbefehl und `t096_check.py` habe ich nicht gestartet, da beide Dateien schreiben. Die Ergebnisse wurden durch lesende Prüfung von Code, eingefrorenen Daten und vorhandenen Prüfdateien beurteilt. Forschungsdaten, Panel-Merges und Kennzahlen RL1–RL3 sind kein Gegenstand dieser Website-Karte.