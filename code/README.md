# Script index

Historical filenames are preserved for the audit trail. Dependencies are conservative; "no Wind" still needs the inputs/packages stated in the source. Wind is a licensed financial-data terminal. Commands run from this release directory; fetchers retain the legacy input paths documented in their source. The table lists scripts once each.

| Script | Content | Outputs | Proposal use | Needs Wind |
|---|---|---|---|---|
| [00_setup.R](00_setup.R) | Provide shared output helpers, dependency setup and integrity guards. | dependency preflight (no research estimates) | Shared setup / figure formatting | no |
| [01_clean.R](01_clean.R) | Build the firm-half-year panel with the documented definitions and sample flags. | outputs/tables/t004_* and outputs/figures/t004_*; data/processed/panel_firm_halfyear.csv (withheld) | Context and Data; Variable Definitions and Sample | yes |
| [01b_extend.R](01b_extend.R) | Build the separate panel extension through 2024H2. | outputs/tables/t030_* and outputs/figures/t030_*; data/processed/panel_firm_halfyear_ext.csv (withheld) | Supplementary extension; outside current proposal | yes |
| [02_estimate.R](02_estimate.R) | Estimate prespecified dose-response difference-in-differences and event studies. | outputs/tables/t009_* and outputs/figures/t009_* | Online Appendix: supplementary exposure designs | yes |
| [03_figures.R](03_figures.R) | Replay the retained historical figures with the shared font settings. | outputs/tables/t005_* and outputs/figures/t005_* | Online Appendix | yes |
| [04_robustness.R](04_robustness.R) | Run the prespecified S0–S13 robustness checks. | outputs/tables/t011_* and outputs/figures/t011_* | Online Appendix: further robustness | yes |
| [05_heterogeneity.R](05_heterogeneity.R) | Compare exposure responses across the approved ownership categories. | outputs/tables/t015_* and outputs/figures/t015_* | Context and Data; Online Appendix: ownership | yes |
| [06_bunching_tests.R](06_bunching_tests.R) | Describe threshold concentration with density and placebo diagnostics. | outputs/tables/t023_* and outputs/figures/t023_* | Empirical Strategy; Preliminary Analysis: targeting | yes |
| [07_rd.R](07_rd.R) | Estimate supplementary regression-discontinuity comparisons at the first red line. | outputs/tables/t024_* and outputs/figures/t024_* | Online Appendix: supplementary exposure designs | yes |
| [08_decomposition.R](08_decomposition.R) | Decompose balance-sheet changes around threshold crossings. | outputs/tables/t027_* and outputs/figures/t027_* | Preliminary Analysis: composition; Online Appendix | yes |
| [09_selection.R](09_selection.R) | Assess reporting selection using pooled-post corrections and Lee bounds. | outputs/tables/t025_* and outputs/figures/t025_* | Online Appendix | yes |
| [10_controls.R](10_controls.R) | Estimate the approved specifications with predetermined controls. | outputs/tables/t028_* and outputs/figures/t028_* | Online Appendix: supplementary exposure designs | yes |
| [11_mechanism.R](11_mechanism.R) | Compute accounting counterfactuals with frozen minority interests. | outputs/tables/t029_* and outputs/figures/t029_* | Preliminary Analysis: frozen minority interests | yes |
| [12_q1_robustness.R](12_q1_robustness.R) | Check the robustness of descriptive threshold-targeting evidence. | outputs/tables/t031_* and outputs/figures/t031_* | Online Appendix | yes |
| [13_rl1_validation.R](13_rl1_validation.R) | Compare reconstructed ratios with published ratios and accounting alternatives. | outputs/tables/t040_* and outputs/figures/t040_* | Online Appendix | yes |
| [14_core_robustness.R](14_core_robustness.R) | Check threshold concentration and frozen-minority-interest dependence. | outputs/tables/t041_* and outputs/figures/t041_* | Online Appendix | yes |
| [15_referee2.R](15_referee2.R) | Estimate excess-mass changes, check fixed-point integration, simulate measurement error and compute minority-equity trend benchmarks. | outputs/tables/t043_* and outputs/figures/t043_* | Online Appendix | yes |
| [16_pilot_magnitude.R](16_pilot_magnitude.R) | Describe mechanism evidence from a purposive pilot of public filings. | outputs/tables/t044_* and outputs/figures/t044_* | Preliminary Analysis: disclosure audit; Online Appendix | yes |
| [17_cash_backing_all.R](17_cash_backing_all.R) | Describe cash backing of annual minority-interest growth in 2019–2021. | outputs/tables/t046_* and outputs/figures/t046_* | Online Appendix | yes |
| [18_crossers_coding.R](18_crossers_coding.R) | Code contractual terms in public filings around threshold-crossing events. | outputs/tables/t047_* and outputs/figures/t047_* | Preliminary Analysis: disclosure audit; Online Appendix | yes |
| [19_referee3.R](19_referee3.R) | Check unadjusted-ratio falsification, linear trends, density-free minority-equity shifts and break-even reclassification. | outputs/tables/t055_* and outputs/figures/t055_* | Online Appendix | yes |
| [20_referee4.R](20_referee4.R) | Check pilot/notch contrasts, symmetric frozen benchmarks, attrition and specification sensitivity. | outputs/tables/t058_* and outputs/figures/t058_* | Online Appendix | yes |
| [21_diff_bunching.R](21_diff_bunching.R) | Estimate difference-in-bunching contrasts between developers and unregulated A-share firms. | outputs/tables/t061_* and outputs/figures/t061_* | Online Appendix | yes |
| [22_referee5.R](22_referee5.R) | Check broad windows, supplier controls, one-observation contrasts, reporting-date densities and calibrated noise. | outputs/tables/t063_* and outputs/figures/t063_* | Online Appendix | yes |
| [23_drdid.R](23_drdid.R) | Estimate doubly robust DiD and check overlap, balance, placebo dates, ownership comparisons and reporting-selection sensitivity. | outputs/tables/t066_* and outputs/figures/t066_* | Online Appendix | yes |
| [24_figures.R](24_figures.R) | Render publication figures and embed fonts using the shared graphics theme. | outputs/tables/t072_* and outputs/figures/t072_*; outputs/figures/f_*.pdf; external proposal/presentation copies | Main text, Online Appendix | yes |
| [25_hk_control.R](25_hk_control.R) | Build public Hong Kong controls, check coverage and hashes, estimate within-market excess-mass contrasts and plot densities. | outputs/tables/t076_*; outputs/figures/f_hk_control_density.pdf | Online Appendix | yes |
| [26_identification.R](26_identification.R) | Estimate the separately accepted, outcome-informed window-probability contrasts. | outputs/tables/t077_*; outputs/figures/t077_* (permitted aggregates only) | Additional accepted analysis outside current proposal | yes |
| [fetch/akshare_coverage_test.py](fetch/akshare_coverage_test.py) | Fetch public EastMoney balance sheets and test financial-statement coverage. | provider exports (legacy Daten/ paths; see script) | Context and Data: source acquisition / audit | no |
| [fetch/fetch_control.py](fetch/fetch_control.py) | Fetch EastMoney A-share control balances using the approved sector roster and exclusions. | provider exports (legacy Daten/ paths; see script) | Context and Data: source acquisition / audit | yes |
| [fetch/fetch_control_sina.py](fetch/fetch_control_sina.py) | Fetch balances for the Sina industry control roster with inherited developer exclusions. | provider exports (legacy Daten/ paths; see script) | Context and Data: source acquisition / audit | yes |
| [fetch/fetch_delisted.py](fetch/fetch_delisted.py) | Attempt public statements for delisted developers selected from the licensed register. | provider exports (legacy Daten/ paths; see script) | Context and Data: source acquisition / audit | yes |
| [fetch/fetch_prices_2019.py](fetch/fetch_prices_2019.py) | Fetch pre-policy closing prices from public providers for developer-panel firms. | provider exports (legacy Daten/ paths; see script) | Context and Data: source acquisition / audit | yes |
| [provenance/extract_nci_cashflow.py](provenance/extract_nci_cashflow.py) | Extract minority-equity cash-flow lines with report/page references and currency checks. | data/raw/manual/handcollect/nci_cashflow_all.csv; outputs/tables/t046_* | Context and Data: source acquisition / audit | yes |
| [provenance/t001_audit_a_shares.py](provenance/t001_audit_a_shares.py) | Audit public A-share raw statement coverage and definitions. | docs/provenance/t001_* | Context and Data: source acquisition / audit | no |
| [provenance/t003_audit_hk.py](provenance/t003_audit_hk.py) | Audit Hong Kong raw statement coverage without sample exclusions. | docs/provenance/t003_* | Context and Data: source acquisition / audit | yes |
| [provenance/t007_r_setup_check.R](provenance/t007_r_setup_check.R) | Check the R environment and estimation tools using simulated data. | docs/provenance/t007_* (simulation environment check) | Context and Data: source acquisition / audit | no |
| [t008_power.R](t008_power.R) | Assess pre-policy placebo precision and minimum detectable effects. | outputs/tables/t008_* and outputs/figures/t008_*; t019_* | Supplementary precision diagnostics outside current displays | yes |
| [theme_proposal.R](theme_proposal.R) | Define the deterministic base-graphics theme for publication figures. | theme definitions only | Shared setup / figure formatting | no |

