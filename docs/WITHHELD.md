# Withheld files

- Complete pre-copy classification is in `OUTPUT_INVENTORY.csv`. Task-prefix producers are matched to the corresponding analysis scripts; other candidates are found by exact name or prefix references.
- Historical logs are runner captures, not independently generated tables. Firm-specific files with uncertain field provenance are excluded, never inferred safe from their names.
- `01_clean.R` lines 342–396 merge Wind ownership and industry, and lines 530–543 select financial rows. `01b_extend.R` freezes these fields and treatment history; derived firm-level ratios and baselines also require source review.
- Aggregated results are included under the PI decision of November 12, 2026.

Table codes: `S` = outside the T084 research snapshot (through T076 plus T077); T082 build code/docs are supplied, but execution diagnostics and later analyses were not research payload at that snapshot. See process task/review records. `P` = unknown or historical output; provenance unclear.

| File | Reason | Script(s) to inspect / rerun with licensed Wind |
|---|---|---|
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_candidate_coverage.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_case_search_coverage.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_case_summary.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_claims_pending.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_coverage.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_payments.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_protected_files.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_reconciliation.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_reproducibility.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_retrieval_queue.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_rubric_checks.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_selection.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_selection_summary.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_source_checks.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_stock_diagnostics.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_subsidiary_bridge.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_terms.csv | S | P |
| outputs/audit/T079/worker_20261115/pre_worker_files/replication/outputs/tables/t079_validation.csv | S | P |
| outputs/figures/f_validation.pdf | Individual constructed RL1 points include Wind-sourced firm-dates (11 of 64 plotted observations); exact plot source is t040_matched_observations.csv. Withheld: a scatterplot is not an aggregate. Producers: code/13_rl1_validation.R:199-217; code/03_figures.R:83-88; code/24_figures.R:135-152. | P |
| outputs/figures/t040_constructed_vs_published.pdf | Individual constructed RL1 points include Wind-sourced firm-dates (11 of 64 plotted observations); exact plot source is t040_matched_observations.csv. Withheld: a scatterplot is not an aggregate. Producers: code/13_rl1_validation.R:199-217; code/03_figures.R:83-88; code/24_figures.R:135-152. | code/13_rl1_validation.R |
| outputs/figures/t088_event_study.png | S | P |
| outputs/tables/t004_ownership_unresolved.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,name,[licensed field withheld],[licensed field withheld] | code/01_clean.R |
| outputs/tables/t011_robustness.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/04_robustness.R |
| outputs/tables/t015_ownership_counts.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: record_type,sample,owner_class_final,[licensed field withheld],soe_final,[licensed field withheld],firm_id,n_firms,note | code/05_heterogeneity.R |
| outputs/tables/t015_rework_verification.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/05_heterogeneity.R |
| outputs/tables/t015_soe_heterogeneity.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/05_heterogeneity.R |
| outputs/tables/t024_firm_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,market,listing,x,D,n_pre_rl1,x_mean,base_rl1,post_rl1,n_post_rl1,delta_rl1,base_rl2,post_rl2,n_post_rl2,delta_rl2,base_rl2_gap,post_rl2_gap,n_post_rl2_gap,delta_rl2_gap,base_mi_share,post_mi_share,n_post_mi_share,delta_mi_share,base_jv_ta,post_jv_ta,n_post_jv_ta,delta_jv_ta,base_log_ibd,post_log_ibd,n_post_log_ibd,delta_log_ibd,base_rl3,post_rl3,n_post_rl3,delta_rl3,n_post_te_nonpos,n_post_mi_gt_te,flag_equity_problem,placebo_pre_rl1,hk_listing,delisted_later,log_ta_2019,mi_share_2019 | code/07_rd.R |
| outputs/tables/t024_verification.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/07_rd.R |
| outputs/tables/t025_lee_audit.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: outcome,firm_id,dose_pre,pre_mean,post_mean,n_pre,n_post,change,lee_group | code/09_selection.R |
| outputs/tables/t025_missing_predictors.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: outcome,firm_id,pre_observed,post_observed | code/09_selection.R |
| outputs/tables/t025_selection_audit.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,date,dose_pre,market,post,s,Z,pre_y,pre_mean_missing,pre_log_ta,reported_2020h1,outcome,lambda,logit_probability,probit_probability,weight,ipw_lower,ipw_upper,ipw_logit_converged,ipw_logit_warnings,second_stage_used | code/09_selection.R |
| outputs/tables/t027_event_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: ratio,lag,firm_id,market,date0,date1,cell,ratio0,ratio1,fye_firm,perp_observed,ta0,ta1,tl0,tl1,adv0,adv1,te0,te1,mi0,mi1,perp0,perp1,ibd0,ibd1,cash0,cash1,dln_n,dln_te,dln_ibd,ibd_falling,ibd_rising,debt_change_rmb,equity_mi_perp_share,equity_mi_share,numerator_zero,equity_zero,total,reported_total,numerator,equity,ibd,other_liabilities,cash,rounding_residual,parent_including_perp,mi,parent_excluding_perp,perp,mi_perp,item_sum,item_sum_perp,equity_over_half_decline | code/08_decomposition.R |
| outputs/tables/t028_firm_controls.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,dose_pre,soe_final,market,soe_category,market_category,dose_rounded,n_size,size,m_size,z_size,n_roa,roa,m_roa,z_roa,n_liquidity,liquidity,m_liquidity,z_liquidity,n_inventory,inventory,m_inventory,z_inventory,n_sales,sales,m_sales,z_sales,n_post_te_nonpos,n_post_mi_gt_te,n_post_rl2_extreme,flag_equity_problem,soe_1,soe_missing,market_HK | code/10_controls.R |
| outputs/tables/t029_distance_components.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: row_type,unit,metric,period,firm_id,date0,date1,statistic,estimate,n,n_firms,n_missing,ci_low,ci_high,bootstrap_draws,bootstrap_valid,bootstrap_failed,inference | code/11_mechanism.R |
| outputs/tables/t030_missing_firms.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: date,firm_id,name,market,dose_pre,dose_pre_rounded,reason | code/01b_extend.R |
| outputs/tables/t030_verification.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/01b_extend.R |
| outputs/tables/t030_wind_only_firms.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,name,market,listing,[licensed field withheld],sample_main,sample_broad,dose_pre,present_2022h2,n_missing_extension_dates,reason | code/01b_extend.R |
| outputs/tables/t031_build_attempt.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/14_core_robustness.R |
| outputs/tables/t031_build_run1.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/14_core_robustness.R |
| outputs/tables/t031_build_run2.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/14_core_robustness.R |
| outputs/tables/t031_leave_one_out.csv | Firm-specific influence estimates (delta_b, influence_rank); sample defined by Wind membership; 24 removed-firm IDs. Withheld under T073 Rework 1. | code/14_core_robustness.R |
| outputs/tables/t031_verification.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/14_core_robustness.R |
| outputs/tables/t040_disagreements.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,date,ratio,published,report,file,pdf_page,candidate_id,definition_wording,perpetual_treatment,advance_treatment,coding_note,source_page_text,definition_pdf_pages,rl1,rl2,rl3,sample_main,perp,perp_missing,ta,tl,adv,constructed,error,reason | code/13_rl1_validation.R |
| outputs/tables/t040_execution.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/13_rl1_validation.R |
| outputs/tables/t040_matched_observations.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,date,ratio,published,report,file,pdf_page,candidate_id,definition_wording,perpetual_treatment,advance_treatment,coding_note,source_page_text,definition_pdf_pages,rl1,rl2,rl3,sample_main,perp,perp_missing,ta,tl,adv,constructed,error | code/13_rl1_validation.R |
| outputs/tables/t040_verification.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/13_rl1_validation.R |
| outputs/tables/t041_build_run1.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/12_q1_robustness.R |
| outputs/tables/t041_build_run2.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/12_q1_robustness.R |
| outputs/tables/t043_cash_backing.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: row_type,group,firm_id,market,date0,date1,reports_needed,n,firms,mi0,mi1,delta_mi,panel_currency0,panel_currency1,currency_verified,capital_from_nci,dividends_to_nci,net_cash,cash_delta_mi,capital_delta_mi,complete,status,source_references | code/15_referee2.R |
| outputs/tables/t043_cash_backing.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/15_referee2.R |
| outputs/tables/t043_cash_sources.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,date,metric,report,pdf_page,raw_value,currency_unit,value_rmb,value_used_rmb,status,source_reference,verified_by_PI | code/15_referee2.R |
| outputs/tables/t043_run1.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/15_referee2.R |
| outputs/tables/t043_run2.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/15_referee2.R |
| outputs/tables/t043_trend_firms.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: anchor,variant,firm_id,rl1_anchor,rl1_bin,mi_anchor,pre_observations,pre_nonpositive,first_pre_date,last_pre_date,own_halfyear_log_trend,used_halfyear_log_trend,fallback,missing_trend,post_eligible_dates | code/15_referee2.R |
| outputs/tables/t044_accounting_checks.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,complete,accounting_gap_rmb | code/16_pilot_magnitude.R |
| outputs/tables/t044_attribution_totals.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: scope,firms_with_capital_from_nci,firms_missing_capital_from_nci,capital_from_nci_rmb,attributed_rmb,not_attributed_rmb,attributed_share,not_attributed_share,attributed_firms,verification | code/16_pilot_magnitude.R |
| outputs/tables/t044_check_sample.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: transaction_id,transaction_group_id,firm_id,category,debt_subtype,file,page,subsidiary,partner,reason,stratum,evidence_checks,evidence_text_match | code/16_pilot_magnitude.R |
| outputs/tables/t044_component_statements.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,statistic,value_rmb,input_file,input_filter,source_file,source_page,source_excerpt,statement_id,notes | code/16_pilot_magnitude.R |
| outputs/tables/t044_evidence_checks.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: transaction_id,field,file,physical_page,excerpt,text_match | code/16_pilot_magnitude.R |
| outputs/tables/t044_firm_summaries.txt | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/16_pilot_magnitude.R |
| outputs/tables/t044_group_merges.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,rows,groups,rows_merged | code/16_pilot_magnitude.R |
| outputs/tables/t044_magnitude.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,group,row_type,n_firms,window_start,window_end,mi_opening,mi_closing,delta_mi,profit_nci,dividends_to_nci,capital_from_nci,cash_D,cash_G,cash_H,cash_E,cash_U,cash_not_attributed,residual,decomposition_status,coding_status,verification,mi_opening_verification,mi_closing_verification,profit_nci_verification,dividends_to_nci_verification,capital_from_nci_verification,delta_mi_verification,residual_verification,cash_D_verification,cash_G_verification,cash_H_verification,cash_E_verification,cash_U_verification,cash_not_attributed_verification,profit_nci_share_delta_mi,profit_nci_share_delta_mi_verification,dividends_to_nci_share_delta_mi,dividends_to_nci_share_delta_mi_verification,cash_D_share_delta_mi,cash_D_share_delta_mi_verification,cash_G_share_delta_mi,cash_G_share_delta_mi_verification,cash_H_share_delta_mi,cash_H_share_delta_mi_verification,cash_E_share_delta_mi,cash_E_share_delta_mi_verification,cash_U_share_delta_mi,cash_U_share_delta_mi_verification,cash_not_attributed_share_delta_mi,cash_not_attributed_share_delta_mi_verification,residual_share_delta_mi,residual_share_delta_mi_verification,shares_meaningful | code/16_pilot_magnitude.R |
| outputs/tables/t044_magnitude.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/16_pilot_magnitude.R |
| outputs/tables/t044_number_sources.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: table,row_id,statistic,value,unit,input_file,filter_or_formula,verification | code/16_pilot_magnitude.R |
| outputs/tables/t044_pending_statements.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: statement_id,firm_id,line,statement,status,level,required_level,verified_numeric,verified_meaning,verified | code/16_pilot_magnitude.R |
| outputs/tables/t044_pilot_coding.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,group,category,lookback_start,coding_window_end,participant_rows,transaction_count,rows_merged,debt_D1_count,debt_D2_count,debt_unspecified_count,boundary_uncertain_candidates,group_ids,boundary_uncertain_group_ids,proposed_cash_rmb,paid_cash_rmb,in_kind_rmb,transfer_consideration_rmb,ar_consideration_rmb,missing_contribution_amounts,verification,notes | code/16_pilot_magnitude.R |
| outputs/tables/t044_pilot_coding.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/16_pilot_magnitude.R |
| outputs/tables/t044_run1.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/16_pilot_magnitude.R |
| outputs/tables/t044_run2.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/16_pilot_magnitude.R |
| outputs/tables/t044_subsidiary_coverage.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,subsidiary,opening_nci_rmb,closing_nci_rmb,change_rmb,opening_file,opening_page,closing_file,closing_page,coding_ids,coverage,largest_comparable_increase,verification | code/16_pilot_magnitude.R |
| outputs/tables/t044_transaction_groups.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,transaction_group_id,group_category,rows,row_categories,n_rows,debt_subtypes,window_membership | code/16_pilot_magnitude.R |
| outputs/tables/t044_verification_baseline.json | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/16_pilot_magnitude.R |
| outputs/tables/t044_verification_row_checks.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: statement_id,original_statement_preserved,changed_since_rework_checkpoint,metadata_change_permitted,pass | code/16_pilot_magnitude.R |
| outputs/tables/t046_comparative_2020.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,fiscal_year,metric,market_FY2020,report_FY2020,column_FY2020,file_FY2020,pdf_page_FY2020,printed_page_FY2020,excerpt_FY2020,value_printed_FY2020,unit_printed_FY2020,currency_FY2020,unit_multiplier_FY2020,value_rmb_FY2020,status_FY2020,extraction_check_FY2020,source_FY2020,note_FY2020,market_FY2021,report_FY2021,column_FY2021,file_FY2021,pdf_page_FY2021,printed_page_FY2021,excerpt_FY2021,value_printed_FY2021,unit_printed_FY2021,currency_FY2021,unit_multiplier_FY2021,value_rmb_FY2021,status_FY2021,extraction_check_FY2021,source_FY2021,note_FY2021,difference_rmb,same_numeric,same_status,comparison | code/17_cash_backing_all.R |
| outputs/tables/t046_currency_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,year,report,file,pdf_page,printed_page,excerpt,value_printed,panel_mi,panel_currency,resolved_currency,unit_printed,unit_multiplier,rule | code/17_cash_backing_all.R |
| outputs/tables/t046_extraction_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,market,report,metric,file,report_found,line_found,source_cells,values_found,exact,manual,printed_dashes,blank_cells,line_not_reported,report_missing,other_unresolved | code/17_cash_backing_all.R |
| outputs/tables/t046_extraction_sources.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,market,report,fiscal_year,column,metric,file,pdf_page,printed_page,excerpt,value_printed,unit_printed,currency,unit_multiplier,value_rmb,status,extraction_check,source,note | code/17_cash_backing_all.R |
| outputs/tables/t046_firm_years.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,market,year,crosser,mi0,mi1,delta_mi,profit_nci,capital_from_nci,dividends_to_nci,residual,panel_currency0,panel_currency1,resolved_currency0,resolved_currency1,capital_currency,dividend_currency,report_date0,report_date1,positive_delta,components_complete,currency_ok,fiscal_endpoints_ok,eligible,capital_at_least_half,exclusion_reason,capital_status,dividend_status,capital_report,dividend_report,capital_file,capital_page,capital_check,dividend_file,dividend_page,dividend_check | code/17_cash_backing_all.R |
| outputs/tables/t046_input_output_guards.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: kind,path,sha256,unchanged | code/17_cash_backing_all.R |
| outputs/tables/t046_manual_values.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,market,report,fiscal_year,column,metric,file,pdf_page,printed_page,excerpt,value_printed,unit_printed,currency,unit_multiplier,value_rmb,status,extraction_check,source,note | code/17_cash_backing_all.R |
| outputs/tables/t046_pi_spotcheck_20.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: check_order,seed,firm_id,market,report,fiscal_year,column,metric,file,pdf_page,printed_page,excerpt,value_printed,unit_printed,currency,unit_multiplier,value_rmb,status,extraction_check,source,note | code/17_cash_backing_all.R |
| outputs/tables/t046_pilot_crosscheck.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,report,date,pdf_page,printed_page,metric,value,currency_unit,statement_label,status,verified_by_PI,pilot_value_rmb,year,t046_value_rmb,t046_status,t046_report,t046_file,t046_page,difference_rmb,comparison,explanation | code/17_cash_backing_all.R |
| outputs/tables/t047_attribution_totals.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: scope,observed_firm_years,required_firm_years,observed_firms,missing_firm_years,capital_from_nci_observed_rmb,attributed_rmb,not_attributed_rmb,attributed_share,verification,note | code/18_crossers_coding.R |
| outputs/tables/t047_coding.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: scope,row_id,firm_id,category,transaction_count,D1_count,D2_count,D_unspecified_count,boundary_uncertain,group_ids,boundary_group_ids,verification,note | code/18_crossers_coding.R |
| outputs/tables/t047_coding.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/18_crossers_coding.R |
| outputs/tables/t047_magnitude.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: row_type,row_id,firm_id,n_firms,n_events,fiscal_years,window_start,window_end,mi_opening,mi_closing,delta_mi,profit_nci,capital_from_nci,dividends_to_nci,residual,decomposition_status,verification,mi_opening_verification,mi_closing_verification,delta_mi_verification,profit_nci_verification,capital_from_nci_verification,dividends_to_nci_verification,residual_verification,cash_D1,cash_D1_verification,cash_D2,cash_D2_verification,cash_D_unspecified,cash_D_unspecified_verification,cash_G,cash_G_verification,cash_H,cash_H_verification,cash_E,cash_E_verification,cash_U,cash_U_verification,cash_attributed,cash_not_attributed,cash_attributed_verification,cash_not_attributed_verification,profit_nci_share_delta_mi,profit_nci_share_verification,dividends_to_nci_share_delta_mi,dividends_to_nci_share_verification,residual_share_delta_mi,residual_share_verification,cash_D1_share_delta_mi,cash_D1_share_verification,cash_D2_share_delta_mi,cash_D2_share_verification,cash_D_unspecified_share_delta_mi,cash_D_unspecified_share_verification,cash_G_share_delta_mi,cash_G_share_verification,cash_H_share_delta_mi,cash_H_share_verification,cash_E_share_delta_mi,cash_E_share_verification,cash_U_share_delta_mi,cash_U_share_verification,cash_not_attributed_share_delta_mi,cash_not_attributed_share_verification,shares_meaningful | code/18_crossers_coding.R |
| outputs/tables/t047_magnitude.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/18_crossers_coding.R |
| outputs/tables/t047_pending_numeric.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: statement_id,firm_id,line,statement,required_level,verified_numeric,verified_meaning,verified | code/18_crossers_coding.R |
| outputs/tables/t047_pending_qualitative.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: statement_id,firm_id,line,statement,required_level,verified_numeric,verified_meaning,verified | code/18_crossers_coding.R |
| outputs/tables/t047_pending_statements.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: statement_id,firm_id,line,statement,required_level,verified_numeric,verified_meaning,verified | code/18_crossers_coding.R |
| outputs/tables/t055_linear_trend_firms.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: anchor,variant,firm_id,bin,pre_n,nonpositive_pre,own_halfyear_level_slope,used_halfyear_level_slope,fallback | code/19_referee3.R |
| outputs/tables/t055_sample_audit.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,date,sample_main,pre,post,placebo,valid_N_E,R,reported_panel_rl1,raw_tl_ta,frozen_post,frozen_placebo,post_pair,placebo_pair,shift_post_pp,shift_placebo_pp,range_060_080,reweight_bin | code/19_referee3.R |
| outputs/tables/t058_attrition_LOCF.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,date,rl1 | code/20_referee4.R |
| outputs/tables/t058_attrition_firms.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,last_report,last_rl1_date,last_rl1,group,cutoff_definition | code/20_referee4.R |
| outputs/tables/t058_notch_classification.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,date,rl1,rl2,rl3,class,pre,post | code/20_referee4.R |
| outputs/tables/t058_pilot.tex | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields:  | code/20_referee4.R |
| outputs/tables/t058_pilot_mapping.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: variant,firm_id | code/20_referee4.R |
| outputs/tables/t058_sample_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: section,variant,firm_id,date,group,value,pre,post | code/20_referee4.R |
| outputs/tables/t058_symmetric_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: period,anchor,item,firm_id,date,MI_pair,eligible,reported_R,frozen_R,item_value,item_anchor,growth_pp_anchor_assets,denominator,numerator | code/20_referee4.R |
| outputs/tables/t061_execution.log | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | Historical runner capture of code/21_diff_bunching.R |
| outputs/tables/t061_number_map.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: file,row,filter,column,value | code/21_diff_bunching.R |
| outputs/tables/t063_interpretation.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: step,interpretation,number_map | code/22_referee5.R |
| outputs/tables/t063_noise_errors.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,date,constructed,published,error | code/22_referee5.R |
| outputs/tables/t063_reconcile.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: issue,source,filter,definition,value,ci_low,ci_high,detail | code/22_referee5.R |
| outputs/tables/t066_number_map.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: file,row,filter,column,value | code/23_drdid.R |
| outputs/tables/t066_overlap.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: comparison,period,outcome_batch,firm_id,D,trimming_ps,ps,weight | code/23_drdid.R |
| outputs/tables/t066_rework1_baseline.rds | Provenance unclear: build transcript or serialized object may contain firm-specific Wind inputs. | code/23_drdid.R |
| outputs/tables/t066_rework1_old_new.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: file,filter,column,old,new,change | code/23_drdid.R |
| outputs/tables/t066_sample_audit.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: comparison,period,outcome,firm_id,D,missing_covariate,pre_dates,post_dates,pre_outcome,post_outcome,complete_case,retained,trimming_ps,final_ps,att_weight | code/23_drdid.R |
| outputs/tables/t066_selection_firm_inputs.csv | Firm-specific Wind field or inherited Wind panel / membership. Fields: firm_id,dose_pre,market,Z3,pre_log_ta,close,price_date,currency,price_error,Z1,Z2,pre_rl1,pre_rl2,pre_mi_share,pre_rl2_gap,pre_jv_ta | code/23_drdid.R |
| outputs/tables/t077_adoption_protected.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: file,sha256_before,sha256_after,identical | code/26_identification.R |
| outputs/tables/t077_analysis_panel.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: firm_id,date,market,group,rl1,adv_missing,scenario | code/26_identification.R |
| outputs/tables/t077_protected_files.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: path,md5_before,md5_after,unchanged | code/26_identification.R |
| outputs/tables/t077_rework1_protected.csv | Firm-specific: Wind panel merge or provenance unclear; conservative exclusion under PI rule 6. Fields: file,sha256_before,sha256_after,unchanged | code/26_identification.R |
| outputs/tables/t078_all_grid_results.csv | S | P |
| outputs/tables/t078_author_example.csv | S | P |
| outputs/tables/t078_author_example_warnings.csv | S | P |
| outputs/tables/t078_grid_convergence.csv | S | P |
| outputs/tables/t078_input_coefficients.csv | S | P |
| outputs/tables/t078_input_covariance.csv | S | P |
| outputs/tables/t078_protected_files.csv | S | P |
| outputs/tables/t078_reproducibility.csv | S | P |
| outputs/tables/t078_solver_messages.csv | S | P |
| outputs/tables/t078_validation.csv | S | P |
| outputs/tables/t078_zero_inclusion.csv | S | P |
| outputs/tables/t079_candidate_coverage.csv | S | P |
| outputs/tables/t079_case_search_coverage.csv | S | P |
| outputs/tables/t079_case_summary.csv | S | P |
| outputs/tables/t079_category_amounts.csv | S | P |
| outputs/tables/t079_claims_pending.csv | S | P |
| outputs/tables/t079_endpoint_gaps.csv | S | P |
| outputs/tables/t079_excluded_amounts.csv | S | P |
| outputs/tables/t079_feature_sources.csv | S | P |
| outputs/tables/t079_historical_differences.csv | S | P |
| outputs/tables/t079_payments.csv | S | P |
| outputs/tables/t079_protected_files.csv | S | P |
| outputs/tables/t079_reconciliation.csv | S | P |
| outputs/tables/t079_registry_overlap.csv | S | P |
| outputs/tables/t079_reproducibility.csv | S | P |
| outputs/tables/t079_retrieval_queue.csv | S | P |
| outputs/tables/t079_rubric_checks.csv | S | P |
| outputs/tables/t079_selection.csv | S | P |
| outputs/tables/t079_source_checks.csv | S | P |
| outputs/tables/t079_stock_diagnostics.csv | S | P |
| outputs/tables/t079_subsidiary_bridge.csv | S | P |
| outputs/tables/t079_term_completeness.csv | S | P |
| outputs/tables/t079_terms.csv | S | P |
| outputs/tables/t079_validation.csv | S | P |
| outputs/tables/t079_worker_amendments.csv | S | P |
| outputs/tables/t080_cache_checks.csv | S | P |
| outputs/tables/t080_evidence.csv | S | P |
| outputs/tables/t080_protected_files.csv | S | P |
| outputs/tables/t080_summary.csv | S | P |
| outputs/tables/t080_target_results.csv | S | P |
| outputs/tables/t082_build_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_copy_siblings_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_copy_siblings_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_current_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_current_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_dependency_probe.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_03.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_23.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_24.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_25.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_copy_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_package_preflight.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_previous_report.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_final_verify.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_finalize_stop.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_full_build.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_hk_manifest_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_package_check.R | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_package_versions.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_preflight.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_T047_integrity_probe.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_build_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_comparison_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_copy_siblings_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_copy_siblings_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_dependency_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_difference_causes.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_findings.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_full_build.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_package_preflight.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_pdf_metadata.txt | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_previous_build_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_previous_rebuild_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_previous_report.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_static_checks.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r4_verify_build.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_03.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_23.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_24.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_25.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_completion_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_completion_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_copy_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_diagnose.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_difference_causes.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_evidence_integrity.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_finalize.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_findings.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_hk_diagnostic_summary.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_package_inventory.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_package_preflight.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_package_versions.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_pdf_comparison.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_pdf_contact.png | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_pdf_metadata.txt | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_prior_evidence_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_static_checks.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_step24_probe.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_t066_inventory_summary.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_t066_validation.diff | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_t066_verification_diff.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_tested_sources.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r6_verify.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_24.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_24_before.R | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_24_change.diff | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_25.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_completion_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_copy_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_diagnose.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_difference_causes.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_package_inventory.R | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_package_preflight.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_package_versions.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_prior_evidence.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_prior_evidence_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_retained_tests_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_source_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_static_checks.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_t072_inventory_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_t072_verification_diff.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_tested_sources.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r7_verify.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_README.diff | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_README_before.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_difference_causes.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_external_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_findings.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_inventory_diff.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_inventory_proof.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_package_versions.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_pdf_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_prior_evidence.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_prior_evidence_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_recheck.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_recheck.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_report_before.md | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_retained_evidence.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_retained_tests_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_static_checks.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_statistical_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_t066_validation.diff | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_verification.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r8_verify.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_finalize.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_finalize.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_generated_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_historical_scope_drift.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_prior_evidence_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_summary.json | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_verification.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_r9_verify.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_rebuild_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_resume_dependency_probe.log | S | Historical runner capture of code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_resume_external_references.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_resume_preflight.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_resume_scope_before.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_resume_scope_check.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_static_checks.csv | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_stop_pdf_metadata.txt | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t082_verify_build.py | S | code/25_hk_control.R; code/24_figures.R |
| outputs/tables/t088_a_schema.csv | S | P |
| outputs/tables/t088_annual_report_checks.csv | S | P |
| outputs/tables/t088_annual_report_values.csv | S | P |
| outputs/tables/t088_covariance_check.csv | S | P |
| outputs/tables/t088_coverage.csv | S | P |
| outputs/tables/t088_download_coverage.csv | S | P |
| outputs/tables/t088_download_failures.csv | S | P |
| outputs/tables/t088_estimates.csv | S | P |
| outputs/tables/t088_event_study.csv | S | P |
| outputs/tables/t088_field_mapping.csv | S | P |
| outputs/tables/t088_firm_flow_counts.csv | S | P |
| outputs/tables/t088_fye_exclusions.csv | S | P |
| outputs/tables/t088_heterogeneity_definition.csv | S | P |
| outputs/tables/t088_hk_candidate_coverage.csv | S | P |
| outputs/tables/t088_hk_descriptive.csv | S | P |
| outputs/tables/t088_hk_report_values.csv | S | P |
| outputs/tables/t088_hk_verification.csv | S | P |
| outputs/tables/t088_input_integrity.csv | S | P |
| outputs/tables/t088_long_difference.csv | S | P |
| outputs/tables/t088_long_difference_firms.csv | S | P |
| outputs/tables/t088_missing_rule_detail.csv | S | P |
| outputs/tables/t088_missing_rules.csv | S | P |
| outputs/tables/t088_negative_h2.csv | S | P |
| outputs/tables/t088_negative_h2_by_date.csv | S | P |
| outputs/tables/t088_pretest.csv | S | P |
| outputs/tables/t088_probe_reproduction.csv | S | P |
| outputs/tables/t088_raw_hashes.csv | S | P |
| outputs/tables/t088_reconciliation.csv | S | P |
| outputs/tables/t088_reconciliation_mismatches.csv | S | P |
| outputs/tables/t088_reconciliation_summary.csv | S | P |
| outputs/tables/t088_selection.csv | S | P |
| outputs/tables/t088_selection_firms.csv | S | P |
| outputs/tables/t088_sina_decision.csv | S | P |
| outputs/tables/t088_source_followup.csv | S | P |
| outputs/tables/t088_stop_checks.csv | S | P |
| outputs/tables/t088_substitution.csv | S | P |
| outputs/tables/t088_top10.csv | S | P |
| outputs/tables/t088_wild_draws.csv | S | P |
| outputs/tables/t088_wild_draws_no_negative_h2.csv | S | P |
| outputs/tables/t090_artifacts.csv | S | P |
| outputs/tables/t090_bootstrap_verification.csv | S | P |
| outputs/tables/t090_cashflow_resolution.csv | S | P |
| outputs/tables/t090_coding_coverage.csv | S | P |
| outputs/tables/t090_cutoff_definitions.csv | S | P |
| outputs/tables/t090_cutoffs.csv | S | P |
| outputs/tables/t090_definitions.csv | S | P |
| outputs/tables/t090_denominator_coverage.csv | S | P |
| outputs/tables/t090_distributions.csv | S | P |
| outputs/tables/t090_execution.log | S | Historical runner capture of P |
| outputs/tables/t090_feasibility.md | S | P |
| outputs/tables/t090_group_coverage.csv | S | P |
| outputs/tables/t090_input_schema.csv | S | P |
| outputs/tables/t090_integrity.csv | S | P |
| outputs/tables/t090_interest_source_check.csv | S | P |
| outputs/tables/t090_manual_source_census.csv | S | P |
| outputs/tables/t090_methods.md | S | P |
| outputs/tables/t090_peer_thresholds.csv | S | P |
| outputs/tables/t090_primary_table.md | S | P |
| outputs/tables/t090_prior_run_backup.json | S | P |
| outputs/tables/t090_processed_dates.csv | S | P |
| outputs/tables/t090_profit_missingness.csv | S | P |
| outputs/tables/t090_protected_before.json | S | P |
| outputs/tables/t090_stop_checks.csv | S | P |
| outputs/tables/t090_t029_reproduction.csv | S | P |
| outputs/tables/t090_validation.csv | S | P |
| outputs/tables/t090_validation_links.csv | S | P |
| outputs/tables/t090_validation_table.md | S | P |
| outputs/tables/t090_verification.json | S | P |
| data/raw/manual/ownership_manual_coding.csv | Provenance unclear: source cells cite AI consensus / agent lookup; authorized inputs lack complete public primary-source evidence proving all classifications contain no Wind values. T015 defines a separate manual input, but no unverified public-source assertion is made. | T015 manual source; code/01_clean.R:771-790 imports and merges it |


