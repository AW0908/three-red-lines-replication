# Inspection copy, requires withheld identifiers; firm identifiers removed; withheld inputs required.
stop("Inspection only: identifiers redacted and required inputs withheld")
#!/usr/bin/env Rscript
# T079, local company-document audit. Run from replication/.
options(stringsAsFactors=FALSE,scipen=999,digits=17)
stopifnot(any(grepl('^status: (APPROVED|REWORK|EXECUTED|CANDIDATE|PASS|DELIVERED)$',readLines('../tasks/T079.md'))))
stopifnot(requireNamespace('digest',quietly=TRUE))
audit<-'outputs/audit/T079';dir.create(audit,recursive=TRUE,showWarnings=FALSE)
rd<-function(p)read.csv(p,check.names=FALSE)
wr<-function(x,n)write.csv(x,paste0('outputs/tables/t079_',n,'.csv'),row.names=FALSE,na='NA',eol='\n')
sha<-function(p)digest::digest(file=p,algo='sha256')
# Freeze protected files before any extraction or coding.
guardfile<-paste0(audit,'/protected_baseline.csv')
if(!file.exists(guardfile)){
 paths<-sort(unique(unlist(lapply(c('data','outputs','code','../Daten','../proposal','../presentation','../public_release','../state','../protocols'),list.files,recursive=TRUE,full.names=TRUE,all.files=TRUE))))
 paths<-paths[!dir.exists(paths)&!grepl('(^|/)t079_|outputs/audit/T079/|code/28_contract_trace[.]R$',paths)]
 base<-data.frame(path=paths,sha256=vapply(paths,sha,character(1)))
 write.csv(base,guardfile,row.names=FALSE)
}
guard<-rd(guardfile)
checkguard<-function(){
 now<-vapply(guard$path,function(p)if(file.exists(p))sha(p) else NA_character_,character(1))
 unchanged<-!is.na(now)&unname(now)==guard$sha256
 exceptions<-rep('',nrow(guard));blockers<-character()
 stopifnot(sha(paste0(audit,'/guard_exceptions_rework1.csv'))=='d6ef94707da787d8b6694b2f9f91108e5c4c5f3dc7c5028d2bf62a74bed6d38e')
 proof<-rd(paste0(audit,'/guard_exceptions_rework1.csv'))
 historical<-rd(paste0(audit,'/rework1_backup/outputs/tables/t079_historical_differences.csv'))
 stopifnot(!anyDuplicated(proof$path),setequal(proof$path,historical$path),
  all(proof$sha256_before==historical$sha256_before[match(proof$path,historical$path)]),
  identical(proof$sha256_after,historical$sha256_after[match(proof$path,historical$path)]),
  all(nzchar(proof$origin)),all(proof$path%in%guard$path))
 for(i in which(!unchanged)){
  q<-proof[proof$path==guard$path[i],,drop=FALSE]
  if(nrow(q)!=1L || q$sha256_before!=guard$sha256[i] || (is.na(now[i]) && !is.na(q$sha256_after))){
   blockers<-c(blockers,guard$path[i]);exceptions[i]<-'BLOCKED: unlisted, missing, or baseline mismatch';next
  }
  non<-grepl('^(\\.\\./presentation/|\\.\\./state/)',guard$path[i]) || grepl('/\\.DS_Store$',guard$path[i])
  if(non && q$rule=='non-analytical path; no analysis input') exceptions[i]<-paste('non-analytical path; no analysis input:',q$origin)
  else if(!non && q$rule=='analytical exact sha256_after required' && now[i]==q$sha256_after) exceptions[i]<-paste('analytical historical hash matched:',q$origin)
  else {blockers<-c(blockers,guard$path[i]);exceptions[i]<-'BLOCKED: analytical current hash differs from documented historical hash or invalid rule'}
 }
 wr(data.frame(path=guard$path,sha256_before=guard$sha256,sha256_after=unname(now),unchanged=unchanged,exception=exceptions),'protected_files')
 wr(data.frame(path=guard$path[!unchanged],sha256_before=guard$sha256[!unchanged],sha256_after=unname(now[!unchanged]),exception=exceptions[!unchanged]),'historical_differences')
 cat('T079 protected hashes:',sum(unchanged),'unchanged;',sum(!unchanged),'historical differences;',length(blockers),'blocking differences.\n')
 if(length(blockers))stop(sprintf('Historical integrity BLOCKED: %d changes/missing files; see t079_historical_differences.csv. Original baseline retained.',length(blockers)),call.=FALSE)
}
fy<-rd('outputs/tables/t046_firm_years.csv');cross<-rd('../state/handcollect/crossers_post.csv')
stopifnot(!anyDuplicated(fy[c('firm_id','year')]),length(unique(cross$firm_id))==31L)
candidate<-fy[fy$firm_id%in%cross$firm_id&fy$year%in%2020:2021,]
stopifnot(nrow(candidate)==62L)
finite_delta<-is.finite(candidate$mi0)&is.finite(candidate$mi1)&is.finite(candidate$delta_mi)
stopifnot(all(abs(candidate$delta_mi[finite_delta]-(candidate$mi1[finite_delta]-candidate$mi0[finite_delta]))<.01))
candidate<-candidate[order(candidate$firm_id,candidate$year),]
reason<-function(q){z<-c(if(!all(is.finite(c(q$mi0,q$mi1,q$delta_mi))))'missing MI endpoint',if(is.finite(q$delta_mi)&&q$delta_mi<=0)'nonpositive MI change',if(is.na(q$resolved_currency0)||is.na(q$resolved_currency1)||q$resolved_currency0!='RMB'||q$resolved_currency1!='RMB')'currency not verified RMB at both endpoints',if(is.na(q$report_date0)||is.na(q$report_date1)||q$report_date0!=paste0(q$year-1,'-12-31')||q$report_date1!=paste0(q$year,'-12-31'))'not actual December endpoints');if(length(z))paste(z,collapse='; ') else 'eligible'}
candidate$selection_reason<-vapply(seq_len(nrow(candidate)),function(i)reason(candidate[i,]),character(1))
candidate$selection_eligible<-candidate$selection_reason=='eligible'
eligible<-candidate[candidate$selection_eligible,]
stopifnot(nrow(eligible)>0L,all(is.finite(eligible$delta_mi)),all(eligible$delta_mi>0))
D<-sum(eligible$delta_mi);eligible<-eligible[order(-eligible$delta_mi,eligible$firm_id,eligible$year),]
eligible$rank<-seq_len(nrow(eligible));eligible$cumulative_mi<-cumsum(eligible$delta_mi);eligible$cumulative_share<-eligible$cumulative_mi/D
k<-which(eligible$cumulative_share>=.5)[1];eligible$selected<-eligible$rank<=k
selected<-eligible[eligible$selected,];stopifnot(sum(selected$delta_mi)/D>=.5,if(k>1)sum(selected$delta_mi[-k])/D<.5 else TRUE)
selection_path<-'data/processed/t079_selection.csv';candidate_path<-'data/processed/t079_candidates.csv'
if(!file.exists(selection_path)){
 write.csv(candidate,candidate_path,row.names=FALSE,na='NA');write.csv(eligible,selection_path,row.names=FALSE,na='NA')
 write.csv(data.frame(path=c('outputs/tables/t046_firm_years.csv','../state/handcollect/crossers_post.csv',candidate_path,selection_path),sha256=vapply(c('outputs/tables/t046_firm_years.csv','../state/handcollect/crossers_post.csv',candidate_path,selection_path),sha,character(1))),paste0(audit,'/selection_freeze.csv'),row.names=FALSE)
}else{
 tmp_selection<-tempfile(tmpdir=audit,fileext='.csv');write.csv(eligible,tmp_selection,row.names=FALSE,na='NA');stopifnot(sha(tmp_selection)==sha(selection_path));unlink(tmp_selection)
 freeze<-rd(paste0(audit,'/selection_freeze.csv'));stopifnot(all(vapply(freeze$path,sha,character(1))==freeze$sha256))
}
wr(eligible,'selection');wr(candidate,'candidate_coverage')
registry<-rd('data/raw/manual/handcollect/registry_todo.csv')
selection_summary<-data.frame(eligible_firm_years=nrow(eligible),eligible_firms=length(unique(eligible$firm_id)),denominator_positive_mi_rmb=D,selected_firm_years=nrow(selected),selected_firms=length(unique(selected$firm_id)),selected_positive_mi_rmb=sum(selected$delta_mi),selection_coverage=sum(selected$delta_mi)/D,excluded_firm_years=sum(!candidate$selection_eligible),selected_registry_firms=sum(unique(selected$firm_id)%in%registry$firm_id),legacy_registry_rows=nrow(registry),legacy_registry_firms=length(unique(registry$firm_id)))
wr(selection_summary,'selection_summary')
wr(do.call(rbind,lapply(seq_len(nrow(selected)),function(i){q<-selected[i,];data.frame(firm_id=q$firm_id,year=q$year,rank=q$rank,delta_mi=q$delta_mi,cumulative_share=q$cumulative_share,legacy_registry_firm_rows=sum(registry$firm_id==q$firm_id),legacy_registry_same_year_rows=sum(registry$firm_id==q$firm_id&registry$report==paste0('FY',q$year)),note='registry identity is a search aid, not historical ownership/payment/terms verification')})),'registry_overlap')
print(selected[c('rank','firm_id','year','delta_mi','capital_from_nci','cumulative_share')],row.names=FALSE)
if('--freeze'%in%commandArgs(TRUE)){checkguard();cat('T079 selection frozen before new contract search.\n');quit(status=0)}

