## Ergebnis

Die letzten REWORK-Punkte sind umgesetzt: HK-Robustheit präzisiert, sprachliche Bezüge korrigiert und beide Inferenzhinweise ergänzt. Der Abstract umfasst **[number withheld] Wörter**, bei getrennter Zählung der Bindestrich-Komposita **[number withheld] Wörter**. Der Haupttext endet auf **Seite [number withheld]**; Schätzergebnisse und normierte DR-DiD-Gleichung bleiben unverändert.

## Dateien

- `proposal/main.tex` – ausschließlich Abstracttext.
- `proposal/sections/01_introduction.tex` – Vergleich, threshold crossings und bedingte Attribution.
- `proposal/sections/03_framework.tex` – Grammatik, Validierungslücken und H1-Abgrenzung.
- `proposal/sections/04_empirical_model.tex` – IPW-Einführung, Inferenz, Identifikationstabelle und Methodensätze.
- `proposal/sections/06_preliminary_analysis.tex` – HK-Kontrollgruppe, Δb, T088-Definitionen und Prozentpunkte.
- `proposal/sections/07_conclusion.tex` – Politikidee und Zahlungs-/Vertragsnachweis.
- `tasks/T081_claim_map.md` – aktuelle Reviewpunkte und Abschluss.
- `tasks/T081_report.md` – dieser Bericht.

Neue Prüfunterlagen unter `tasks/T0[number withheld]_validation/round3_2[number withheld]/`; folgende Pfade sind relativ dazu:

- `before/proposal/main.tex`, `before/proposal/sections/01_introduction.tex`, `before/proposal/sections/03_framework.tex`, `before/proposal/sections/04_empirical_model.tex`, `before/proposal/sections/06_preliminary_analysis.tex`, `before/proposal/sections/07_conclusion.tex` – Ausgangskopien.
- `before.sha256`, `after.sha256`, `proposal_before.json`, `inputs_before.json` – Prüfsummen.
- `active_cards.json`, `process_check.md`, `claim_map_before.md` – Status-/Konkurrenzbefunde und Sicherung.
- `edit.py`, `tighten.py`, `layout_fix.py`, `layout_trim.py`, `layout_trim2.py`, `layout_trim3.py`, `layout_trim4.py`, `layout_trim5.py`, `layout_trim6.py`, `layout_trim7.py`, `layout_trim8.py`, `final_polish.py` – Bearbeitungsschritte.
- `assessment.md`, `revision.diff` – Reviewpunkt-Zuordnung und Diff.
- `verify.py`, `verification.log`, `numeric_checks.csv`, `number_inventory.csv`, `validation.json` – Worker-Prüfungen und Zahleninventar.
- `abstract_counts.json`, `word_counts.csv`, `counting_conventions.md` – Wortzählungen und Konventionen.
- `build.log`, `latex.log` – Übersetzungsprotokolle.
- `render.py`, `contact_1.png`, `contact_2.png`, `contact_3.png`, `detail_page_10.png`, `detail_page_14.png`, `detail_page_17.png`, `visual_checks.csv` – Darstellung und Sichtprüfung.
- `Proposal_T081_round3.pdf` – kompilierte Lesefassung, [number withheld] Gesamtseiten einschließlich Referenzen und Anhang.
- `AI_USAGE_LOG_proposal.md` – vorgeschlagener KI-Nutzungseintrag.
- `skill_runtime_note.md` – fehlendes PDF-Skill-Markerskript dokumentiert.
- `file_manifest.csv` – vollständige Einzeldateiliste mit Größen und SHA-[number withheld]; alle [number withheld] enthaltenen Prüfsummen bestätigt.

Historische Prüfunterlagen und Reviews blieben erhalten.

## Ausführung

Mit dem vorhandenen lokalen XeLaTeX-Workflow:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgabe:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Abschlussprüfung und Rendering aus dem Projektordner:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Letzte Ausgaben:

[fenced excerpt withheld in public process copy]
[fenced excerpt withheld in public process copy]

Keine Neuschätzung, kein Netzwerkzugriff, kein Git-/Overleaf-Abgleich und kein `agents/pi.sh`.

## Abnahmekriterien

