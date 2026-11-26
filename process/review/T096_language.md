## Rolle: language (declared=claude, effective=claude, high, Modell=sonnet) – VERDICT: REWORK


## Befunde

Language reviewer. Geprüft wurde der englische Text der drei Seiten: `docs/ai-usage.html`, `docs/architecture.html` und die Abschnitte `#process` und `#agents` in `docs/index.html`. Das Diagramm in `#agents` und in `architecture.html` hat denselben Wortlaut (stichprobenartig bestätigt). Es gibt keinen sinnentstellenden Fehler. Alle Funde sind Kleinigkeiten oder Begriffsfragen, daher REWORK. Zeilenangaben beziehen sich auf die jeweilige Datei.

[number withheld]. **Abkürzungen auf der Startseite nicht eingeführt** (`docs/index.html:[number withheld]–[number withheld]`, `docs/index.html:[number withheld]–[number withheld]`). Im Abschnitt `#agents` stehen „PI“, „Co-PI“, „PLAN“ und „SHA-[number withheld]“ in Zeilenetiketten, Kästen und Erklärtexten, zum Beispiel „Co-PI · Claude Opus“, „The Co-PI writes the PLAN card …“ und „freezes it with SHA-[number withheld] checksums“. Keine dieser Abkürzungen ist auf der Startseite ausgeschrieben, denn `#process` verwendet „I“.
   - Die Ausschreibung steht nur im Lead von `architecture.html:[number withheld]` und in `ai-usage.html:[number withheld]–[number withheld]`.
   - Vorschlag: den Satz „Select a box for details.“ (`index.html:[number withheld]`) ersetzen durch „The principal investigator (PI), the co-principal investigator (Co-PI), the worker and four reviewers each have a role. Select a box for details.“
   - „PLAN“ einmal erklären („PLAN = card drafted, not yet approved“). „SHA-[number withheld]“ als „SHA-[number withheld] checksums (a cryptographic fingerprint of the files)“ ausschreiben.

[number withheld]. **Statusbegriffe auf `ai-usage.html` ohne Erklärung** (`ai-usage.html:[number withheld]`). Die Seite nennt „return sends the card back to PLAN“ und führt PASS, REWORK und ESCALATE ohne Erklärung ein. Ein Leser, der nur diese Seite öffnet, kann die Werte nicht einordnen.
   - Vorschlag: einen Satz ergänzen, etwa „PASS: reviewers found no defect; REWORK: fixable defects, the card returns to the worker; ESCALATE: the issue goes directly to the PI.“

[number withheld]. **Unklare Formulierung zum Wert [number withheld]** (`ai-usage.html:[number withheld]`). „A value of [number withheld] means that no token line was recorded for these runs, not that none were used.“ lässt offen, welcher Wert gemeint ist.
   - Vorschlag: „A provider total of [number withheld] known tokens means that no token line was recorded for its runs, not that no tokens were used.“

[number withheld]. **Definition mit mehrdeutigem Bezug** (`ai-usage.html:[number withheld]`). „A run is a completion entry in the run log of the agent scripts that records a tier or model and a priority.“ Das Relativpronomen „that“ kann sich auf „log“ oder auf „entry“ beziehen.
   - Vorschlag: „A run is a completion entry in the run log of the agent scripts; it records a tier or model and a priority.“
   - Im selben Absatz „Missing token values are not zero; no missing values are imputed or extrapolated.“ ersetzen durch „Missing token values are not treated as zero and are neither imputed nor extrapolated.“ (Doppelung von „missing“).

[number withheld]. **Begriff „role split“ nicht erklärt** (`ai-usage.html`, `roles`-Konstante in Zeile [number withheld]). Das Etikett „Reviewer (general, before the role split)“ verweist auf ein Ereignis, das auf der Seite nirgends beschrieben ist.
   - Vorschlag: „Reviewer (general; logged before reviewer roles were distinguished)“, oder eine Fußnote.

[number withheld]. **Uneinheitliche Großschreibung der Rollenbegriffe.**
   - Zeilenetikett „Worker · Codex“ (`index.html:[number withheld]`) und Rollenbalken „Worker“ (`ai-usage.html:[number withheld]`) stehen neben dem Fließtext „worker“. Das ist als Etikett vertretbar, sollte aber einheitlich geregelt sein.
   - In `ai-usage.html:[number withheld]` lautet das Etikett „Reviewer · data“, in den Diagrammkästen dagegen „Data“, „Estimation“, „Consistency“, „Language“ mit großem Anfangsbuchstaben. Vorschlag: eine Form wählen, zum Beispiel „Reviewer · Data“.
   - Die Kicker stehen in `ai-usage.html:[number withheld]` und `architecture.html:[number withheld]` als „RESEARCH PROCESS“ in Großbuchstaben im Quelltext, auf der Startseite als „Research process“ (`index.html:[number withheld]`) und „How the agents work“ (`index.html:[number withheld]`). Vorschlag: im Quelltext Satzschreibung verwenden und die Großbuchstaben per CSS erzeugen.