# Manual extraction is a frozen input; this command never regenerates it.
ledger_freeze<-rd(paste0(audit,'/hand_ledger_freeze.csv'))
stopifnot(all(vapply(ledger_freeze$path,sha,character(1))==ledger_freeze$sha256))
evidence<-rd('data/processed/t079_evidence.csv');cases<-rd('data/processed/t079_case_assessments.csv')
bridge<-rd('data/processed/t079_subsidiary_bridge.csv');stock<-rd('data/processed/t079_stock_transactions.csv')
terms<-rd('data/processed/t079_terms.csv');payments<-rd('data/processed/t079_payments.csv')
queue<-rd('data/processed/t079_retrieval_queue.csv');reconcile<-rd('data/processed/t079_reconciliation.csv')
claims<-rd('data/processed/t079_claims_pending.csv');inventory<-rd(paste0(audit,'/document_inventory.csv'))
search<-rd(paste0(audit,'/search_log.csv'))
# Separate, frozen worker amendments preserve every earlier hand-extraction byte.
worker_freeze<-rd(paste0(audit,'/worker_20261115/supplement_freeze.csv'))
stopifnot(all(vapply(worker_freeze$path,sha,character(1))==worker_freeze$sha256))
evidence<-rbind(evidence,rd('data/processed/t079_worker_evidence.csv'))
claims<-rbind(claims,rd('data/processed/t079_worker_claims.csv'))
amendments<-rd('data/processed/t079_worker_amendments.csv')
for(i in seq_len(nrow(amendments))){
 a<-amendments[i,];j<-match(a$record_id,if(a$ledger=='terms')terms$term_id else cases$case_id)
 stopifnot(!is.na(j))
 if(a$ledger=='terms'){
  stopifnot(as.character(terms[j,a$field])==a$old_value);terms[j,a$field]<-a$new_value
 }else{
  stopifnot(as.character(cases[j,a$field])==a$old_value);cases[j,a$field]<-a$new_value
 }
}
# Separately frozen corrections preserve the original amendment ledger byte-for-byte.
r1path<-'data/processed/t079_rework1_amendments.csv'
stopifnot(sha(r1path)=='ab2b3f3909ef8f9e9f767a523d4f89e44389ed79b68441cb29fc923454f388f5')
r1<-rd(r1path);amendments$superseded_by<-''
for(i in seq_len(nrow(r1))){
 x<-r1[i,];old<-match(x$supersedes,amendments$amendment_id);stopifnot(!is.na(old))
 amendments$superseded_by[old]<-x$amendment_id
 if(x$field=='reason' && x$record_id=='T079-T-HC2020' && x$supersedes=='T079-W-A005') next
 ledger<-if(x$ledger=='terms')terms else cases
 idx<-match(x$record_id,if(x$ledger=='terms')ledger$term_id else ledger$case_id)
 stopifnot(!is.na(idx),as.character(ledger[idx,x$field])==x$old_value)
 if(x$ledger=='terms')terms[idx,x$field]<-x$new_value else cases[idx,x$field]<-x$new_value
}
wr(r1,'rework1_amendments')
reconcile<-rbind(reconcile,rd('data/processed/t079_worker_reconciliation.csv'))
queue<-rbind(queue,rd('data/processed/t079_worker_retrieval.csv'))
wr(rd('data/processed/t079_worker_endpoint_gaps.csv'),'endpoint_gaps')
wr(amendments,'worker_amendments')
stopifnot(!anyDuplicated(evidence$evidence_id),!anyDuplicated(terms$term_id),!anyDuplicated(payments$payment_id),
 !anyDuplicated(cases[c('firm_id','year')]),all(evidence$PI_verification=='pending'),all(claims$PI_verification=='pending'),
 setequal(paste(cases$firm_id,cases$year),paste(selected$firm_id,selected$year)))