- **E1 erfüllt als dokumentierte Worker-Prüfung:** Einzelbewertung aller [number withheld] historischen Hunks erhalten in `tasks/T081_validation/rework_20261118/rework_assessment.md`; aktuelle Änderungen in `assessment.md` zugeordnet.
- **E2 und neue Abstractgrenze erfüllt:** [number withheld] Wörter bei verbundenen, [number withheld] bei getrennten Bindestrich-Komposita. Text und Verfahren stehen in `abstract_counts.json`. Öffentliche Informationsgrenze, fehlender Umgehungsnachweis und möglicher Informationsvorsprung der Aufsicht bleiben sichtbar.
- **E3 erfüllt:** T088 nennt A-Aktien, lagged adjusted assets, OLS, Firmen-/Halbjahres-FE, definiertes Above×Post, CR1-Firmencluster, **[number withheld] Beobachtungen/[number withheld] Firmen** sowie ergebnisinformierte Spezifikation und Mess-/Selektionsgrenzen.
- **E4 erfüllt im Revisionsumfang:** Keine T083-/T078-/T079-/T080-Zahlen übernommen; keine Vorwegnahme von T085/T086.
- **Consistency [number withheld] erfüllt:** **[number withheld] [[number withheld]]** gilt ausdrücklich für Kontrollen mit Vorauszahlungen an jedem Stichtag; Entwicklerdaten unverändert.
- **Language [number withheld]–[number withheld] erfüllt als Worker-Prüfung:** IPW ausgeschrieben, threshold crossings eingeführt, Δb definiert, T088-Regressor/Clusterung erklärt sowie Bezüge, Sätze und Tabelle korrigiert. Einzelzuordnung: `assessment.md`.
- **Beide ergänzenden Estimation-Punkte erfüllt:** **[number withheld]** nur für Reporting-IPW, ungewichteten Vergleich auf gleicher Stichprobe und deren Differenz; Frozen-MI weiterhin **[number withheld]**. DR-DiD nennt **[number withheld] stratifizierte Firmenziehungen**, Perzentilintervalle auf gültigen Ziehungen und „unreliable“ unter **[number withheld] Prozent** gültigen Ziehungen. `eq:drdid` ist bytegleich zum Ausgangsstand; PI-Leitzahl **[number withheld]** erhalten.
- **Leitplanken [number withheld]–[number withheld] erfüllt als Textrevision:** Forschungsfrage, Annahmen, negative DR-DiD, gescheiterte Notch-Vorhersage, fehlende MI-Beschleunigung und begrenzte Vertragsabdeckung bleiben erhalten.
- **Leitplanke [number withheld] hinsichtlich Quellenzuordnung erfüllt:** Quellenkommentare erhalten; **[number withheld] gezielte Zahlen-/Quellenchecks** bestanden. Ein vollständiger unabhängiger Zahlen-/Tabellenabgleich ist weiterhin **nicht belegt**.
- **Build/Layout erfüllt:** Haupttext **[number withheld] Seiten**, Framework **[number withheld] ≤ [number withheld]**, Methoden ohne Inline-Tabelle **[number withheld] ≤ [number withheld]** nach dokumentierter Regex-Konvention. Keine übervollen Boxen oder undefinierten Referenzen/Zitate. Physische Seiten [number withheld]–[number withheld] visuell geprüft; Format unverändert.
- **Schreibbereich/Eingaben erfüllt:** Genau sechs freigegebene Manuskriptdateien geändert; **[number withheld] übrige Proposal-Dateien**, **[number withheld] geschützte Eingaben** und die ursprüngliche Skriptbaseline unverändert. Kartenstatus nicht manuell geändert.
- **Unabhängige Abschlussreviews: nicht erfüllt / ausstehend.** Worker-Prüfungen ersetzen weder Reviews noch PI-Abnahme.

Zahlenquellen der bearbeiteten Passagen; Quelldateien nachfolgend unter `replication/outputs/tables/`. Das vollständige Absatz-/Quelleninventar einschließlich unveränderter Zahlen steht in `number_inventory.csv`.

