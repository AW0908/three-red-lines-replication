# Inspection copy, requires withheld identifiers; firm identifiers removed; withheld inputs required.
stop("Inspection only: identifiers redacted and required inputs withheld")
# T088: offline construction and fixed outcome-informed reduced forms.
# Run from replication/: Rscript code/30_mi_inflow.R
# No downloads, package installation, input edits, or sample substitutions.
suppressPackageStartupMessages({library(dplyr); library(jsonlite); library(digest)
  library(sandwich); library(ggplot2)})
options(stringsAsFactors=FALSE, warn=1)
SEED <- 20261115L
set.seed(SEED)
vdir <- '../tasks/T088_validation'
dir.create(vdir, showWarnings=FALSE)
tab <- function(x, name) write.csv(x, paste0('outputs/tables/t088_',name,'.csv'), row.names=FALSE, na='')
read <- function(p) read.csv(p, check.names=FALSE, na.strings=c('', 'NA'))
period <- function(date) ifelse(date<'2017-01-01','outside_2016H2',
  ifelse(date=='2020-06-30','transition_2020H1',ifelse(date<'2020-01-01','pre','post')))
safe <- function(x,d) ifelse(is.finite(d)&d>0,100*x/d,NA_real_)
mean_na <- function(x) if(all(is.na(x))) NA_real_ else mean(x,na.rm=TRUE)
hash <- function(p) digest(file=p,algo='sha256',serialize=FALSE)
panel_path <- 'data/processed/panel_firm_halfyear.csv'
p <- read(panel_path) %>% filter(sample_main) %>% arrange(firm_id,date)
stopifnot(!anyDuplicated(p[c('firm_id','date')]))
runs <- list.dirs('data/raw/cashflow',recursive=FALSE,full.names=TRUE)
if(length(runs)!=1L) stop('STOP: expected one PI download run; explicit run decision needed.')
run <- runs[1]
meta <- fromJSON(file.path(run,'metadata.json'))
stopifnot(meta$panel_sha256==hash(panel_path))
manifest <- readLines(file.path(run,'SHA256SUMS'))
rawhash <- data.frame(file=sub('^[a-f0-9]+  ','',manifest), expected=substr(manifest,1,64))
rawhash$actual <- vapply(file.path(run,rawhash$file),hash,'')
rawhash$match <- rawhash$actual==rawhash$expected
tab(rawhash,'raw_hashes'); stopifnot(all(rawhash$match))
inputs <- c(panel_path,'../tasks/T088.md','../state/identification_design_2026-11-13.md',
  list.files('../state/probe_cashflow',full.names=TRUE),
  'outputs/tables/t046_firm_years.csv','outputs/tables/t047_magnitude.csv')
before <- vapply(inputs,hash,'')
tab(read(file.path(run,'failures.csv')),'download_failures')
tab(read(file.path(run,'coverage.csv')),'download_coverage')
firms <- p %>% distinct(firm_id,market) %>% mutate(code=ifelse(market=='A',
  sub('\\..*','',firm_id),sprintf('%05d',suppressWarnings(as.integer(sub('\\..*','',firm_id))))))
fields <- c('SUBSIDIARY_ACCEPT_INVEST','ACCEPT_INVEST_CASH','SUBSIDIARY_PAY_DIVIDEND',
            'ASSIGN_DIVIDEND_PORFIT','RECEIVE_LOAN_CASH','PAY_DEBT_CASH','ISSUE_BOND')
mapping <- data.frame(variable=c('inflow','inflow_parent','div_out','div_parent','borrow','repay','bond_separate'),
 field=fields,label=c('其中：子公司吸收少数股东投资收到的现金','吸收投资收到的现金',
 '其中：子公司支付给少数股东的股利、利润','分配股利、利润或偿付利息支付的现金',
 '取得借款收到的现金','偿还债务支付的现金','发行债券收到的现金'),
 choice=c(rep('YTD; H2 = Dec minus Jun',6),'Not added: include bonds only insofar as reported in RECEIVE_LOAN_CASH'))
tab(mapping,'field_mapping')
araw <- list(); hkraw <- list(); schema <- list()
for(i in seq_len(nrow(firms))) {
  f <- firms[i,]; file <- file.path(run,paste0('cf_',f$market,'_',f$code,'.csv'))
  if(!file.exists(file)) next
  x <- read(file); x$date <- substr(x$REPORT_DATE,1,10)
  if(f$market=='A') {
    schema[[length(schema)+1]] <- data.frame(firm_id=f$firm_id, rows=nrow(x),
      fields_present=all(fields %in% names(x)),currency=paste(unique(x$CURRENCY),collapse=';'),
      org_type=paste(unique(x$ORG_TYPE),collapse=';'))
    if(!all(fields %in% names(x))) stop('STOP: inconsistent A field schema: ',f$firm_id)
    if(any(x$SECUCODE!=f$firm_id)) stop('STOP: issuer identity mismatch')
    araw[[length(araw)+1]] <- x %>% select(date,all_of(fields)) %>% mutate(firm_id=f$firm_id, statement_present=TRUE)
  } else {
    # Preserve observed report dates; no mapping for non-December fiscal years.
    z <- x %>% filter(STD_ITEM_NAME=='吸收投资所得', date %in% meta$periods) %>%
      select(date,AMOUNT) %>% mutate(firm_id=f$firm_id)
    if(anyDuplicated(z[c('firm_id','date')])) stop('STOP: ambiguous HK candidate observations')
    hkraw[[length(hkraw)+1]] <- z
  }
}
a <- bind_rows(araw); h <- bind_rows(hkraw)
stopifnot(!anyDuplicated(a[c('firm_id','date')]))
tab(bind_rows(schema),'a_schema')
p <- p %>% group_by(firm_id) %>% mutate(astar=ta-adv,
  lag_astar=ifelse(c(NA,diff(as.Date(date))) %in% c(181,182,183,184),lag(astar),NA_real_),
  lag_mi=lag(mi), fye_exclude=any(fye_flag),year=substr(date,1,4)) %>% ungroup()