matched<-match(cases$case_id,paste0(selected$firm_id,':',selected$year))
stopifnot(all(abs(cases$delta_mi_rmb-selected$delta_mi[matched])<.01),all(abs(cases$capital_from_nci_rmb-selected$capital_from_nci[matched])<.01))
# Excluded currencies retain their original amounts and explicit missingness.
excluded<-candidate[!candidate$selection_eligible,]
excluded$amount_currency_note<-ifelse(!is.na(excluded$resolved_currency0)&!is.na(excluded$resolved_currency1)&excluded$resolved_currency0==excluded$resolved_currency1,paste('original',excluded$resolved_currency0,'amount; excluded from D'),'unverified or inconsistent currencies; do not pool amounts')
wr(excluded,'excluded_amounts')
norm<-function(x)gsub('\\s+','',x,perl=TRUE)
sourcechecks<-lapply(seq_len(nrow(evidence)),function(i){
 q<-evidence[i,];p<-paste0('../',q$file)
 extracted<-system2('pdftotext',c('-f',q$physical_page,'-l',q$physical_page,'-layout',shQuote(p),'-'),stdout=TRUE,stderr=FALSE)
 text<-paste(extracted,collapse='\n')
 token_ok<-is.na(q$printed_token)||!nzchar(q$printed_token)||grepl(norm(q$printed_token),norm(text),fixed=TRUE)
 unit_error<-if(is.finite(q$value)&&is.finite(q$unit_multiplier))abs(as.numeric(gsub(',','',q$printed_token,fixed=TRUE))*q$unit_multiplier-q$value) else 0
 data.frame(evidence_id=q$evidence_id,file=q$file,physical_page=q$physical_page,sha256_ok=sha(p)==q$sha256,
  page_excerpt_ok=identical(norm(text),norm(q$excerpt)),printed_token_ok=token_ok,unit_error_rmb=unit_error,
  unit_ok=unit_error<=max(1,abs(ifelse(is.finite(q$value),q$value,0)))*1e-10,PI_verification=q$PI_verification)
})
sourcechecks<-do.call(rbind,sourcechecks)
stopifnot(all(sourcechecks$sha256_ok),all(sourcechecks$page_excerpt_ok),all(sourcechecks$printed_token_ok),all(sourcechecks$unit_ok))
wr(sourcechecks,'source_checks')
# Reproduce the reviewed T044 rubric from explicit source-backed feature fields.
features<-c('investor_put','mandatory_buyback_redemption','fixed_guaranteed_return','issuer_shortfall_makeup','preset_exit_not_project_value','own_group','issuer_call','preferred_dividends','profit_target','market_value_exit','substantial_minority_loans','unrelated_prorata','issuer_call_preset_price')
hfeatures<-features[c(7:11,13)]
checks<-list()
for(i in seq_len(nrow(terms))){
 r<-terms[i,];stopifnot(all(unlist(r[features])%in%c('yes','no','not stated')))
 und<-ifelse(is.na(r$undecided_feature),'',r$undecided_feature)
 d<-any(unlist(r[features[1:5]])=='yes');h<-any(unlist(r[hfeatures])=='yes')
 cat<-if(d)'D' else if(und%in%features[1:5])'U' else if(r$own_group=='yes')'G' else if(und=='own_group')'U' else if(h)'H' else if(und%in%hfeatures)'U' else if(r$unrelated_prorata=='yes'&&r$own_group=='no')'E' else 'U'
 subtype<-if(cat=='D')if(any(unlist(r[c('fixed_guaranteed_return','issuer_shortfall_makeup','preset_exit_not_project_value')])=='yes'))'D1' else if(r$market_value_exit=='yes')'D2' else 'D-unspecified' else ''
 ids<-strsplit(r$source_evidence_ids,';',fixed=TRUE)[[1]]
 pass<-cat==r$category&&subtype==ifelse(is.na(r$debt_subtype),'',r$debt_subtype)&&all(ids%in%evidence$evidence_id)
 checks[[i]]<-data.frame(term_id=r$term_id,category_from_features=cat,debt_subtype_from_features=subtype,pass=pass)
}
checks<-do.call(rbind,checks);stopifnot(all(checks$pass));wr(checks,'rubric_checks')
stopifnot(all(payments$link_status%in%c('confirmed','candidate','unresolved')))
confirmed<-payments[payments$link_status=='confirmed',]
# No observed amount is silently promoted from commitment, share price or stock.
if(nrow(confirmed)){
 stopifnot(all(is.finite(confirmed$actual_paid_rmb)),all(confirmed$actual_paid_rmb>=0),
  all(confirmed$recipient_identified),all(confirmed$year_of_payment_confirmed),all(confirmed$perimeter_confirmed),
  !anyDuplicated(confirmed$duplicate_group_id),all(confirmed$term_id%in%terms$term_id))
}
case_summary<-cases
case_summary$confirmed_paid_rmb<-vapply(cases$case_id,function(k)sum(confirmed$actual_paid_rmb[confirmed$case_id==k]),numeric(1))
case_summary$classifiable_paid_rmb<-vapply(cases$case_id,function(k){z<-confirmed[confirmed$case_id==k,];if(!nrow(z))return(0);c<-terms$category[match(z$term_id,terms$term_id)];sum(z$actual_paid_rmb[c%in%c('D','G','H','E')])},numeric(1))
case_summary$observed_denominator<-is.finite(cases$capital_from_nci_rmb)
case_summary$payment_coverage<-ifelse(case_summary$observed_denominator,case_summary$confirmed_paid_rmb/case_summary$capital_from_nci_rmb,NA_real_)
case_summary$classifiable_coverage<-ifelse(case_summary$observed_denominator,case_summary$classifiable_paid_rmb/case_summary$capital_from_nci_rmb,NA_real_)
stopifnot(all(case_summary$confirmed_paid_rmb[case_summary$observed_denominator]<=case_summary$capital_from_nci_rmb[case_summary$observed_denominator]+.01),all(case_summary$classifiable_paid_rmb<=case_summary$confirmed_paid_rmb))
# Independently check accounting identities and reconstruction of selected-prefix coverage.
case_summary$accounting_error_rmb<-with(case_summary,delta_mi_rmb-profit_nci_rmb+dividends_to_nci_rmb-capital_from_nci_rmb-residual_rmb)
stopifnot(all(abs(case_summary$accounting_error_rmb[is.finite(case_summary$accounting_error_rmb)])<.01))
D2<-sum(candidate$mi1[candidate$selection_eligible]-candidate$mi0[candidate$selection_eligible])
selection_error<-abs(D2-D);stopifnot(selection_error<.01)
observed<-case_summary[case_summary$observed_denominator,]
coverage<-data.frame(selection_denominator_rmb=D,selected_mi_growth_rmb=sum(selected$delta_mi),selection_coverage=sum(selected$delta_mi)/D,
 selected_firm_years=nrow(cases),receipt_denominator_firm_years=nrow(observed),missing_receipt_denominator_firm_years=sum(!case_summary$observed_denominator),
 observed_capital_denominator_rmb=sum(observed$capital_from_nci_rmb),confirmed_paid_numerator_rmb=sum(observed$confirmed_paid_rmb),
 classified_paid_numerator_rmb=sum(observed$classifiable_paid_rmb),payment_coverage=sum(observed$confirmed_paid_rmb)/sum(observed$capital_from_nci_rmb),
 classified_coverage=sum(observed$classifiable_paid_rmb)/sum(observed$capital_from_nci_rmb))