## T098 accepted extensions

The archived order is 26 identification, 27 sensitivity (after t078 setup), 28 contract trace, 29 window regression, 29b cash-flow acquisition, then 30 inflows. These are not added to the executable default build. All analyses require withheld data or project context; licensed Wind observations are not supplied. The downloader additionally needs network access. The window script keeps its original filename for its self-hash; the downloader is named 29b to distinguish the two original prefixes. The 28 and 30 scripts have firm identifiers redacted and deliberately stop; they are inspection copies, not executable reproductions. The downloader has one example identifier removed from a comment. Historical integrity guards and missing inputs remain unresolved. The setup script installs packages and is not run by the archive.

| Script | Purpose |
|---|---|
| [27_honest_sensitivity.R](27_honest_sensitivity.R) | HonestDiD sensitivity |
| [t078_setup.R](t078_setup.R) | Isolated package setup; network needed |
| [28_contract_trace.R](28_contract_trace.R) | Contract coverage; redacted inspection copy |
| [29_window_regression.R](29_window_regression.R) | Window regression; original filename preserved |
| [29b_cashflow_download.py](29b_cashflow_download.py) | Cash-flow retrieval; example redacted |
| [30_mi_inflow.R](30_mi_inflow.R) | Inflow analysis; redacted inspection copy |