base <- p %>% filter(date=='2019-12-31') %>% transmute(firm_id,
  above=as.numeric(rl1>0.70), gap=100*pmax(0,rl1-0.70),dose_2019=n_breached,
  base_astar=astar, log_assets_2019=log(ta),soe_2019=soe_final,mi_share_2019=mi/te,
  rl1_2019=rl1,ta_2019=ta)
p <- left_join(p,base,by='firm_id') %>% mutate(period=period(date),post=as.numeric(period=='post'),
  eligible_time=period %in% c('pre','post'))
tab(p %>% distinct(firm_id,market,fye_exclude) %>% filter(fye_exclude),'fye_exclusions')
p <- left_join(p,a,by=c('firm_id','date'))
p$statement_present[is.na(p$statement_present)] <- FALSE
rules <- list(); negs <- list()
for(outcome in c('inflow','div_out')) {
  field <- if(outcome=='inflow') 'SUBSIDIARY_ACCEPT_INVEST' else 'SUBSIDIARY_PAY_DIVIDEND'
  parent <- if(outcome=='inflow') 'ACCEPT_INVEST_CASH' else 'ASSIGN_DIVIDEND_PORFIT'
  x <- p[[field]]; total <- p[[parent]]
  reason <- ifelse(!p$statement_present,'no_statement',ifelse(!is.na(x),'reported',
    ifelse(is.na(total)|total==0,'blank_parent_blank_or_zero',
    ifelse(total>0,'blank_parent_positive','blank_parent_negative'))))
  rules[[outcome]] <- data.frame(firm_id=p$firm_id,date=p$date,outcome=outcome,reason=reason) %>%
    filter(firm_id %in% firms$firm_id[firms$market=='A'])
  for(rule in c('primary','strict','zero')) {
    ytd <- x
    if(rule=='primary') ytd[reason=='blank_parent_blank_or_zero'] <- 0
    if(rule=='zero') ytd[p$statement_present & is.na(ytd)] <- 0
    temp <- data.frame(firm_id=p$firm_id,date=p$date,ytd=ytd)
    idx <- match(paste(p$firm_id,paste0(p$year,'-06-30')),paste(temp$firm_id,temp$date))
    flow <- ifelse(substr(p$date,6,10)=='06-30',ytd,ytd-temp$ytd[idx])
    p[[paste0(outcome,'_ytd_',rule)]] <- ytd
    p[[paste0(outcome,'_cash_',rule)]] <- flow
    p[[paste0(outcome,'_',rule)]] <- safe(flow,p$lag_astar)
    p[[paste0(outcome,'_',rule,'_fixed')]] <- safe(flow,p$base_astar)
  }
}
rdetail <- bind_rows(rules)
tab(rdetail,'missing_rule_detail')
tab(rdetail %>% count(outcome,reason,name='firm_halfyears'),'missing_rules')
for(rule in c('primary','strict','zero')) {
  p[[paste0('net_',rule)]] <- p[[paste0('inflow_',rule)]]-p[[paste0('div_out_',rule)]]
  p[[paste0('net_',rule,'_fixed')]] <- p[[paste0('inflow_',rule,'_fixed')]]-p[[paste0('div_out_',rule,'_fixed')]]
}
decum <- function(ytd) {
  idx <- match(paste(p$firm_id,paste0(p$year,'-06-30')),paste(p$firm_id,p$date))
  ifelse(substr(p$date,6,10)=='06-30',ytd,ytd-ytd[idx])
}
p$borrow_cash <- decum(p$RECEIVE_LOAN_CASH)
p$repay_cash <- decum(p$PAY_DEBT_CASH)
p$net_borrow <- safe(p$borrow_cash-p$repay_cash,p$lag_astar)
p$net_borrow_fixed <- safe(p$borrow_cash-p$repay_cash,p$base_astar)
p$ibd_ratio <- safe(p$ibd,p$lag_astar)
p$ibd_ratio_fixed <- safe(p$ibd,p$base_astar)
# Panel minority profit is YTD, not a half-year flow.
p$minority_profit_flow <- decum(p$ni_mi)
p$proxy_cash <- p$mi-p$lag_mi-p$minority_profit_flow
p$proxy <- safe(p$proxy_cash,p$lag_astar)
p$proxy_fixed <- safe(p$proxy_cash,p$base_astar)
# Coverage excludes absent statements: their blanks must never become zeros.
covered <- unique(a$firm_id)
cover <- p %>% group_by(market,period) %>% summarise(panel_firms=n_distinct(firm_id),panel_n=n(),
  statement_firms=n_distinct(firm_id[statement_present]),statement_n=sum(statement_present),
  outcome_firms=n_distinct(firm_id[is.finite(inflow_primary)&!fye_exclude]),
  outcome_n=sum(is.finite(inflow_primary)&!fye_exclude),.groups='drop')