[number withheld]. **Uneinheitliche Ansprache.** `index.html:[number withheld]` schreibt in der ersten Person („I approved, returned or overrode each result with a stated reason“). Die neuen Seiten sprechen durchgehend vom „PI“. Der Satz ist außerdem ungenau, denn nach `AGENTS.md` wird nur beim Override eine Begründung verlangt. Das ist ein inhaltlicher Hinweis für den PI. Die Person-Formulierung ist PI-eigener Text der Startseite.

[number withheld]. **Kleinere Stilpunkte.**
   - `index.html:[number withheld]` („Select a box for details.“) und `index.html:[number withheld]` („Select, hover over or focus a box for an explanation.“) sagen dasselbe zweimal direkt hintereinander. Eine der beiden Zeilen streichen.
   - „After acceptance the PI controls publication; no agent pushes.“ (Erklärtext zu Schritt [number withheld]). Vorschlag: „… no agent runs a push.“
   - Die Datumsformatierung ist britisch (`en-GB`: „[number withheld] November [number withheld]“), die Rechtschreibung amerikanisch („authorizes“, „Sanitized“). Das ist kein Fehler, sollte aber bewusst so bleiben.
   - Das Kastenetikett „Daten/“ ist der deutsche Verzeichnisname. Der Erklärtext („Daten/ (raw data)“) deckt das ab. Als Hinweis: „Daten/ (raw data)“ schon im Kastentitel.
   - Der Satz „Sanitized event files have had local paths, email addresses, credentials and similar identifying details removed.“ erklärt „sanitized“ hinreichend. „Similar identifying details“ ist vage; erwägen: „… and firm codes removed“, falls das zutrifft (nicht geprüft, inhaltlich).

## Abnahmekriterien

Bewertet wird nur, soweit die Sprachrolle betroffen ist.

[number withheld]. Zahlen gegen Nachzählung: nicht meine Rolle. Die sichtbaren Kennzahlen sind innerhalb der Seite konsistent; [number withheld]/[number withheld] = [number withheld] % ist rechnerisch richtig.
[number withheld]. Token nur mit `runs_with_tokens / runs_total`: Der Wortlaut ist erfüllt („Known tokens are a partial sum“, „Missing token values are not …“). Die Formulierung zum Wert [number withheld] ist unklar (Befund [number withheld]).
[number withheld]. Liste „Not recorded here“ und Datum der Rollenverteilung: im Text belegt erfüllt („Roles as of [number withheld] November [number withheld] …“, Aufzählung vollständig). Der Satz „They are not model-independent: some reviewers use the same model family as the worker.“ ist auf allen drei Seiten wortgleich.
[number withheld]. Lokale Dateien, Pause-Knopf, [number withheld] px: nicht meine Rolle.
[number withheld]. Sicherheitsscan: nicht meine Rolle.
[number withheld]. Widersprüche zu `AI_USAGE_LOG.md`: nicht meine Rolle.
[number withheld]. Schreibbereich: nicht meine Rolle. „English texts pass the language review“: nicht erfüllt, bis die Befunde [number withheld]–[number withheld] behoben sind. Alle Befunde sind Kleinigkeiten, es gibt keine Rechtschreib- oder Grammatikfehler im engeren Sinn.

Hinweis zur Unabhängigkeit: Der Reviewer ist eine frische Sitzung, aber aus der Claude-Modellfamilie. Das ist Prozessunabhängigkeit, keine Modellunabhängigkeit.

## Nicht geprüft

- Der JavaScript-Quelltext der Seiten wurde nur auf Zeichenketten geprüft, die dem Leser angezeigt werden, per Regex-Extraktion. Die eingebetteten JSON-Daten (`ai-usage.html:[number withheld]`, `docs/data/ai_usage_summary.json`) und die CSV-Dateien wurden nicht auf Sprache geprüft.
- Text in mobilen Layouts (Etiketten wie „ESCALATE“) und gerenderte Textüberläufe konnten ohne Browser nicht geprüft werden.
- `AI_USAGE_LOG.md`, `proposal/appendix/ai_use.tex`, `agents/*` und `process/*` wurden nicht gelesen, weil sie nicht zum neuen Seitentext gehören. `AI_USAGE_LOG.md` enthält keinen T096-Eintrag, das ist zu Regel [number withheld] in `AGENTS.md` ein Hinweis für den PI. Die Kartenvorgabe, die Unstimmigkeiten in `ai_use.tex` an T086 zu übergeben, wurde nicht nachvollzogen.
- Die Python-Skripte (`build_ai_usage_summary.py`, `t096_check.py`) wurden nicht gelesen. Ihre Kommentare und Meldungen sind nicht öffentlich sichtbarer Seitentext.
- Der Bericht zu LaTeX (`review/T096_latex.txt`) meldet fehlerfreie Übersetzung. Das betrifft keine Seitentexte dieser Karte.
