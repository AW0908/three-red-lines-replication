## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


Reviewer-Rolle: Language. Geprüft ist der sichtbare englische Text der generierten Seite `public_release/docs/index.html`, dazu `release_tools/README.md`. Die Zeilenangaben beziehen sich auf `docs/index.html`; die Seite ist aus `site_template.html` erzeugt. Eine Korrektur gehört deshalb in die Vorlage `state/website/website_template.html` (Co-PI, außerhalb des Worker-Schreibbereichs) und danach in einen Neubau. Die Befunde sind reine Kleinigkeiten (Satzbau, Begriffe, Abkürzungen). Der Co-PI hat sie laut Karte als nicht lauffähig-relevant eingestuft: ein weiterer Lauf ist nur nötig, wenn der PI sie umsetzen will, sonst genügt Override.

## Befunde

[number withheld]. **Zeile [number withheld] (Prozessabschnitt): überladener Satz mit unklarer Gliederung.** „AI agents executed each card, AI reviewers in fresh sessions, partly from a different model family, checked data, …, and I approved, …" liest sich als Aufzählung mit Kommaspleiß, und das Subjekt des zweiten Teils ist schwer zu erkennen. Vorschlag: „AI agents executed each card. AI reviewers, working in fresh sessions and partly from a different model family, checked data, estimation, consistency and language. I approved, returned or overrode each result and stated the reason."

[number withheld]. **Zeilen [number withheld], [number withheld], [number withheld], [number withheld] / Diagramm-Achse f2: uneinheitliche Einheitenbezeichnung.** Die Seite verwendet „[number withheld] firm-half-years" ([number withheld]), „[number withheld] firm-half-years" ([number withheld]), „compliant share of developer half-years" ([number withheld]) und die Achse „Developer half-years" (JS, Zeile [number withheld]). Dieselbe Einheit steht einmal mit Bindestrichen und einmal ohne, einmal mit „firm", einmal mit „developer". Vorschlag: durchgehend „firm-half-years" (oder „developer half-years") und die Achse entsprechend beschriften. Die Hero-Caption und Finding [number withheld] sollten dasselbe Wort nutzen.

[number withheld]. **Zeile [number withheld], [number withheld] (JS), [number withheld]: Abkürzung „H1/H2" nicht eingeführt.** „[number withheld]H2–[number withheld]H2" erscheint in den Fakten ([number withheld]), „[number withheld]H1–[number withheld]H2" und „[number withheld]H2–[number withheld]H2" in den Diagrammtiteln, ohne dass die Seite erklärt, dass H1/H2 die erste/zweite Jahreshälfte bezeichnen. Die Hero-Caption schreibt den Zeitraum noch in Worten, ab Zeile [number withheld] wechselt die Schreibweise. Vorschlag: bei der ersten Nennung einmal definieren, z. B. „half-year balance sheets (H1 and H2 are the first and second half of a year), [number withheld]H2–[number withheld]H2".

[number withheld]. **Zeilen [number withheld]/[number withheld] vs. [number withheld]: sprachliche Doppeldeutigkeit der Vergleichsgruppe.** Der Text spricht von „unregulated firms in the same market" ([number withheld], [number withheld]), die Legende nennt nur „Unregulated A-share firms" ([number withheld]). Das ist sprachlich nicht falsch, aber ohne Erklärung beim Diagramm schwer zu lesen. Vorschlag: der Legende oder einer Bildunterschrift den Zusatz geben, was das Diagramm zeigt (siehe Hinweis A).

[number withheld]. **Zeile [number withheld] und [number withheld]: Zitierweise unvollständig bzw. uneinheitlich.** „Ding et al. [number withheld], IMF Working Paper [number withheld]/[number withheld]" steht in Klammern und zählt die Quelle auf. „Chu et al. [number withheld]; Huang [number withheld]" und „Kleven ([number withheld])" haben keine Angabe, wo die Literatur steht. Hier ist keine Ersetzung nötig, aber ein Hinweis: Die Seite hat keine Literaturliste. Vorschlag: entweder einen Satz „Full references are in the proposal" oder einen kurzen Verweis ergänzen. Das ist eine Stilfrage, kein Fehler.