tab(cover,'coverage')
counts <- p %>% filter(market=='A',eligible_time,!fye_exclude) %>% group_by(firm_id) %>%
  summarise(n_flows=sum(is.finite(inflow_primary)),n_pre=sum(is.finite(inflow_primary)&period=='pre'),
            n_post=sum(is.finite(inflow_primary)&period=='post'),.groups='drop')
tab(counts,'firm_flow_counts')
negative <- p %>% filter(market=='A',substr(date,6,10)=='12-31',inflow_cash_primary<0) %>%
  select(firm_id,date,inflow_ytd_primary,inflow_cash_primary,ACCEPT_INVEST_CASH)
ni <- match(paste(negative$firm_id,negative$date),paste(p$firm_id,p$date))
h1i <- match(paste(negative$firm_id,paste0(substr(negative$date,1,4),'-06-30')),paste(p$firm_id,p$date))
negative$name <- p$name[ni]
negative$h1_ytd_primary <- p$inflow_ytd_primary[h1i]
negative$h1_ytd_reported <- p$SUBSIDIARY_ACCEPT_INVEST[h1i]
negative$annual_ytd_reported <- p$SUBSIDIARY_ACCEPT_INVEST[ni]
negative$raw_source <- file.path(run,paste0('cf_A_',sub('\\..*','',negative$firm_id),'.csv'))
negative$source_finding <- ifelse(negative$firm_id=='[FIRM_IDENTIFIER_WITHHELD]' & negative$date=='2021-12-31',
 'Published H1 exceeds published annual YTD; both agree with download. Cause unverified.',
 ifelse(is.na(negative$annual_ytd_reported),
 'Annual sub-item blank, parent blank or zero: annual YTD imputed zero by PI rule; H1 positive. PDF cause unverified.',
 'EastMoney annual YTD below H1 YTD; annual/interim PDF comparison and cause unverified.'))
negative$pdf_evidence <- ifelse(negative$firm_id=='[FIRM_IDENTIFIER_WITHHELD]' & negative$date=='2021-12-31',
 'Daten/annual_reports_all/[FIRM_IDENTIFIER_WITHHELD]/002146.SZ_H12021.pdf:96; Daten/annual_reports_all/[FIRM_IDENTIFIER_WITHHELD]/002146.SZ_FY2021.pdf:132; t088_source_followup.csv',
 '')
tab(negative,'negative_h2')
tab(p %>% filter(market=='A',substr(date,6,10)=='12-31') %>% group_by(date) %>%
 summarise(nonmissing=sum(is.finite(inflow_cash_primary)),
 negative=sum(inflow_cash_primary<0,na.rm=TRUE),.groups='drop'),'negative_h2_by_date')
stops <- data.frame(check=c('A_firms_with_at_least_8_flows','negative_H2_flows', 'A_field_schema'),
 value=c(sum(counts$n_flows>=8),nrow(negative),sum(!bind_rows(schema)$fields_present)),
 status=c(ifelse(sum(counts$n_flows>=8)<60,'STOP','PASS'),
 'FLAG: inspect non-systematic negatives; retained unchanged','PASS'))
tab(stops,'stop_checks')
if(sum(counts$n_flows>=8)<60) stop('STOP: fewer than 60 A firms with >=8 flows')
# Negatives: isolated firm/years, not broad evidence of half-year (rather than YTD) data.
# Record every negative; never truncate, recode, or winsorize the primary outcome.
# Probe exactness uses strictly reported YTD values; zeros from the PI rule are separate.
probe <- list()
for(code in c('000002','600048','001979')) {
  z <- read(paste0('../state/probe_cashflow/cf_A_',code,'.csv'))
  z$date <- substr(z$REPORT_DATE,1,10)
  z <- z[order(z$date),]
  jy <- match(paste0(substr(z$date,1,4),'-06-30'),z$date)
  expected <- ifelse(substr(z$date,6,10)=='06-30',z$SUBSIDIARY_ACCEPT_INVEST,
    z$SUBSIDIARY_ACCEPT_INVEST-z$SUBSIDIARY_ACCEPT_INVEST[jy])
  subp <- p %>% filter(sub('\\..*','',firm_id)==code)
  got <- subp$inflow_cash_primary[match(z$date,subp$date)]
  probe[[code]] <- data.frame(code=code,date=z$date,probe_ytd=z$SUBSIDIARY_ACCEPT_INVEST,
    processed_ytd=subp$inflow_ytd_primary[match(z$date,subp$date)],
    probe_halfyear=expected,processed_halfyear=got,
    exact=(is.na(expected)&is.na(got))|(!is.na(expected)&!is.na(got)&expected==got))
}
probe <- bind_rows(probe); tab(probe,'probe_reproduction'); stopifnot(all(probe$exact))