| Zahlen/Angaben | Quelldatei |
|---|---|
| [number withheld] Entwickler, [number withheld] später delistet | `t004_panel_counts.csv` |
| ΔΔb [number withheld] [[number withheld]]; A [number withheld] [[number withheld]]; HK [number withheld] [[number withheld]]; [number withheld] Kontrollen; Kontrolländerung [number withheld] [[number withheld]]; Robustheit [number withheld] [[number withheld]]; [number withheld] Vorbeobachtungen | `t076_hk_control.csv`, `t076_hk_support.csv`, `t076_hk_roster_summary.csv` |
| b [number withheld] → [number withheld]; Δb [number withheld] [[number withheld]]; Perioden [number withheld]H1–[number withheld]H2/[number withheld]H2–[number withheld]H2; [number withheld] Ziehungen | `t023_excess_mass.csv`, `t043_delta_b.csv`, `t061_estimates.csv` |
| Fitgrad [number withheld]; Bin [number withheld]; Bereich [[number withheld]]; Fenster [[number withheld])/[[number withheld]); Placebos [number withheld]/[number withheld] | `t023_excess_mass.csv`, `t063_window.csv` |
| Validierungslücke [number withheld]; fehlgeschlagene Missing-Mass-Vorhersage | `t063_noise_calibration.csv`, `t063_noise.csv`, `t058_above.csv` |
| [number withheld] A-Kontrollen; DR-Zeitpunkte Ende [number withheld]/[number withheld] und Outcome-Fenster; [number withheld] Ziehungen/[number withheld]-Prozent-Gültigkeitsgrenze | `t061_estimates.csv`, `t066_drdid.csv`, `t066_balance.csv`; Inferenz zusätzlich gegen `replication/code/23_drdid.R` geprüft |
| DR-DiD [number withheld] [[number withheld]], [number withheld] [[number withheld]]; Eigentum [number withheld] [[number withheld]], [number withheld]/[number withheld] Firmen; vier Vergleiche, ein bis vier von [number withheld] Placebointervallen; Bunching [number withheld]/[number withheld] und [number withheld] [[number withheld]] | `t066_drdid.csv`, `t066_placebo_audit.csv`, `t066_ownership_bunching.csv` |
| [number withheld] Reporting-IPW-/Vergleichsziehungen | `t066_reporting_same_sample_bunching.csv` |
| Compliance-Differenz [number withheld] pp, Placebo [number withheld] pp, Anker Ende [number withheld]; Frozen-MI [number withheld] Ziehungen | `t029_compliance.csv`, `t029_counterfactual_bunching.csv` |
| T088: rund doppelte Vorzuflüsse; [number withheld] pp [[number withheld]], [number withheld]-Prozent-KI, N=[number withheld]/[number withheld] Firmen, Above bei RL1 >[number withheld] Ende [number withheld] | `t088_primary_table.md`, `t088_descriptives.csv`, Gegencheck `t088_estimates.csv` |
| Parent-/Debt-Freeze [number withheld]/[number withheld] pp; κ*=[number withheld] | `t058_symmetric.csv`, `t055_kappa_break_even.csv` |
| [number withheld] von [number withheld] klassifizierbare Transaktionen | `t047_coding.csv` |

Institutionelle Literaturzahlen, mathematische Konstanten und der bestehende Registry-Plan sind keine neuen empirischen Ergebnisse; ihre bisherigen Quellen-/Planangaben wurden nicht ersetzt.

## Offene Fragen

Kausale Attribution bleibt ungelöst: gegenfaktische Vergleichbarkeit, Entwickler-spezifische Schocks, Reportingselektion und dünne HK-Stützung sind nicht ausgeschlossen. Unbekannte Vertragsbedingungen identifizieren weder wirtschaftliche Entschuldung noch versteckte Schulden; T088 bleibt ergebnisinformiert spezifiziert.

Frische unabhängige Consistency-/Language-/Estimation-Reviews und PI-Abnahme stehen aus. T078/T079/T080 und erforderliche PI-Verifikationen bleiben getrennte Abhängigkeiten; T077/T083-Integration gehört zu T085, Schluss-/Registry-Plan zu T086.

Die Prozessliste war sandboxbedingt gesperrt. Der unveränderte Anhang wurde kompiliert, aber nicht vollständig erneut visuell geprüft; seine bestehende SongtiSC-Schriftwarnung bleibt. Poppler meldete fehlende schreibbare Fontconfig-Caches, renderte jedoch sämtliche geprüften Seiten. Das lokal fehlende PDF-Skill-Markerskript ist in `skill_runtime_note.md` dokumentiert.

Der KI-Nutzungseintrag liegt als Vorschlag vor; `AI_USAGE_LOG.md` blieb unverändert.