[number withheld]. **Zeilen [number withheld], [number withheld]: Satzfragmente.** „Python standard library only." und „Raw-data audits, simulations and checks that use …" sind keine vollständigen Sätze. Für eine Kachelbeschreibung vertretbar; gebe ich nur der Einheitlichkeit halber an. Die Ordnerbeschreibungen in Zeilen [number withheld]–[number withheld] sind ebenfalls Fragmente, dort aber durchgehend gleich. Keine Korrektur erforderlich.

[number withheld]. **`release_tools/README.md`: keine Befunde.** Amerikanische Schreibweise durchgängig, Befehle und Dateinamen konsistent.

## Abnahmekriterien

Nur soweit sie die Sprache betreffen; alle übrigen sind **nicht meine Rolle**.

- **Kriterium [number withheld]** (Layout und Wortlaut der Vorlage): Der Wortlaut der Seite entspricht der überarbeiteten Vorlage; die in der Karte genannten Sprachkorrekturen sind auf der Seite wiederzufinden. Beispiele: „[number withheld]%" ohne Leerzeichen (Grep nach „\d %": kein Treffer), „August [number withheld], [number withheld]", „percentage points" statt „pp", „People's Bank of China" ausgeschrieben, „[number withheld]% confidence interval", Komma nach „In August [number withheld]". Das Wort „independent" kommt nicht mehr vor, und „AI reviewers in fresh sessions, partly from a different model family" steht in Zeile [number withheld]. Der Vergleich mit der Vorlage im Detail (Layout, Markup) ist nicht meine Rolle; ich habe nur gegrept, dass der Satz in `site_template.html` vorkommt.
- **Kriterien [number withheld]–[number withheld]:** nicht meine Rolle (Daten, Zahlen, Links, Scope).
- **Sprachlich insgesamt:** Amerikanisches Englisch durchgängig (z. B. „licenses", „color" nur in CSS). „Three Red Lines", „RL1", „net of advance receipts", „net gearing" einheitlich. Präsens für Befunde. Keine sinnentstellenden Fehler.

## Hinweise außerhalb der Sprachrolle (nur zur Weitergabe)

- **A.** Das Diagramm in Finding [number withheld] zeigt laut Daten alle Entwickler gegen A-Share-Kontrollen (n = [number withheld]/[number withheld] gegen [number withheld]/[number withheld]), die Kennzahl [number withheld] beruht auf marktgleichen Kontrollen (A-Share und Hongkong getrennt). Die Seite nennt das in der Legende und im Caveat, aber nicht ausdrücklich in einem Satz. Das ist eine inhaltliche Frage für Data/Consistency und den PI.
- **B.** Die x-Achsen der Diagramme sind in Dezimalwerten beschriftet ([number withheld] … [number withheld], JS Zeile [number withheld]), der Text spricht durchgängig von „[number withheld]%". Eine kurze Erklärung („[number withheld] = [number withheld]%") fehlt.
- **C.** `proposal/sections/06_preliminary_analysis.tex` ist eingefroren, aber nicht von T093 geändert: Die Schreibbereichsprüfung zeigt keine Änderungen außerhalb des Bereichs, und der Diff in `review/T0[number withheld]_proposal.diff` gehört zu früheren Karten (u. a. T081). Eine Sprachprüfung dieser Proposaltexte war hier nicht Gegenstand. Beim Überfliegen fiel in `sections/07_conclusion.tex` nur ein Leerzeichen am Zeilenende nach „not proven debt-like. " auf. Der Test-Build `review/T093_latex.txt` meldet fehlerfreie Übersetzung.
- **D.** `AI_USAGE_LOG.md` ist eingefroren, enthält aber keinen T093-Eintrag (Grep nach „T093": kein Treffer). Der Worker schlägt im Bericht einen Eintrag vor; er ist noch nicht übernommen. Das ist Sache des Co-PI.

## Nicht geprüft

- Das visuelle Rendering im Browser und die Textumbrüche in den Diagrammen. Ich habe nur Quelltext gelesen, nichts ausgeführt.
- Die Zahlen in `T093_NUMBERS.csv` und die Validierungsdateien (Data-/Consistency-Rolle).
- Die Sprache der übrigen frozen CSV-/JSON-Dateien. Sie enthalten kaum Fließtext, daher habe ich sie nicht gelesen.
- Modellabhängigkeit: Dieser Review lief als frische Claude-Sitzung. Die Vorlage wurde vom Co-PI (Claude) überarbeitet, daher sind sprachliche Vorlieben der Modellfamilie nicht unabhängig. Ein Lektorat durch eine menschliche Person bliebe als Option.