# Offline annual-report verification; the text extracts and page numbers are kept.
py <- '../Daten/.venv/bin/python'
if(system2(py,c('-B','../tasks/T088_validation/pdf_evidence.py'))!=0) stop('PDF evidence extraction failed')
if(system2(py,c('-B','../tasks/T088_validation/source_followup.py'))!=0) stop('Source follow-up failed')
av <- read('outputs/tables/t088_annual_report_values.csv')
for(i in seq_len(nrow(av))) {
  row <- p %>% filter(firm_id==av$firm_id[i],date==paste0(av$year[i],'-12-31'))
  fld <- c(inflow='SUBSIDIARY_ACCEPT_INVEST',borrow='RECEIVE_LOAN_CASH',repay='PAY_DEBT_CASH')[[av$metric[i]]]
  av$download_ytd[i] <- row[[fld]]
}
av$relative_error <- abs(av$download_ytd-av$report_value)/abs(av$report_value)
av$match_1pct <- av$relative_error<=0.01
tab(av,'annual_report_checks')
hv <- read('outputs/tables/t088_hk_report_values.csv')
for(i in seq_len(nrow(hv))) {
  z <- h %>% filter(firm_id==hv$firm_id[i],date==hv$date[i])
  val <- if(nrow(z)==1) z$AMOUNT else NA_real_
  if(hv$comparison[i]=='H2 flow') {
    h1 <- h %>% filter(firm_id==hv$firm_id[i],date==paste0(substr(hv$date[i],1,4),'-06-30'))
    val <- if(nrow(h1)==1) val-h1$AMOUNT else NA_real_
  }
  hv$candidate_value[i] <- val
}
hv$relative_error <- abs(hv$candidate_value-hv$report_value)/abs(hv$report_value)
hv$match_5pct <- is.finite(hv$relative_error)&hv$relative_error<=0.05
hk_pass <- sum(hv$match_5pct)>=4
hv$gate_pass <- hk_pass
hv$estimation_allowed <- FALSE
hv$pi_decision <- 'Rework 1: HK descriptive only regardless of historical 4-of-5 gate; heterogeneous gross/net outcome'
hv$note <- ifelse(hv$firm_id=='[FIRM_IDENTIFIER_WITHHELD]',
 'FAIL: annual candidate = contributions minus return of capital; gross-inflow meaning differs',
 'Matches gross NCI contribution for this firm/year only; no blanket semantic validation')
tab(hv,'hk_verification')
p <- left_join(p,h %>% rename(hk_candidate_ytd=AMOUNT),by=c('firm_id','date'))
p$hk_candidate_cash <- decum(p$hk_candidate_ytd)
p$hk_candidate <- safe(p$hk_candidate_cash,p$lag_astar)
p$hk_candidate_fixed <- safe(p$hk_candidate_cash,p$base_astar)
p$pooled_inflow <- ifelse(p$market=='A',p$inflow_primary,p$hk_candidate)
p$pooled_inflow_fixed <- ifelse(p$market=='A',p$inflow_primary_fixed,p$hk_candidate_fixed)
tab(p %>% filter(market=='HK') %>% group_by(period) %>% summarise(
  candidate_firms=n_distinct(firm_id[is.finite(hk_candidate)&!fye_exclude]),
  candidate_n=sum(is.finite(hk_candidate)&!fye_exclude),gate_pass=hk_pass,.groups='drop'),'hk_candidate_coverage')

# Reconcile annual cash, not normalized half-years, with all overlapping hand-collected years.
annual <- p %>% filter(market=='A',substr(date,6,10)=='12-31') %>%
 select(firm_id,year,download_annual=SUBSIDIARY_ACCEPT_INVEST)
t46 <- read('outputs/tables/t046_firm_years.csv') %>% filter(market=='A') %>%
 transmute(source='T046',source_row=paste(firm_id,year,sep=':'),firm_id,year=as.character(year),
 hand_value=capital_from_nci,verification=capital_check)
t47 <- read('outputs/tables/t047_magnitude.csv') %>% filter(row_type=='event',grepl('SH|SZ',firm_id)) %>%
 transmute(source='T047',source_row=row_id,firm_id,year=as.character(fiscal_years),
 hand_value=capital_from_nci,verification=capital_from_nci_verification)
recon <- bind_rows(t46,t47) %>% left_join(annual,by=c('firm_id','year')) %>%
 mutate(overlap=is.finite(hand_value)&is.finite(download_annual),
 relative_error=ifelse(hand_value==0,ifelse(download_annual==0,0,Inf),abs(download_annual-hand_value)/abs(hand_value)),
 match_1pct=ifelse(overlap,relative_error<=0.01,NA))
tab(recon,'reconciliation'); tab(recon %>% filter(overlap,!match_1pct),'reconciliation_mismatches')
tab(recon %>% group_by(source) %>% summarise(overlap=sum(overlap),matches=sum(match_1pct,na.rm=TRUE),
 share_matching=sum(match_1pct,na.rm=TRUE)/sum(is.finite(hand_value)&is.finite(download_annual)),
 .groups='drop'),'reconciliation_summary')