# Quantify stock-disclosure gaps without allocating them to financing categories.
bucket<-bridge[bridge$firm_id=='[FIRM_IDENTIFIER_WITHHELD]'&bridge$year==2021&grepl('Individually immaterial',bridge$subsidiary),]
cifi_case<-cases[cases$firm_id=='[FIRM_IDENTIFIER_WITHHELD]'&cases$year==2021,]
cifi_change<-bucket$mi_closing_rmb-bucket$mi_opening_rmb
stock_diagnostics<-data.frame(metric=c('CIFI_immaterial_bucket_change_rmb','CIFI_immaterial_bucket_share_of_total_delta','Haichuan_named_stock_change_2020_to_2021_rmb'),
 value=c(cifi_change,cifi_change/cifi_case$delta_mi_rmb,
 bridge$mi_closing_rmb[bridge$firm_id=='[FIRM_IDENTIFIER_WITHHELD]'&bridge$year==2021&bridge$subsidiary=='[ENTITY_WITHHELD]']-
 bridge$mi_closing_rmb[bridge$firm_id=='[FIRM_IDENTIFIER_WITHHELD]'&bridge$year==2020&bridge$subsidiary=='[ENTITY_WITHHELD]']),interpretation=c('stock bucket, not paid financing','stock disclosure concentration, not hidden debt','stock change can exceed the listed group change; not a cash payment'))
