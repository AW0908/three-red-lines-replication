## Rolle: consistency (declared=codex, effective=codex, medium, Modell=Provider-Standard) – VERDICT: ESCALATE


## Befunde

[number withheld]. **Die ursprüngliche Eingabebaseline ist verändert; die formale Freigabe bleibt PI-Sache.** Der unabhängige SHA-[number withheld]-Vergleich mit `public_release/release/validation/T094_BEFORE.json` bestätigt Abweichungen bei `state/website/website_template.html` und `state/website/website_preview.html`. `T094_SCOPE_CHECK.json:3–8` dokumentiert diese ebenfalls, meldet aber gegenüber der separaten R1-Ausgangsaufnahme `input_hashes_unchanged: true` und `result: PASS` (Zeilen [number withheld]–[number withheld]). Dieser eingeschränkte Laufbefund ersetzt keine formale Freigabe: `agents/TEAM.md:43` verlangt bei Eingabeänderungen ESCALATE. Die Co-PI-Rückmeldung in `tasks/T094.md:75–81` erklärt die Korrektur, beseitigt die Baselineabweichung jedoch nicht. Nächster Schritt: PI-Entscheidung über die dokumentierte Eingabedrift bei erhaltener ursprünglicher Baseline.

[number withheld]. **Keine zusätzliche inhaltliche Konsistenzabweichung im geprüften T094-Umfang gefunden.** Insbesondere stimmen die Beschriftung „firm-half-years“, die neue Finding-[number withheld]-Caption und die dargestellten Zahlen mit den geprüften Quellen überein. Alle [number withheld] eingefrorenen Dateien hatten vor und nach der Prüfung unveränderte SHA-[number withheld]-Werte.

## Abnahmekriterien

[number withheld]. **Belegt erfüllt – technische Erzeugung und Text-Diff.** Die Release-Vorlage ist bytegleich zur aktuellen Co-PI-Eingabe. Die ausschließlich im Speicher ausgeführte Renderfunktion rekonstruiert `public_release/docs/index.html` exakt. Ein unabhängig extrahierter Text-Diff entspricht `T0[number withheld]_TEXT.diff`; die Änderungen entsprechen den beschriebenen Ergänzungen und Sprachkorrekturen.

[number withheld]. **Belegt erfüllt – empirische Zahlen und Darstellung im Kartenumfang.** Die zentralen Schätzwerte stimmen mit den CSV-Zeilen überein: [number withheld] mit Intervall [number withheld]–[number withheld]; [number withheld] % gegenüber [number withheld] %; Differenz [number withheld] Prozentpunkte mit Intervall [number withheld]–[number withheld]; [number withheld] firm-half-years und [number withheld] Entwickler. Die Proposal-Belege für [number withheld]/[number withheld] Crossings/Firmen, [number withheld]/[number withheld] Transaktionen und [number withheld] % wurden gegen die aktuelle Originaldatei einschließlich ihres Hashes geprüft. Unabhängig rekonstruierte Diagrammreihen entsprechen den eingebetteten Daten; sämtliche [number withheld] Ergebnistabellen-Einträge entsprechen `docs/RESULTS_MAP.csv`. Der erneut ausgeführte lesende DOM-Test bestätigt die exakten Endtexte aller sieben Zählwerke.

[number withheld]. **Belegt erfüllt – Unabhängigkeit von Animation.** `docs/index.html:[number withheld]–[number withheld]` erzeugt Diagramme und Ergebnistabelle vor der Animationslogik. Der wiederholte DOM-Test besteht mit Bewegung, Reduced Motion und ohne IntersectionObserver. Bei Reduced Motion werden weder Scroll-Listener noch Animationsframes registriert. Prosa und finale Zählertexte stehen bereits im HTML. Diagramme und Archivtabelle benötigen weiterhin JavaScript zur Erzeugung.

[number withheld]. **Teilweise belegt erfüllt; formaler Abschluss wegen Befund [number withheld] nicht erfüllt.** Alle [number withheld] eingeschlossenen MANIFEST-Dateien und alle [number withheld] wissenschaftlichen Dateien stimmen mit ihren dokumentierten Hashes überein. Die Pfadprüfungen [number withheld] und [number withheld] dokumentieren null Abweichungen im Abstand von [number withheld] Sekunden. Die Übereinstimmung dieser Dokumentation ist belegt; vollständige Sicherheits- und Datenintegritätsprüfungen sind nicht meine Spezialrolle. Die Eingabedrift verhindert eine uneingeschränkte Abnahme.

## Nicht geprüft

- Keine erneute Schätzung, Rohdatenprüfung oder Bewertung der Identifikation; außerhalb der Consistency-Rolle.
- Keine vollständige erneute Prüfung unveränderter Proposal-Abschnitte oder externer Literaturangaben.
- Kein visueller Browsertest, keine HTTP-Prüfung und kein Netzwerkzugriff. Der DOM-Test ersetzt keine Prüfung des tatsächlichen Browserlayouts.
- Build- und Validierungsskripte mit Schreibnebenwirkungen wurden nicht ausgeführt; die Rekonstruktion erfolgte im Speicher.
- Worker und Reviewer verwenden die Modellfamilie Codex. Dies ist Prozessunabhängigkeit; korrelierte Modellfehler bleiben möglich.