# Sina branch is conditional on a completed PI probe. A script alone is not evidence.
sina_files <- list.files('../state/probe_sina_delisted',full.names=TRUE)
if(any(grepl('\\.(csv|json)$',sina_files))) stop('STOP: new Sina probe exists; inspect before choosing branch')
tab(data.frame(branch='EastMoney only',reason='PI Sina directory contains script only; no probe output to verify or pool'), 'sina_decision')
selection <- base %>% inner_join(firms %>% filter(market=='A'),by='firm_id') %>%
 mutate(covered=firm_id %in% covered)
tab(selection,'selection_firms')
tab(selection %>% group_by(covered) %>% summarise(firms=n(),above_share=mean(above),
 mean_rl1=mean(rl1_2019),mean_assets=mean(ta_2019),mean_log_assets=mean(log_assets_2019),
 soe_share=mean(soe_2019,na.rm=TRUE),soe_nonmissing=sum(!is.na(soe_2019)),.groups='drop'),'selection')

# OLS with explicit firm/date dummies. CR1 uses full model rank (including FEs).
# t intervals use G-1 df. All models use available observations for their named outcome.
fit <- function(data,outcome,terms='treat',fe=TRUE) {
  f <- as.formula(paste(outcome,'~',paste(c(terms,if(fe)c('factor(firm_id)','factor(date)')),collapse='+')))
  vars <- unique(c(all.vars(f),'firm_id'))
  d <- data[complete.cases(data[,vars,drop=FALSE]),]
  m <- lm(f,data=d,x=TRUE,y=TRUE,model=TRUE)
  if(anyNA(coef(m))) stop('STOP: unidentified model: ',outcome)
  X <- m$x; u <- residuals(m); g <- factor(d$firm_id); G <- nlevels(g); N <- nrow(X); k <- ncol(X)
  bread <- solve(crossprod(X)); scores <- rowsum(X*as.numeric(u),g,reorder=TRUE)
  adj <- G/(G-1)*(N-1)/(N-k)
  V <- adj*bread%*%crossprod(scores)%*%bread
  list(m=m,X=X,y=m$y,u=u,g=g,G=G,N=N,k=k,bread=bread,V=V,adj=adj,d=d)
}
extract <- function(z,term,id,outcome,sample,denom='lagged A*',wild_p=NA_real_) {
  b <- coef(z$m)[term]; se <- sqrt(z$V[term,term]); crit <- qt(.975,z$G-1)
  data.frame(id=id,outcome=outcome,sample=sample,denominator=denom,term=term,beta=unname(b),
   cluster_se=se,ci_low=b-crit*se,ci_high=b+crit*se,p_cluster=2*pt(-abs(b/se),z$G-1),
   wild_p=wild_p,N=z$N,firms=z$G,model_rank=z$k,df=z$G-1,
   status='estimated',seed=SEED,row.names=NULL)
}
wild <- function(z,term,B=9999L,draws_name='wild_draws') {
  # Restricted wild cluster bootstrap-t under H0: coefficient = 0.
  # Full FE refit for every draw; shared Rademacher weight within firm.
  set.seed(SEED); j <- match(term,colnames(z$X)); X0 <- z$X[,-j,drop=FALSE]
  q0 <- qr(X0); fitted0 <- as.numeric(qr.fitted(q0,z$y)); u0 <- as.numeric(qr.resid(q0,z$y))
  influence <- as.numeric(z$X%*%z$bread[,j]); obs <- abs(coef(z$m)[j]/sqrt(z$V[j,j]))
  tstars <- numeric(B); group <- as.integer(z$g)
  for(start in seq(1L,B,by=200L)) {
    end <- min(B,start+199L); b <- end-start+1L
    W <- matrix(sample(c(-1,1),z$G*b,replace=TRUE),z$G,b)
    U <- u0*W[group,,drop=FALSE]
    delta <- z$bread%*%crossprod(z$X,U)
    residual <- U-z$X%*%delta
    score <- rowsum(influence*residual,z$g,reorder=TRUE)
    sest <- sqrt(z$adj*colSums(score^2))
    tstars[start:end] <- delta[j,]/sest
  }
  stopifnot(all(is.finite(tstars)))
  tab(data.frame(draw=seq_len(B),t_star=tstars),draws_name)
  # Plus-one correction; two-sided equal-or-more-extreme bootstrap-t p.
  (1+sum(abs(tstars)>=obs))/(B+1)
}
est <- p %>% filter(eligible_time,!fye_exclude) %>% mutate(treat=above*post,
 gap_post=gap*post,dose_post=dose_2019*post)
A_all <- est %>% filter(market=='A')
A <- A_all %>% filter(firm_id %in% covered)
primary <- fit(A,'inflow_primary')
wp <- wild(primary,'treat')
rows <- list(extract(primary,'treat','primary','inflow_primary','A',wild_p=wp))
# PI Rework 1: omit only negative-inflow firm/half-years, retaining the main result.
# Reset seed inside wild(); save these draws separately to preserve primary draws.
no_negative <- fit(A %>% filter(is.na(inflow_cash_primary)|inflow_cash_primary>=0),'inflow_primary')
wp_no_negative <- wild(no_negative,'treat',draws_name='wild_draws_no_negative_h2')
rows[[length(rows)+1L]] <- extract(no_negative,'treat','primary_no_negative_h2',
 'inflow_primary','A',wild_p=wp_no_negative)
