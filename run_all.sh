#!/bin/bash
# Automated build: from permitted raw data to final outputs.
set -euo pipefail
cd "$(dirname "$0")"

for step in 00_setup.R 01_clean.R 01b_extend.R t008_power.R 02_estimate.R 04_robustness.R 05_heterogeneity.R 06_bunching_tests.R 07_rd.R 08_decomposition.R 09_selection.R 10_controls.R 11_mechanism.R 12_q1_robustness.R 14_core_robustness.R 13_rl1_validation.R 15_referee2.R 16_pilot_magnitude.R 17_cash_backing_all.R 18_crossers_coding.R 19_referee3.R 20_referee4.R 21_diff_bunching.R 22_referee5.R 23_drdid.R 03_figures.R 24_figures.R 25_hk_control.R; do
  echo "Running $step"
  start=$SECONDS
  args=()
  if [[ "$step" == "03_figures.R" ]]; then args+=(--embed-proposal-fonts); fi
  Rscript --vanilla "code/$step" "${args[@]}"
  echo "$step: $((SECONDS - start)) seconds"
done

echo "Done: outputs/ rebuilt."

# T098 research extensions follow the historical build in this order:
# 26_identification.R -> 27_honest_sensitivity.R (requires t078_setup.R) ->
# 28_contract_trace.R -> 29_window_regression.R -> 29b_cashflow_download.py ->
# 30_mi_inflow.R. Scripts 28 and 30 are inspection copies; none of these extensions runs automatically.
# Withheld licensed Wind data, other inputs and historical guards prevent a public rebuild.
# The 29a/29b archive names must be restored in a separate private checkout; 28 and 30
# also contain redactions and stop deliberately. The downloader requires network access.