wr(case_summary,'case_summary');wr(coverage,'coverage');wr(stock_diagnostics,'stock_diagnostics')
category_amounts<-do.call(rbind,lapply(c('D1','D2','D-unspecified','G','H','E','U'),function(bucket){
 ts<-ifelse(terms$category=='D',terms$debt_subtype,terms$category)
 ids<-terms$term_id[ts==bucket];z<-confirmed[confirmed$term_id%in%ids,]
 data.frame(category=bucket,disclosed_term_records=sum(ts==bucket),confirmed_receipts=nrow(z),confirmed_paid_rmb=sum(z$actual_paid_rmb),observed_receipt_denominator_rmb=coverage$observed_capital_denominator_rmb)
}))
stopifnot(sum(category_amounts$confirmed_paid_rmb)<=coverage$observed_capital_denominator_rmb+.01)
wr(category_amounts,'category_amounts')
term_completeness<-terms[c('term_id','category','debt_subtype','effective_date','document_date','transaction_state','PI_verification')]
term_completeness$document_date_iso<-vapply(as.character(terms$document_date),function(x){
 if(grepl('^[0-9]{13}$',x))return(as.character(as.Date(as.POSIXct(as.numeric(x)/1000,origin='1970-01-01',tz='UTC'))))
 if(grepl('^[0-9]{2}/[0-9]{2}/[0-9]{4}',x))return(as.character(as.Date(substr(x,1,10),format='%d/%m/%Y')))
 x
},character(1))
term_completeness$risk_terms_complete<-FALSE
term_completeness$meaning<-ifelse(terms$category=='G','Related-party/group identity supports the inherited G code; full risk-bearing terms and actual settlement are not established',ifelse(terms$category=='D','Disclosed investor exit at market value supports D2; no fixed-price/return D1 inference; payment unconfirmed','Risk-bearing terms or recipient/settlement unresolved'))
wr(term_completeness,'term_completeness')
# Every affirmative/negative feature points to original excerpts, rather than identity alone.
feature_sources<-do.call(rbind,lapply(seq_len(nrow(terms)),function(i){
 t<-terms[i,];ff<-features[unlist(t[features])!='not stated']
 if(!length(ff))return(NULL)
 do.call(rbind,lapply(ff,function(f){
  ids<-strsplit(t$source_evidence_ids,';',fixed=TRUE)[[1]]
  do.call(rbind,lapply(ids,function(id){
   e<-evidence[match(id,evidence$evidence_id),]
   data.frame(term_id=t$term_id,feature=f,value=t[[f]],evidence_id=id,file=e$file,sha256=e$sha256,physical_page=e$physical_page,printed_page=e$printed_page,effective_date=t$effective_date,document_date=t$document_date,obligor=if(t$category=='D')'上海铧福创盛置业有限公司 (party A); buyback on disclosed conditions, not a parent guarantee' else 'Not a guarantee/put obligor; see named issuer/recipient and source excerpt',beneficiary=t$partner,excerpt=e$excerpt,PI_verification='pending')
  }))
 }))
}))
wr(feature_sources,'feature_sources')
wr(bridge,'subsidiary_bridge');wr(terms,'terms');wr(payments,'payments');wr(queue,'retrieval_queue');wr(reconcile,'reconciliation');wr(claims,'claims_pending')
# All cases retain explicit source-search coverage, including no usable payment identification.
case_search<-do.call(rbind,lapply(seq_len(nrow(cases)),function(i){q<-cases[i,];z<-inventory[inventory$firm_id==q$firm_id,];data.frame(case_id=q$case_id,firm_id=q$firm_id,year=q$year,
 document_file_entries=nrow(z),unique_pdf_hashes=length(unique(z$sha256)),extracted_entries=sum(z$status=='text extracted'),
 keyword_groups=length(unique(search$keyword_group[search$firm_id==q$firm_id])),search_scope='full selected calendar year plus prior agreements and subsequent reports; no new downloads',
 assessment='machine full-text search plus focused manual review of cited pages; not proof of exhaustive disclosure',PI_verification='pending')}))