manual_V <- primary$V; package_V <- vcovCL(primary$m,cluster=primary$d$firm_id,type='HC1',cadjust=TRUE)
stopifnot(max(abs(manual_V-package_V))<1e-7)
tab(data.frame(check='manual_CR1_vs_sandwich_HC1',max_abs_difference=max(abs(manual_V-package_V))), 'covariance_check')
add <- function(data,y,id,term='treat',denom='lagged A*',sample='A') {
  z <- fit(data,y,term)
  rows[[length(rows)+1L]] <<- extract(z,term,id,y,sample,denom)
  invisible(z)
}
add(A,'inflow_primary','gap',term='gap_post')
for(y in c('div_out_primary','net_primary')) add(A,y,y)
for(y in c('inflow_primary','div_out_primary','net_primary')) {
  z <- A; qs <- quantile(z[[y]],c(.01,.99),na.rm=TRUE,type=7)
  z[[paste0(y,'_winsor')]] <- pmax(qs[1],pmin(qs[2],z[[y]]))
  add(z,paste0(y,'_winsor'),paste0(y,'_winsor_1_99'))
  for(rule in c('strict','zero')) add(A,sub('primary',rule,y),paste0(y,'_',rule))
}
# Denominator sensitivities for every cash/proxy/debt outcome, plus continuous gap.
for(y in c('inflow_primary','div_out_primary','net_primary','net_borrow','ibd_ratio','proxy'))
  add(A,paste0(y,'_fixed'),paste0(y,'_fixed'),denom='2019H2 A*')
add(A,'inflow_primary_fixed','gap_fixed',term='gap_post',denom='2019H2 A*')
same_firms <- unique(primary$d$firm_id)
add(A %>% filter(firm_id %in% same_firms),'proxy','proxy_same_firms')
add(A_all,'proxy','proxy_all_A')
add(A %>% filter(firm_id %in% covered),'proxy','proxy_EastMoney_covered_A')
add(A,'inflow_primary','dose',term='dose_post')
for(y in c('net_borrow','ibd_ratio')) add(A,y,y)
baseline_A <- firms$firm_id[firms$market=='A']
median_mi <- median(base$mi_share_2019[base$firm_id %in% baseline_A],na.rm=TRUE)
het <- A %>% mutate(high_mi=as.numeric(mi_share_2019>median_mi),
 high_post=high_mi*post,triple=treat*high_mi)
hetfit <- fit(het,'inflow_primary',c('treat','high_post','triple'))
rows[[length(rows)+1]] <- extract(hetfit,'triple','exploratory_heterogeneity','inflow_primary','A')
rows[[length(rows)+1]] <- extract(hetfit,'treat','heterogeneity_low_MI','inflow_primary','A')
tab(data.frame(reference='All sample_main A developers, baseline MI/equity median',median=median_mi,
 baseline_firms=sum(base$firm_id %in% baseline_A & is.finite(base$mi_share_2019)),
 estimation_firms=length(same_firms),label='exploratory; lower-order high-MI x post included'),'heterogeneity_definition')
# PI Rework 1 overrides the historical gate: no HK or pooled estimation.
results <- bind_rows(rows); tab(results,'estimates')
stopifnot(all(results$sample=='A'))
primary_display <- results %>% filter(id %in% c('primary','primary_no_negative_h2','gap','div_out_primary','net_primary',
 'inflow_primary_winsor_1_99','inflow_primary_strict','inflow_primary_zero','inflow_primary_fixed'))
display_lines <- c('# Minority capital inflows: fixed outcome-informed specification','',
 '| Specification | Beta | Cluster SE | 95% CI | Wild p | N | Firms |',
 '|---|---:|---:|---|---:|---:|---:|',
 vapply(seq_len(nrow(primary_display)),function(i) {
   r <- primary_display[i,]
   sprintf('| %s | %.3f | %.3f | [%.3f, %.3f] | %s | %d | %d |',r$id,r$beta,r$cluster_se,
     r$ci_low,r$ci_high,ifelse(is.na(r$wild_p),'',sprintf('%.4f',r$wild_p)),r$N,r$firms)
 },''),'',
 'A shares; OLS with firm and date fixed effects. Pre 2017H1-2019H2; post 2020H2-2022H2.',
 'Above = RL1 at 2019H2 strictly above 0.70. Outcomes in pp of lagged adjusted assets, except explicitly fixed 2019H2 denominator.',
 'Gap is in pp. CR1 clusters by firm and counts all FE parameters; t intervals use firms minus one degrees of freedom.',
 'Primary and no-negative-H2 robustness wild p: null-restricted cluster bootstrap-t, 9,999 Rademacher draws each, seed 20261115.',
 'Primary retains negative H2 inflows; primary_no_negative_h2 omits only those firm-half-years (PI Rework 1).',
 'HK is descriptive only; no HK or pooled estimates, regardless of the historical 4-of-5 comparison.',
 'The specification was fixed after observing a related balance-sheet proxy. All secondary estimates are in t088_estimates.csv and t088_long_difference.csv.',
 'A causal interpretation requires parallel untreated inflow trends and no differential shocks or selection. Missing-value sensitivities change observed samples.')
