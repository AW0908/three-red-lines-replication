## Rolle: language (declared=claude, effective=claude, medium, Modell=sonnet) – VERDICT: PASS


Rolle: Language. Geprüft ist der sichtbare englische Text von `public_release/docs/index.html` und der Text-Diff `T0[number withheld]_TEXT.diff`. Es sind nur Kleinigkeiten offen, keine sinnentstellenden Fehler.

## Befunde

Nur Hinweise, kein Grund für REWORK:

[number withheld]. **Zeile [number withheld] (Bildunterschrift Finding [number withheld]):** „The estimate on the left" hängt vom Layout ab. Auf schmalen Bildschirmen stehen Text und Diagramm untereinander, und der Schätzwert steht ohne Diagramm im Textblock. Vorschlag: „The estimate above compares each market with its own unregulated firms." Alternativ „The [number withheld] estimate …" ohne Ortsangabe, wobei der Wortlaut dann dem PI gehört.
[number withheld]. **Zeile [number withheld]:** „[number withheld] half-year balance sheets, [number withheld]H2–[number withheld]H2 (H1: January–June, H2: July–December)" ist verständlich, die Definition steht aber nur in der Klammer einer Faktenkachel. Die Diagrammtitel mit „[number withheld]H1–[number withheld]H2" kommen erst später. Das genügt der Karte, es ist nur eine Stilfrage.
[number withheld]. **Zeile [number withheld]:** „[number withheld] of [number withheld]" wurde in `<span data-count>[number withheld]</span> of [number withheld]` geteilt. Der sichtbare Text bleibt „[number withheld] of [number withheld]". Der Diff zeigt nur eine Zeilenumbruch-Änderung im Textextrakt, keine Textänderung.

## Abnahmekriterien

Nur soweit sie die Sprache betreffen:

- **Kriterium [number withheld] (Text-Diff nur wie beschrieben): belegt erfüllt.** `T0[number withheld]_TEXT.diff` enthält genau diese Änderungen:
  - die H1/H2-Definition (Zeile [number withheld]),
  - die Bildunterschrift zu Finding [number withheld] (Zeile [number withheld]),
  - „firm-half-years" statt „developer half-years" (Zeile [number withheld]),
  - den in getrennte Sätze zerlegten Prozessabschnitt,
  - den Fußhinweis „Full references are listed in the research proposal." (Zeile [number withheld]).
  
  Zusätzlich steht der Zählwert-Umbruch bei „[number withheld] of [number withheld]" im Diff.
- **Frühere Sprachbefunde aus `review/T093_language.md`:**
  - Der Prozessabschnitt ist in getrennte Sätze zerlegt (Befund [number withheld]).
  - „firm-half-years" ist einheitlich in Hero-Caption ([number withheld]), `aria-label` ([number withheld]), Finding [number withheld] ([number withheld]) und den Achsenbeschriftungen im JS ([number withheld], [number withheld]). In `index.html` steht kein „developer half-years" mehr (Befund [number withheld]).
  - H1/H2 sind definiert (Befund [number withheld]).
  - Die Bildunterschrift zur Vergleichsgruppe ist ergänzt (Befund [number withheld]).
  - Der Literaturhinweis steht im Fuß (Befund [number withheld]).
  - Die H1/H2-Definition und die Bildunterschrift sind lesbar und grammatikalisch korrekt. Amerikanisches Englisch und die Terminologie („Three Red Lines", „RL1") sind einheitlich.
- **Kriterien [number withheld]–[number withheld] (Zahlen, Reduced-Motion, Links, Scans, Pfadprüfungen, Bytegleichheit):** nicht meine Rolle.

## Nicht geprüft

- Das Rendering im Browser und die Textumbrüche. Ich habe nur den Quelltext gelesen und nichts ausgeführt.
- Alle Nicht-Sprach-Kriterien und die Validierungsdateien. Die frozen CSV- und JSON-Dateien enthalten kaum Fließtext.
- Der JS-Text zur Zähl-Logik und die Tabellenzeilen. Ich habe sie nur per Stichwortsuche auf die Einheitenbezeichnung geprüft.
- Die Abweichung der Eingabebaseline bei `state/website/website_template.html` und `website_preview.html`. Sie wird im Karten-Rückmeldungsabschnitt dokumentiert und ist nicht meine Rolle.
- Modellabhängigkeit: Die Vorlage hat der Co-PI (Claude) überarbeitet, dieser Review läuft ebenfalls als Claude-Sitzung. Sprachliche Vorlieben der Modellfamilie sind damit nicht unabhängig geprüft. Ein Lektorat durch eine menschliche Person bleibt als Option.