wr(case_search,'case_search_coverage')
validation<-data.frame(check=c('minimal_prefix_coverage','selection_denominator_independent','source_pages_tokens_units','rubric_reconstruction','accounting_identity_observed','no_unconfirmed_cash_attribution','no_favourable_case_substitution'),pass=c(sum(selected$delta_mi)/D>=.5&&(k==1||sum(selected$delta_mi[-k])/D<.5),selection_error<.01,all(sourcechecks$sha256_ok&sourcechecks$page_excerpt_ok&sourcechecks$printed_token_ok&sourcechecks$unit_ok),all(checks$pass),all(abs(case_summary$accounting_error_rmb[is.finite(case_summary$accounting_error_rmb)])<.01),all(is.na(payments$actual_paid_rmb[payments$link_status!='confirmed'])),setequal(cases$case_id,paste0(selected$firm_id,':',selected$year))))
stopifnot(all(validation$pass));wr(validation,'validation')
# Compact English case memo is generated from frozen assessments and saved sources.
lines<-c('# T079: local contract tracing of the largest minority-interest increases','',
 'Outcome-informed descriptive case audit. All new factual claims are pending PI meaning/number verification; independent review is separate.',
 sprintf('Selection covers %.2f%% of the defined positive RMB MI growth (%.3f / %.3f billion RMB), across %d firm-years and %d firms.',100*coverage$selection_coverage,coverage$selected_mi_growth_rmb/1e9,D/1e9,nrow(cases),length(unique(cases$firm_id))),
 sprintf('Observed annual minority-capital denominator: RMB %.3f billion in %d/%d selected firm-years. Confirmed transaction-level paid-in amounts: RMB %.3f billion. Contract-classified paid-in amounts: RMB %.3f billion.',coverage$observed_capital_denominator_rmb/1e9,nrow(observed),nrow(cases),coverage$confirmed_paid_numerator_rmb/1e9,coverage$classified_paid_numerator_rmb/1e9),
 'Zero traced payments means zero confirmed linkage in these local sources; it does not mean zero capital, zero debt-like equity or zero risk sharing. Commitments, disposal consideration and registered capital never enter the paid-in numerator.','')