writeLines(display_lines,'outputs/tables/t088_primary_table.md')
tab(results %>% filter(id %in% c('primary','net_borrow','ibd_ratio','inflow_primary_fixed',
  'net_borrow_fixed','ibd_ratio_fixed')),'substitution')

# Cross-sectional mean-post minus mean-pre, with baseline log assets and SOE.
ld <- A %>% group_by(firm_id) %>% summarise(delta=mean_na(inflow_primary[post==1])-mean_na(inflow_primary[post==0]),
 above=first(above),gap=first(gap),log_assets_2019=first(log_assets_2019),soe_2019=first(soe_2019),
 n_pre=sum(is.finite(inflow_primary)&post==0),n_post=sum(is.finite(inflow_primary)&post==1),.groups='drop')
tab(ld,'long_difference_firms')
ldr <- list()
for(treat in c('above','gap')) {
  dd <- ld[complete.cases(ld[,c('delta',treat,'log_assets_2019','soe_2019')]),]
  mod <- lm(as.formula(paste('delta~',treat,'+log_assets_2019+soe_2019')),data=dd)
  vv <- vcovHC(mod,type='HC1'); b <- coef(mod)[treat]; se <- sqrt(vv[treat,treat]); df <- df.residual(mod)
  ldr[[treat]] <- data.frame(id=treat,beta=b,robust_se=se,ci_low=b-qt(.975,df)*se,ci_high=b+qt(.975,df)*se,
   p=2*pt(-abs(b/se),df),firms=nrow(dd),se_type='HC1, t(N-K)',row.names=NULL)
}
tab(bind_rows(ldr),'long_difference')

# Event study: ten date interactions; 2019H2 omitted; no transition in estimation.
dates <- sort(unique(A$date)); nonref <- setdiff(dates,'2019-12-31')
enames <- paste0('es',seq_along(nonref))
for(i in seq_along(nonref)) A[[enames[i]]] <- A$above*as.numeric(A$date==nonref[i])
es <- fit(A,'inflow_primary',enames)
esrows <- bind_rows(lapply(seq_along(nonref),function(i) {
  z <- extract(es,enames[i],'event_study','inflow_primary','A'); z$date <- nonref[i]; z
}))
tab(esrows,'event_study')
preterms <- enames[nonref<'2019-12-31']; bpre <- coef(es$m)[preterms]; Vpre <- es$V[preterms,preterms]
q <- length(preterms); Fstat <- as.numeric(t(bpre)%*%solve(Vpre,bpre))/q
tab(data.frame(test='joint pre, 2017H1-2019H1',F=Fstat,q=q,df2=es$G-1,
 p=pf(Fstat,q,es$G-1,lower.tail=FALSE),N=es$N,firms=es$G,
 interpretation='Failure to reject does not establish parallel trends'),'pretest')
plotdata <- bind_rows(esrows %>% select(date,beta,ci_low,ci_high),
 data.frame(date='2019-12-31',beta=0,ci_low=0,ci_high=0)) %>% arrange(date)
plotdata$label <- paste0(substr(plotdata$date,1,4),ifelse(substr(plotdata$date,6,7)=='06','H1','H2'))
g <- ggplot(plotdata,aes(x=factor(label,levels=label),y=beta))+geom_hline(yintercept=0,color='grey60')+
 geom_vline(xintercept=6.5,linetype=2,color='grey65')+geom_errorbar(aes(ymin=ci_low,ymax=ci_high),width=.15,color='#28634a')+
 geom_point(color='#28634a',size=2)+labs(x=NULL,y='Inflow / lagged adjusted assets (pp)',
 title='Minority capital inflows: above versus below RL1 in 2019',
 subtitle='A shares; firm and date fixed effects; reference 2019H2',
 caption='95% firm-cluster t intervals. 2020H1 excluded. Outcome-informed specification; conditional parallel trends.')+
 theme_minimal(base_size=11)+theme(axis.text.x=element_text(angle=45,hjust=1),plot.caption=element_text(hjust=0))
ggsave('outputs/figures/t088_event_study.png',g,width=10,height=5.5,dpi=180)

desc <- p %>% filter(market=='A',!fye_exclude) %>% group_by(date,above) %>%
 summarise(n=sum(is.finite(inflow_primary)),mean_inflow=mean_na(inflow_primary),
 zero=sum(inflow_cash_primary==0,na.rm=TRUE),positive=sum(inflow_cash_primary>0,na.rm=TRUE),
 negative=sum(inflow_cash_primary<0,na.rm=TRUE),.groups='drop')
tab(desc,'descriptives')
tab(p %>% filter(market=='A',is.finite(inflow_primary),!fye_exclude) %>% arrange(desc(inflow_primary)) %>%
 select(firm_id,date,inflow_primary,inflow_cash_primary,lag_astar,above) %>% head(10),'top10')
tab(p %>% filter(market=='HK') %>% group_by(date) %>% summarise(n=sum(is.finite(hk_candidate)&!fye_exclude),
 mean_candidate=mean_na(hk_candidate[!fye_exclude]),.groups='drop') %>% mutate(
 estimation_allowed=FALSE,
 outcome_uncertainty='Unverified heterogeneous candidate: gross contributions for some firms, net of capital returns for COLI; not a common gross NCI-inflow measure',
 unit_caveat='Candidate / lagged panel A*; currency and scale equality unverified; descriptive only'), 'hk_descriptive')

