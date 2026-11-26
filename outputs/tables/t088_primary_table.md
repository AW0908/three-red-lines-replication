# Minority capital inflows: fixed outcome-informed specification

| Specification | Beta | Cluster SE | 95% CI | Wild p | N | Firms |
|---|---:|---:|---|---:|---:|---:|
| primary | -0.182 | 0.324 | [-0.830, 0.466] | 0.5554 | 666 | 65 |
| primary_no_negative_h2 | -0.147 | 0.345 | [-0.837, 0.542] | 0.6546 | 658 | 65 |
| gap | -0.021 | 0.027 | [-0.076, 0.033] |  | 666 | 65 |
| div_out_primary | -0.002 | 0.075 | [-0.152, 0.149] |  | 232 | 40 |
| net_primary | -0.013 | 0.268 | [-0.555, 0.530] |  | 229 | 39 |
| inflow_primary_winsor_1_99 | -0.179 | 0.270 | [-0.718, 0.359] |  | 666 | 65 |
| inflow_primary_strict | -0.804 | 0.632 | [-2.078, 0.471] |  | 287 | 43 |
| inflow_primary_zero | -0.196 | 0.293 | [-0.782, 0.390] |  | 715 | 65 |
| inflow_primary_fixed | -0.171 | 0.402 | [-0.973, 0.632] |  | 666 | 65 |

A shares; OLS with firm and date fixed effects. Pre 2017H1-2019H2; post 2020H2-2022H2.
Above = RL1 at 2019H2 strictly above 0.70. Outcomes in pp of lagged adjusted assets, except explicitly fixed 2019H2 denominator.
Gap is in pp. CR1 clusters by firm and counts all FE parameters; t intervals use firms minus one degrees of freedom.
Primary and no-negative-H2 robustness wild p: null-restricted cluster bootstrap-t, 9,999 Rademacher draws each, seed 20261115.
Primary retains negative H2 inflows; primary_no_negative_h2 omits only those firm-half-years (PI Rework 1).
HK is descriptive only; no HK or pooled estimates, regardless of the historical 4-of-5 comparison.
The specification was fixed after observing a related balance-sheet proxy. All secondary estimates are in t088_estimates.csv and t088_long_difference.csv.
A causal interpretation requires parallel untreated inflow trends and no differential shocks or selection. Missing-value sensitivities change observed samples.