## T084 additional exclusions and redactions

- All Wind extracts, Wind-bearing firm-level files, original/extended panels and unverifiable
  ownership coding remain withheld. Process narrative numbers are conservatively redacted,
  even when some are public aggregates. Firm lines, fenced excerpts and licensed ownership
  strings are withheld; exact file/line/rule handling is in validation/T084_REDACTIONS.csv.
- At the T084 snapshot, T078–T081 and later research code and results were outside the payload. T098 later added permitted aggregates and inspection copies of the code. T082 execution
  diagnostics are withheld from research outputs; its accepted code/docs and process reports
  are supplied. Every output exclusion is in OUTPUT_INVENTORY.csv.
- Third-party copyrighted PDFs (literature, lecture notes, weekly readings, syllabus, annual
  reports and announcements) are not payload. Checksums and recorded source URLs replace
  files in process/THIRD_PARTY_DOCUMENTS.csv. Missing URLs are marked, never invented.
- Daten/.venv, environments/caches, .DS_Store, state/terminal.log, raw worker/reviewer .log
  transcripts, chat exports, review/external/ and all other students' materials are withheld.
  External referee authorship is unresolved; nothing there was opened or copied.
- Vault .obsidian workspaces and opaque archive bundles are excluded in process/EXCLUDED.csv.
  Text notes/backups and canvas are included with logged redactions.
- Private local paths, emails, credential literals, restricted course links and passcodes
  are redacted. Historical event-log dates and governance program constants are preserved.
- Existing .git metadata is outside the payload and untouched; author identity in commits
  is not certified anonymous. No commit/push was performed.

## T098 withheld inputs and firm-level outputs

- Wind raw data and firm or firm-year tables containing Wind balance-sheet values, including those produced by T079, T080, T088, T090 and T095, remain withheld.
- T077 analysis panels, membership and firm-level bootstrap draws, and other firm-level bootstrap draws, are withheld.
- Audit tar archives and execution logs with local paths are withheld.
- Contract-trace and inflow scripts are inspection copies with firm identifiers removed and an explicit stop; their original source and required restricted inputs are withheld. Their aggregate coverage and regression results are provided.
- Public provider data may still have separate terms.

T098 Table 5: `t047_coding.csv` and `t047_attribution_totals.csv` remain withheld because they contain firm-specific records. The published `t098_table5_aggregates.csv` extracts only the table aggregates; `t046_cash_backing_all.csv` supplies the aggregate gross-capital ratios.