# Save a lean, fully keyed half-year panel (unobserved statements remain missing).
keep <- c('firm_id','market','date','period','eligible_time','fye_exclude','statement_present','above','gap','dose_2019',
 'astar','lag_astar','base_astar',fields,grep('^(inflow_|div_out_|net_|proxy|minority_profit|hk_candidate|pooled_inflow|ibd_ratio|borrow_cash|repay_cash)',names(p),value=TRUE))
write.csv(p[,unique(keep)],'data/processed/cashflow_mi_halfyear.csv',row.names=FALSE,na='')
after <- vapply(inputs,hash,''); stopifnot(identical(before,after))
tab(data.frame(file=inputs,before=before,after=after,unchanged=before==after),'input_integrity')
writeLines(capture.output(sessionInfo()),file.path(vdir,'sessionInfo.txt'))
writeLines(c('Specification is outcome-informed, not preregistered.',
 'Primary: A only, observed flows; no >=8 firm filter (>=8 is a run-level stopping test).',
 'All baseline groups use RL1 > .70 at 2019H2; equality belongs below.',
 'All outcomes are pp of lagged A*, or fixed 2019H2 A* as explicitly labelled.',
 'Borrowing: RECEIVE_LOAN_CASH - PAY_DEBT_CASH; ISSUE_BOND not added separately.',
 'Stock debt outcome: interest-bearing debt / same lagged A* (fixed baseline sensitivity).',
 'No IV. Causal reading requires parallel untreated inflow trends, no differential shocks, stable measurement and selection.',
 'Crisis 2021/22 and bank concentration policy 2021 remain confounders.',
 'CR1 includes all FE parameters; t df = firms-1. Primary WCR-t: restricted residuals, 9999 Rademacher draws, seed 20261115.',
 'Winsorization: pooled A estimation observations, type-7 1st/99th percentiles, separately by outcome.',
 'Long difference: available within-period means; log 2019 assets and soe_final controls; missing SOE drops firms.',
 'Heterogeneity: 2019 MI/equity median among all sample_main A developers (before cashflow missingness); Above x Post + HighMI x Post + Above x Post x HighMI.',
 'PI Rework 1: HK descriptive only irrespective of historical 4-of-5 gate; no HK or pooled estimation. COLI shows gross/net heterogeneity.',
 'HK currency/scale checks for estimation are not needed because HK is excluded. Descriptive candidate normalization remains unverified and explicitly labelled.',
 'Processed HK/pooled candidate columns are retained solely for unchanged construction audit; never used for estimation.',
 'HK dividends/debt are not mapped or estimated from unverified line items.',
 'Negative A H2 inflows retained. Eight isolated firm/years across several dates do not indicate broadly non-YTD reporting; restatement/format explanations unverified.',
 'PI Rework 1 robustness primary_no_negative_h2 removes only negative-inflow firm-half-years; identical CR1 and WCR-t inference, 9999 Rademacher draws, seed 20261115.',
 'No Sina pooling without PI probe and exact overlap verification.',
 'Annual-report source checks are local read-only; no network calls.',
 'T046/T047 reconciliation retains every overlap and mismatch; prior verification status is not upgraded.'),
 file.path(vdir,'methods.txt'))
acceptance <- data.frame(criterion=1:6,status=c('MET','MET',
 ifelse(all(av$match_1pct[av$metric=='inflow']),'MET','NOT_MET'),'MET','MET','MET'),
 evidence=c('t088_coverage.csv; t088_download_failures.csv','t088_probe_reproduction.csv',
 't088_annual_report_checks.csv; t088_reconciliation_summary.csv; t088_reconciliation_mismatches.csv',
 't088_estimates.csv; t088_substitution.csv; t088_long_difference.csv',
 't088_event_study.png; t088_pretest.csv; t088_hk_verification.csv',
 'cashflow_mi_halfyear.csv; t088_input_integrity.csv; sessionInfo.txt; analysis log'))
write.csv(acceptance,file.path(vdir,'acceptance.csv'),row.names=FALSE)
cat('T088 complete: seed=',SEED,'; raw hashes=',nrow(rawhash),' verified\n',sep='')
cat('A firms with >=8 flows:',sum(counts$n_flows>=8),'of',nrow(counts),'\n')
cat('Primary beta=',results$beta[results$id=='primary'],'; SE=',results$cluster_se[results$id=='primary'],
 '; wild p=',wp,'; N=',primary$N,'; firms=',primary$G,'\n',sep='')
cat('No-negative-H2 beta=',results$beta[results$id=='primary_no_negative_h2'],
 '; SE=',results$cluster_se[results$id=='primary_no_negative_h2'],
 '; wild p=',wp_no_negative,'; N=',no_negative$N,'; firms=',no_negative$G,'\n',sep='')
cat('HK historical gate:',sum(hv$match_5pct),'/5; HK descriptive only by PI Rework 1; no HK/pooled estimation\n')
cat('Joint pretest p=',pf(Fstat,q,es$G-1,lower.tail=FALSE),'\n',sep='')
cat('Input integrity: PASS. Outputs: t088_*; cashflow_mi_halfyear.csv\n')