for(i in seq_len(nrow(case_summary))){q<-case_summary[i,];lines<-c(lines,paste0('## ',q$case_id),sprintf('MI growth RMB %.3f billion; observed minority cash RMB %.3f billion; source %s.',q$delta_mi_rmb/1e9,q$capital_from_nci_rmb/1e9,q$capital_evidence_id),q$assessment,'')}
lines<-c(lines,'## Scope and interpretation','The 50% target is selection coverage, not contract classification. The existing 53 registry rows cover nine firms; only two of the selected five firms overlap that list. Current registered capital is not a historic cash receipt. The Seazen holding-company layer can overlap another listed entity; sums across issuer reports are not an unduplicated economic-group capital total.','',
 'The retrieval queue targets missing capital-call settlement, exact ownership/recipient chains, investment-return adjustments, Huajing risk allocation and missing original 2019 subsidiary disclosures. The earlier Huajing E interpretation is explicitly superseded by U; the contribution proportions alone do not satisfy the inherited risk-sharing rule. Original hand ledgers and their freezes remain unchanged.',
 'Historical integrity is checked against the retained 13 Nov baseline and the documented Rework 1 exceptions. Consult t079_historical_differences.csv and the execution log for the guard outcome; independent review and PI approval remain separate.')
writeLines(lines,paste0(audit,'/case_memo.md'))
cat('T079 source/rubric/accounting/selection checks PASS\n')
cat('T079 selected',nrow(selected),'firm-years;',100*coverage$selection_coverage,'% of observable growth\n')
cat('T079 observed minority cash RMB',coverage$observed_capital_denominator_rmb,'; confirmed linked',coverage$confirmed_paid_numerator_rmb,'; classified',coverage$classified_paid_numerator_rmb,'\n')
cat('T079 pending evidence claims',nrow(claims),'; retrieval questions',nrow(queue),'; protected files checked',nrow(guard),'(see explicit live-log exception)\n')
checkguard()

