## Rolle: data (declared=codex, effective=codex, high, Modell=Provider-Standard) – VERDICT: REWORK


## Befunde

[number withheld]. **Der Sprachscan klassifiziert fünf Codezeilen als dokumentierte Datenfelder, obwohl die Treffer Codebezeichner sind.** In [T0[number withheld]_language_scan.py](/Users/<local>/Desktop/UNI/[number withheld].%[number withheld]Semester%[number withheld]PKU/Policy%[number withheld]Analysis/public_release/release/release_tools/t0[number withheld]_language_scan.py:[number withheld]) erhält zunächst die gesamte in der Datennotiz genannte Datei die Klasse `documented_data_field`. Deshalb erscheinen die Treffer zum R-Bezeichner `und` in `code/16_pilot_magnitude.R`, Zeilen [number withheld]–[number withheld], in [T0[number withheld]_language_hits.csv](/Users/<local>/Desktop/UNI/[number withheld].%[number withheld]Semester%[number withheld]PKU/Policy%[number withheld]Analysis/public_release/release/validation/T0[number withheld]_language_hits.csv) unter dieser Klasse. Die Kartenpräzisierung verlangt für Codebezeichner `code_identifier`. Die Datennotiz beschreibt an dieser Stelle eingebettete Verifikationsfelder, nicht den Bezeichner. Die Klassifikation sollte auf Treffer- oder Zeilenebene korrigiert und der Prüfbeleg neu erzeugt werden. Der Befund belegt keine Veränderung der Daten oder des Analyseverhaltens.

[number withheld]. **Die Prozessunabhängigkeit beseitigt die Modellabhängigkeit nicht.** Die Karte und [providers.conf](/Users/<local>/Desktop/UNI/[number withheld].%[number withheld]Semester%[number withheld]PKU/Policy%[number withheld]Analysis/agents/providers.conf:[number withheld]) sehen Codex sowohl für Worker als auch Data Review vor. Korrelierte Fehler derselben Modellfamilie bleiben möglich; das konkret beim Worker verwendete Modell konnte ich nicht feststellen.

## Abnahmekriterien

[number withheld]. **Nicht erfüllt**, soweit datenbezogen: Der vorhandene Scan weist laut Klassifikation keine offenen Treffer aus, klassifiziert aber die fünf oben genannten Codezeilen entgegen der Präzisierung der Karte. Die in den öffentlichen Handerhebungs-CSV-Dateien unabhängig gefundenen deutschen oder chinesischen Werte waren den jeweiligen Spalten in der [Datennotiz](/Users/<local>/Desktop/UNI/[number withheld].%[number withheld]Semester%[number withheld]PKU/Policy%[number withheld]Analysis/public_release/data/raw/manual/handcollect/README.md:[number withheld]) zugeordnet. Vollständige Sprachprüfung: nicht meine Rolle.

[number withheld]. **Belegt erfüllt**, soweit datenbezogen: Die beiden öffentlichen R-Dateien sind bytegleich mit ihren internen Quellen. Ein unabhängiger AST-Vergleich der beiden Python-Paare nach Entfernen von Docstrings ergab jeweils Gleichheit. Die selbst berechneten SHA-[number withheld]-Werte stimmen mit [T0[number withheld]_code_equivalence.csv](/Users/<local>/Desktop/UNI/[number withheld].%[number withheld]Semester%[number withheld]PKU/Policy%[number withheld]Analysis/public_release/release/validation/T0[number withheld]_code_equivalence.csv) überein; die Ablage beider Hashes dort ist durch die Kartenpräzisierung zugelassen. Die Datennotiz erklärt den Erhalt der Originaltexte.

[number withheld]. **Nicht meine Rolle:** Leitfaden und Kartenindex.

[number withheld]. **Nicht meine Rolle**, soweit historischer Prozessbestand und vollständige Schreibbereichsprüfung betroffen sind. Laut bereitgestelltem Skriptbefund blieben die sieben Karteneingaben seit Ausführungsbeginn unverändert und wurden seitdem keine Projektdateien außerhalb des Schreibbereichs geändert.

[number withheld]. **Nicht meine Rolle:** Sicherheits- und englische Sprachprüfung.

## Nicht geprüft

- Panelaufbau, Merge-Fallzahlen, Imputationen und Kennzahlen wurden nicht erneut fachlich validiert: T097 ändert nach dem geprüften Codevergleich das ausführbare Verhalten der vier Daten- und Analyseskripte nicht.
- Die Analyseskripte und das T097-Prüfskript wurden wegen ihrer Schreibnebenwirkungen nicht ausgeführt. Es erfolgte kein neuer Lauf zur Reproduktion von Ausgabedateien.
- Ein vollständiger rückwirkender Schreibbereichsnachweis für frühere T097-Läufe sowie die übrigen rollenspezifischen Kriterien wurden in diesem Data Review nicht unabhängig geprüft.