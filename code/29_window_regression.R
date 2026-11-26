#!/usr/bin/env Rscript
# T083. Offline; run from replication/: Rscript code/29_window_regression.R
# Import ONLY named, side-effect-free definitions from T077/T066; never source
# either analysis script. All research writes are restricted to t083_* outputs.
options(stringsAsFactors = FALSE, digits = 17, scipen = 999, width = 160)
stopifnot(requireNamespace('fixest', quietly = TRUE), requireNamespace('DRDID', quietly = TRUE))
fixest::setFixest_nthreads(1)
set.seed(20261114L)
read <- function(p, ...) read.csv(p, check.names = FALSE, ...)
sha <- function(p) unname(tools::sha256sum(p))
bind <- function(x) do.call(rbind, x)
import_functions <- function(path, names, envir) {
  expr <- parse(path)
  for (nm in names) {
    hit <- vapply(expr, function(e) is.call(e) && identical(e[[1]], as.name('<-')) &&
      identical(e[[2]], as.name(nm)), logical(1))
    stopifnot(sum(hit) == 1L, identical(expr[[which(hit)]][[3]][[1]], as.name('function')))
    eval(expr[[which(hit)]], envir = envir)
  }
}

# Hash the actual dependencies and every existing T066/T077 output, including
# saved draws. This script has no permission to refresh any of them.
inputs <- c('../tasks/T083.md', '../AGENTS.md', '../state/STATE.md', '../state/LIMITATIONS.md',
  '../state/integration_memo_2026-11-14.md', '../state/identification_design_2026-11-13.md',
  '../tasks/T077.md', '../tasks/T077_report.md', '../review/T077.md',
  'code/26_identification.R', 'code/23_drdid.R', 'code/theme_proposal.R',
  'data/processed/panel_firm_halfyear.csv', 'outputs/tables/t061_control_panel.csv')
protected <- sort(unique(c(inputs, unlist(lapply(c('outputs/tables', 'outputs/figures'),
  function(p) list.files(p, pattern = '^t0(66|77)_', full.names = TRUE))))))
stopifnot(all(file.exists(protected)))
hash_before <- sha(protected)
staged <- list()
stage <- function(path, target) {
  stopifnot(grepl('^outputs/(tables|figures)/t083_', target))
  staged[[length(staged) + 1L]] <<- c(path = path, target = target)
}
csv <- function(z, name) {
  p <- tempfile(fileext = '.csv')
  write.csv(z, p, row.names = FALSE, na = 'NA', eol = '\n')
  stage(p, paste0('outputs/tables/t083_', name, '.csv'))
}
checks <- list()
gate <- function(check, value, tolerance, market = '', outcome = '') {
  pass <- length(value) == 1L && is.finite(value) && value <= tolerance
  checks[[length(checks) + 1L]] <<- data.frame(check, market, outcome, value, tolerance, pass)
  # Card requires stopping, rather than changing a specification, on any failure.
  if (!pass) {
    write.csv(bind(checks), 'outputs/tables/t083_stopped_validation.csv', row.names = FALSE)
    stop('T083 STOP: ', check, ' market=', market, ' outcome=', outcome, ' value=', value)
  }
}

t77 <- new.env(parent = globalenv())
import_functions('code/26_identification.R',
  c('win', 'yfun', 'build', 'period_contrast', 'reference_contrast', 'ci', 'pboot'), t77)
dates <- c('2016-12-31', as.vector(rbind(paste0(2017:2022, '-06-30'), paste0(2017:2022, '-12-31'))))
pre <- dates[2:7]; post <- dates[9:13]; ref <- '2019-12-31'
dyn <- c(pre[pre != ref], post); use_dates <- c(pre, post)
t77$dates <- dates; t77$pre <- pre; t77$post <- post; t77$ref <- ref
t77$metrics <- colnames(t77$yfun(.7))
stopifnot(length(dyn) == 10L, length(use_dates) == 11L)
spec77 <- read('outputs/tables/t077_specification.csv')
sv <- function(k) spec77$value[match(k, spec77$key)]
stopifnot(sv('pre') == paste(pre, collapse = ';'), sv('post') == paste(post, collapse = ';'),
  sv('dynamic_order') == paste(dyn, collapse = ';'), sv('reference') == ref)
panel <- read('outputs/tables/t077_analysis_panel.csv')
panel <- panel[panel$scenario == 'primary', ]
stopifnot(!anyDuplicated(panel[c('market', 'firm_id', 'date')]), all(is.finite(panel$rl1)))
panel$D <- as.integer(panel$group == 'developer')
panel$Post <- as.integer(panel$date %in% post)
panel$DP <- panel$D * panel$Post
panel <- cbind(panel, t77$yfun(panel$rl1))
membership <- read('outputs/tables/t077_membership.csv')
membership <- membership[membership$scenario == 'primary', ]
for (i in seq_len(nrow(membership))) {
  m <- membership[i, ]; z <- panel[panel$market == m$market & panel$group == m$group, ]
  stopifnot(length(unique(z$firm_id)) == m$firms, nrow(z) == m$rows,
    all(table(z$firm_id) == 13L), setequal(z$date, dates))
}
stopifnot(identical(as.integer(membership$firms), c(80L, 752L, 35L, 1230L)))
old_est <- read('outputs/tables/t077_estimates.csv')
old_dyn <- read('outputs/tables/t077_dynamics.csv')
outcomes <- c('L', 'Z', 'P60', 'P80', 'U')
ssc <- fixest::ssc(K.adj = TRUE, K.fixef = 'nonnested', G.adj = TRUE,
  G.df = 'min', t.df = 'min')
fit <- function(y, z, rhs = 'DP') fixest::feols(as.formula(paste(y, '~', rhs, '| firm_id + date')),
  data = z, vcov = ~firm_id, ssc = ssc, notes = FALSE)
summary_row <- function(f, term) {
  b <- unname(coef(f)[term]); se <- unname(sqrt(diag(vcov(f)))[term])
  df <- fixest::degrees_freedom(f, 't'); q <- qt(.975, df)
  data.frame(estimate_pp = 100 * b, cluster_se_pp = 100 * se,
    cluster_ci_low_pp = 100 * (b - q * se), cluster_ci_high_pp = 100 * (b + q * se),
    cluster_p = 2 * pt(-abs(b/se), df), cluster_t_df = df)
}
reg <- events <- joint <- covrows <- list()
for (mkt in c('A', 'HK')) {
  z <- panel[panel$market == mkt & panel$date %in% use_dates, ]
  for (y in outcomes) {
    f <- fit(y, z)
    old <- old_est[old_est$scenario == 'primary' & old_est$market == mkt & old_est$outcome == y, ]
    rr <- summary_row(f, 'DP')
    gate('twfe_equals_t077_pp', abs(rr$estimate_pp - old$estimate_pp), 1e-10, mkt, y)
    # Independent firm-difference calculation verifies the balanced-panel algebra.
    changes <- vapply(split(z, z$firm_id), function(a)
      mean(a[[y]][a$Post == 1]) - mean(a[[y]][a$Post == 0]), numeric(1))
    dev <- unique(z$firm_id[z$D == 1])
    independent <- mean(changes[names(changes) %in% dev]) - mean(changes[!names(changes) %in% dev])
    gate('twfe_equals_firm_changes_pp', abs(rr$estimate_pp - 100 * independent), 1e-10, mkt, y)
    reg[[length(reg) + 1L]] <- cbind(data.frame(market = mkt, outcome = y, firms = length(changes),
      developers = length(dev), controls = length(changes) - length(dev), observations = nrow(z)), rr,
      data.frame(t077_ci_low_pp = old$ci_low_pp, t077_ci_high_pp = old$ci_high_pp,
        t077_p_raw = old$p_raw, t077_B = old$valid_draws))
    # Explicit column names make the ten-date covariance ordering unambiguous.
    terms <- paste0('event', seq_along(dyn))
    for (j in seq_along(dyn)) z[[terms[j]]] <- z$D * as.integer(z$date == dyn[j])
    ef <- fit(y, z, paste(terms, collapse = ' + '))
    V <- vcov(ef)[terms, terms]; b <- coef(ef)[terms]
    gate('cluster_event_covariance_rank', abs(qr(V)$rank - 10L), 0, mkt, y)
    for (j in seq_along(dyn)) {
      old <- old_dyn[old_dyn$scenario == 'primary' & old_dyn$market == mkt &
        old_dyn$outcome == y & old_dyn$date == dyn[j], ]
      er <- summary_row(ef, terms[j])
      gate('event_equals_t077_pp', abs(er$estimate_pp - old$estimate_pp), 1e-10, mkt, y)
      events[[length(events) + 1L]] <- cbind(data.frame(market = mkt, outcome = y, date = dyn[j],
        period = if (dyn[j] %in% pre) 'pre' else 'post', reference = ref), er,
        data.frame(t077_ci_low_pp = old$ci_low_pp, t077_ci_high_pp = old$ci_high_pp))
    }
    vp <- V[1:5, 1:5]; bp <- b[1:5]
    gate('cluster_pre_covariance_rank', abs(qr(vp)$rank - 5L), 0, mkt, y)
    w <- as.numeric(crossprod(bp, solve(vp, bp)))
    fw <- fixest::wald(ef, keep = '^event[1-5]$', print = FALSE)
    gate('joint_wald_equals_fixest', abs(w/5 - fw$stat), 1e-10, mkt, y)
    joint[[length(joint) + 1L]] <- data.frame(market = mkt, outcome = y,
      pre_dates = paste(pre[pre != ref], collapse = ';'), reference = ref,
      cluster_wald_chisq = w, restrictions = 5, cluster_chisq_p = pchisq(w, 5, lower.tail = FALSE),
      cluster_F = fw$stat, F_df1 = fw$df1, F_df2 = fw$df2, cluster_F_p = fw$p,
      interpretation = 'diagnostic only; nonrejection does not establish parallel trends')
    cv <- expand.grid(row_date = dyn, col_date = dyn)
    cv$market <- mkt; cv$outcome <- y; cv$covariance_probability_squared <- as.vector(V)
    covrows[[length(covrows) + 1L]] <- cv
  }
}
reg <- bind(reg); events <- bind(events); joint <- bind(joint)
csv(reg, 'regressions'); csv(events, 'event_study'); csv(joint, 'joint_pretests')
csv(bind(covrows), 'event_covariance')
cat(sprintf('T083 TWFE/event equality PASS: %d contrasts, %d event points, five outcomes in both markets.\n', nrow(reg), nrow(events)))
flush.console()

# Reconciliation uses the actual T066 covariates, support logit, IPT/WLS score
# and period-averaging functions, without executing that script's main body.
t66 <- new.env(parent = globalenv())
import_functions('code/23_drdid.R', c('add_outcomes', 'make_cov', 'period_value', 'make_pair',
  'standard_X', 'ipt_boot', 'ipt_secondary', 'ipt_primary', 'dr_fit'), t66)
t66$ylabels <- c(Y1 = 'RL1 in [0.66,0.70)', Y2 = 'RL1 at or below 0.70',
  Y3 = 'RL1 level', Y4 = 'RL1 in [0.56,0.60)', Y5 = 'Minority interest / total equity')
d <- read('data/processed/panel_firm_halfyear.csv', na.strings = c('', 'NA', '--'))
d <- d[!is.na(d$sample_main) & d$sample_main, ]; d$date <- as.Date(d$date)
d <- d[order(d$firm_id, d$date), ]; rownames(d) <- NULL
cp <- read('outputs/tables/t061_control_panel.csv', na.strings = c('', 'NA', '--'), colClasses = c(code = 'character'))
cp$date <- as.Date(cp$date); cp <- cp[cp$date %in% as.Date(dates), ]; cp <- cp[order(cp$firm_id, cp$date), ]
d <- t66$add_outcomes(d); cp <- t66$add_outcomes(cp)
cf <- list(t = d[d$market == 'A', ], c = cp, xt = t66$make_cov(d), xc = t66$make_cov(cp), own = FALSE)
accepted66 <- read('outputs/tables/t066_drdid.csv')
pairs <- points <- list(); audit <- list(); reproduced <- list()
for (period in c('main', 'average')) {
  pa <- t66$make_pair(cf, period)
  eligible <- is.finite(pa$y0[, 'Y1']) & is.finite(pa$y1[, 'Y1']) & rowSums(!is.finite(pa$X)) == 0
  ii <- which(eligible)
  # The four T066 outcomes share this support population; retain the original
  # multi-outcome package-check path, not a new nuisance specification.
  yy <- pa$y1[ii, , drop = FALSE] - pa$y0[ii, , drop = FALSE]
  point <- t66$dr_fit(pa$X[ii, , drop = FALSE], pa$D[ii], yy, package_check = TRUE)
  target <- accepted66[accepted66$comparison == 'A_control' & accepted66$period == period & accepted66$outcome == 'Y1', ]
  gate('drdid_equals_t066_probability', abs(point$att['Y1'] - target$estimate), 1e-8, 'A', period)
  stopifnot(length(pa$ids) == 832L, all(eligible), sum(point$D) == target$treated,
    sum(point$D == 0) == target$comparison_firms,
    setequal(pa$ids[pa$D == 1], unique(panel$firm_id[panel$market == 'A' & panel$D == 1])),
    setequal(pa$ids[pa$D == 0], unique(panel$firm_id[panel$market == 'A' & panel$D == 0])))
  pairs[[period]] <- pa; points[[period]] <- point
  kept <- ii[point$idx]
  audit[[period]] <- data.frame(period, firm_id = pa$ids, developer = pa$D, complete_case = eligible,
    retained = seq_along(pa$ids) %in% kept, pre_value = pa$y0[, 'Y1'], post_value = pa$y1[, 'Y1'],
    pre_dates = pa$n0[, 'Y1'], post_dates = pa$n1[, 'Y1'],
    log_ta = pa$X[, 'log_ta'], rl1 = pa$X[, 'rl1'], rl1_change = pa$X[, 'rl1_change'], adv_ta = pa$X[, 'adv_ta'],
    trimming_ps = point$preliminary_ps)
  reproduced[[period]] <- data.frame(period, estimate = unname(point$att['Y1']), accepted_estimate = target$estimate,
    absolute_error = abs(unname(point$att['Y1']) - target$estimate), ci_low_pp = 100 * target$ci_low,
    ci_high_pp = 100 * target$ci_high, interval_source = 'accepted T066 whole-firm bootstrap; not rerun',
    developers = sum(point$D), controls = sum(point$D == 0),
    underlying_observations_retained = sum(pa$n0[kept, 'Y1'] + pa$n1[kept, 'Y1']),
    t066_reported_observations_complete_case = target$pre_observations + target$post_observations,
    bootstrap_valid = target$valid, package_formula_error = point$package_error)
}
csv(bind(audit), 'reconciliation_sample'); csv(bind(reproduced), 't066_reproduction')
recon <- list()
rr <- reg[reg$market == 'A' & reg$outcome == 'L', ]
recon[[1]] <- data.frame(step = 'a', period = 'T077 all 11 estimation dates', method = 'TWFE, no covariates',
  estimate_pp = rr$estimate_pp, ci_low_pp = rr$cluster_ci_low_pp, ci_high_pp = rr$cluster_ci_high_pp,
  interval_method = 'firm-cluster t interval', developers = 80L, controls = 752L,
  firms = 832L, observations = 9152L, regression_rows = 9152L)
pair_lpm <- function(pa, idx = seq_along(pa$ids)) {
  zz <- data.frame(firm_id = rep(pa$ids[idx], 2), date = rep(c('pre', 'post'), each = length(idx)),
    D = rep(pa$D[idx], 2), Post = rep(0:1, each = length(idx)),
    Y1 = c(pa$y0[idx, 'Y1'], pa$y1[idx, 'Y1']))
  zz$DP <- zz$D * zz$Post
  fit('Y1', zz)
}
for (step in c('b', 'c', 'd')) {
  period <- if (step == 'b') 'main' else 'average'; pa <- pairs[[period]]
  idx <- if (step == 'd') points[[period]]$idx else seq_along(pa$ids)
  pr <- summary_row(pair_lpm(pa, idx), 'DP')
  # One period average per firm is one regression row. Observation counts also
  # disclose the underlying firm-dates, avoiding T066's pre-trim count ambiguity.
  recon[[length(recon) + 1L]] <- data.frame(step, period,
    method = if (step == 'd') 'period averages, T066 retained sample, no covariates' else 'two-period LPM, no covariates',
    estimate_pp = pr$estimate_pp, ci_low_pp = pr$cluster_ci_low_pp, ci_high_pp = pr$cluster_ci_high_pp,
    interval_method = 'firm-cluster t interval', developers = sum(pa$D[idx]), controls = sum(pa$D[idx] == 0),
    firms = length(idx), observations = sum(pa$n0[idx, 'Y1'] + pa$n1[idx, 'Y1']), regression_rows = 2L * length(idx))
  if (step == 'c') gate('period_average_equals_twfe_pp', abs(pr$estimate_pp - rr$estimate_pp), 1e-10, 'A', 'L')
}
pr <- reproduced[['average']]
recon[[5]] <- data.frame(step = 'e', period = 'average', method = 'T066 improved DR-DiD, existing covariates',
  estimate_pp = 100 * pr$estimate, ci_low_pp = pr$ci_low_pp, ci_high_pp = pr$ci_high_pp,
  interval_method = 'accepted T066 whole-firm percentile bootstrap', developers = pr$developers,
  controls = pr$controls, firms = pr$developers + pr$controls,
  observations = pr$underlying_observations_retained, regression_rows = 2L * (pr$developers + pr$controls))
recon <- bind(recon); csv(recon, 'reconciliation')
cat('T083 T066 reproduction PASS: main and average estimates; sequence a-e saved with explicit period labels.\n')
flush.console()

# Reproduce the original primary-sample RNG stream and compare every saved
# contrast exactly at the precision of T077's write.csv serialization.
t77$B <- 999L
set.seed(20261113L)
original_draws <- read('outputs/tables/t077_bootstrap_draws.csv')
for (mkt in c('A', 'HK')) {
  z <- panel[panel$market == mkt, ]
  dv <- t77$build(z[z$D == 1, ]); ct <- t77$build(z[z$D == 0, ])
  diff <- dv$mu - ct$mu
  for (y in c('L', 'Z')) {
    j <- match(y, t77$metrics)
    actual <- 100 * t77$period_contrast(diff, j)[-1]
    expected <- original_draws[original_draws$scenario == 'primary' &
      original_draws$market == mkt & original_draws$outcome == y, ]
    stopifnot(nrow(expected) == 999L, identical(expected$draw, seq_len(999L)))
    # Round-trip through the same R CSV writer, avoiding an artificial numerical
    # tolerance for decimal truncation in the archived file.
    tmp <- tempfile(fileext = '.csv')
    write.csv(data.frame(contrast_pp = actual), tmp, row.names = FALSE)
    serialized <- read(tmp)$contrast_pp; unlink(tmp)
    gate('t077_original_draws_exact_serialized', sum(serialized != expected$contrast_pp), 0, mkt, y)
  }
}
cat('T083 original T077 bootstrap draws PASS: 999 each for A/HK L/Z, exact CSV precision.\n')
flush.console()

# Whole-firm bootstrap exactly as T077: joint histories/outcomes, separate
# multinomial weights per market/group. Reset once per run, A then HK, with no
# RNG consumed by regressions or package checks. All 13 dates are retained in
# the histories; only the fixed six/five enter period contrasts.
seed_results <- seed_draws <- seed_dyn <- seed_cov <- list()
runs <- data.frame(seed = c(20261114L, 20261115L, 20261116L, 20261117L), B = c(999L, 999L, 999L, 4999L))
for (r in seq_len(nrow(runs))) {
  seed <- runs$seed[r]; B <- runs$B[r]; t77$B <- B; set.seed(seed)
  for (mkt in c('A', 'HK')) {
    z <- panel[panel$market == mkt, ]
    dv <- t77$build(z[z$D == 1, ]); ct <- t77$build(z[z$D == 0, ])
    stopifnot(dv$history_check, ct$history_check)
    diff <- dv$mu - ct$mu
    for (y in c('L', 'Z')) {
      j <- match(y, t77$metrics)
      b <- t77$period_contrast(diff, j)
      dd <- t77$reference_contrast(diff, j)[, match(dyn, dates), drop = FALSE]
      V <- cov(dd[-1, , drop = FALSE]); ses <- sqrt(diag(V))
      gate('bootstrap_pre_covariance_rank', abs(qr(V[1:5, 1:5])$rank - 5L), 0, mkt, y)
      stopifnot(all(is.finite(b)), all(is.finite(dd)), all(ses > 0))
      centered <- sweep(dd[-1, , drop = FALSE], 2, dd[1, ], '-')
      critical <- unname(quantile(apply(abs(sweep(centered, 2, ses, '/')), 1, max), .95))
      w <- as.numeric(crossprod(dd[1, 1:5], solve(V[1:5, 1:5], dd[1, 1:5])))
      k19 <- match('2019-06-30', dyn); interval <- 100 * t77$ci(b[-1])
      seed_results[[length(seed_results) + 1L]] <- data.frame(seed, B, market = mkt, outcome = y,
        estimate_pp = 100 * b[1], ci_low_pp = interval[1], ci_high_pp = interval[2],
        bootstrap_se_pp = 100 * sd(b[-1]), p_raw = t77$pboot(b[-1], b[1]),
        valid_draws = B, failed_draws = 0L, pre_wald = w, pre_df = 5L,
        pre_p = pchisq(w, 5, lower.tail = FALSE), sim_critical = critical,
        sim_2019H1_estimate_pp = 100 * dd[1, k19],
        sim_2019H1_low_pp = 100 * (dd[1, k19] - critical * ses[k19]),
        sim_2019H1_high_pp = 100 * (dd[1, k19] + critical * ses[k19]),
        sim_family = 'five pre plus five post, relative to 2019H2; fixed bootstrap SE')
      seed_draws[[length(seed_draws) + 1L]] <- data.frame(seed, B, market = mkt, outcome = y,
        draw = seq_len(B), contrast_pp = 100 * b[-1])
      sdyn <- data.frame(seed, B, market = mkt, outcome = y, draw = seq_len(B), 100 * dd[-1, , drop = FALSE], check.names = FALSE)
      names(sdyn)[6:15] <- dyn
      seed_dyn[[length(seed_dyn) + 1L]] <- sdyn
      cv <- expand.grid(row_date = dyn, col_date = dyn); cv$seed <- seed; cv$B <- B
      cv$market <- mkt; cv$outcome <- y; cv$covariance_probability_squared <- as.vector(V)
      seed_cov[[length(seed_cov) + 1L]] <- cv
      old <- old_est[old_est$scenario == 'primary' & old_est$market == mkt & old_est$outcome == y, ]
      gate('seed_point_equals_t077_pp', abs(100 * b[1] - old$estimate_pp), 1e-10, mkt, y)
    }
  }
  cat(sprintf('T083 seed run complete: seed=%d B=%d, A/HK L/Z.\n', seed, B)); flush.console()
}
seed_results <- bind(seed_results); seed_results$p_holm <- NA_real_
seed_results$Holm_family <- 'two markets within outcome/run; Z primary, L diagnostic'
for (seed in runs$seed) for (y in c('L', 'Z')) {
  ix <- which(seed_results$seed == seed & seed_results$outcome == y)
  stopifnot(length(ix) == 2L)
  seed_results$p_holm[ix] <- p.adjust(seed_results$p_raw[ix], 'holm', n = 2)
}
csv(seed_results, 'seed_stability'); csv(bind(seed_draws), 'bootstrap_draws')
csv(bind(seed_dyn), 'dynamic_draws'); csv(bind(seed_cov), 'bootstrap_covariance')

# Figures: common percentage-point limits across both markets and all outcomes.
# Marker flags are computed from the same constituent window/date cells as T077.
source('code/theme_proposal.R')
support_rows <- list()
for (mkt in c('A', 'HK')) for (g in c('developer', 'control')) for (dt in use_dates) for (y in c('L', 'P60', 'P80', 'U')) {
  z <- panel[panel$market == mkt & panel$group == g & panel$date == dt, ]
  n <- sum(z[[y]])
  support_rows[[length(support_rows) + 1L]] <- data.frame(market = mkt, group = g, date = dt, outcome = y,
    firms = nrow(z), window_firms = n, sparse = n < 10, zero_cell = n == 0)
}
support <- bind(support_rows); csv(support, 'support')
flag <- function(mkt, y, dt) {
  yy <- if (y == 'Z') c('L', 'P60', 'P80') else y
  q <- support[support$market == mkt & support$outcome %in% yy & support$date %in% c(dt, ref), ]
  if (any(q$zero_cell)) 4L else if (any(q$sparse)) 1L else 16L
}
yrange <- range(c(events$cluster_ci_low_pp, events$cluster_ci_high_pp, 0))
ylims <- c(floor(yrange[1]/10)*10, ceiling(yrange[2]/10)*10)
notes <- list()
for (mkt in c('A', 'HK')) {
  target <- paste0('outputs/figures/t083_event_', mkt, '.pdf')
  # proposal_pdf uses basename(path) as Title and suppresses timestamps.
  # Keep the staging basename equal to the final filename for stable metadata.
  p <- file.path(tempdir(), basename(target))
  proposal_pdf(p, width = 11.5, height = 7.5, size = 11)
  layout(matrix(c(1,2,3,4,5,6), nrow = 2, byrow = TRUE))
  par(oma = c(0,0,1.8,0), mar = c(4.5,4.2,2.2,.8))
  for (y in outcomes) {
    q <- events[events$market == mkt & events$outcome == y, ]
    pos <- match(q$date, use_dates)
    plot(NA, xlim = c(.5,11.5), ylim = ylims, xaxt = 'n', xlab = '',
      ylab = 'Percentage points', main = y)
    abline(h = 0, col = 'grey65'); abline(v = 6.5, col = 'grey65', lty = 2)
    segments(pos, q$cluster_ci_low_pp, pos, q$cluster_ci_high_pp, col = proposal_col['primary'])
    points(pos, q$estimate_pp, pch = vapply(q$date, function(dt) flag(mkt, y, dt), integer(1)), col = proposal_col['primary'])
    points(match(ref, use_dates), 0, pch = flag(mkt, y, ref), col = proposal_col['primary'])
    axis(1, at = seq_along(use_dates), labels = proposal_halflabel(use_dates), las = 2, cex.axis = .72)
  }
  par(mar = c(0,0,0,0)); plot.new()
  legend('center', legend = c('Firm-cluster 95% CI', 'All cells >=10', 'Sparse cell (1-9)', 'Zero cell'),
    col = proposal_col['primary'], lty = c(1, NA, NA, NA), pch = c(NA,16,1,4), bty = 'n', cex = .95)
  ns <- membership[membership$market == mkt, ]
  mtext(paste0(mkt, ' | Developers n=', ns$firms[ns$group == 'developer'],
    '; controls n=', ns$firms[ns$group == 'control']), outer = TRUE, side = 3, line = .3, cex = 1.1)
  invisible(dev.off()); stage(p, target)
  notes[[mkt]] <- data.frame(figure = target,
    caption = 'Developer-by-date coefficients relative to 2019H2; firm/date fixed effects; firm-cluster t intervals. Same percentage-point scale across all panels and both markets. The reference is normalized to zero; 2016H2 and 2020H1 are excluded.',
    marker_rule = 'Hollow if any component window in either group at the displayed date OR reference has 1-9 firms; cross for any zero; otherwise filled. For Z use L, P60, P80. Counts describe support, not a validated power threshold.',
    sample_note = 'T077 primary reporting-complete survivors with finite RL1 at all 13 endpoints; controls selected from current listings. No all-developer population or causal financing claim.')
}
csv(bind(notes), 'figure_notes')
csv(data.frame(key = c('TWFE', 'dates', 'reference', 'outcomes', 'SSC', 'cluster_test', 'seed_runs',
  'Holm', 'T066_periods', 'T066_covariates', 'T066_trimming', 'T066_interval', 'known_results', 'R', 'fixest', 'DRDID'),
  value = c('Y ~ Developer*Post | firm + date; Developer and Post absorbed; coefficient DP',
    paste(use_dates, collapse = ';'), ref, paste(outcomes, collapse = ';'),
    'K.adj=TRUE; K.fixef=nonnested; G.adj=TRUE; G.df=min; t.df=min; one thread',
    'five pre coefficients jointly zero; firm-cluster Wald F with G-1 denominator df; chi-square also reported',
    '20261114/999;20261115/999;20261116/999;20261117/4999; reset once per run, A then HK',
    'two markets per outcome/run; Z primary; separate diagnostic L family',
    'b=2019H2/2021H2; c-e=averaged six pre/five post; main DR endpoint independently reproduced',
    'log_ta;rl1 at 2019H2;rl1_change 2017H2-2019H2;adv_ta at 2019H2',
    'complete cases; preliminary ML logit PS in [.01,.99]; refit improved IPT/WLS after trimming',
    'reuse accepted T066 bootstrap intervals after point reproduction; do not imply new bootstrap',
    'outcome-informed window choice; T066/T076 known before T077; T078 not re-estimated',
    R.version.string, as.character(packageVersion('fixest')), as.character(packageVersion('DRDID')))), 'specification')
csv(bind(checks), 'validation')
hash_after <- sha(protected)
stopifnot(identical(hash_before, hash_after))
csv(data.frame(file = protected, sha256_before = hash_before, sha256_after = hash_after, unchanged = hash_before == hash_after), 'protected_files')

# Deterministic manifest and repeat-run comparison. It records the code/input
# context, so an intentional code edit is not mistaken for seed instability.
targets <- vapply(staged, `[[`, character(1), 'target')
stopifnot(!anyDuplicated(targets))
manifest <- data.frame(file = c('code/29_window_regression.R', protected, targets),
  sha256 = c(sha('code/29_window_regression.R'), hash_before,
    vapply(staged, function(s) sha(s['path']), character(1))),
  kind = c('script', rep('protected', length(protected)), rep('output', length(targets))))
mpath <- 'outputs/tables/t083_run_manifest.csv'
if (file.exists(mpath)) {
  old <- read(mpath)
  context <- manifest$kind != 'output'; oldcontext <- old$kind != 'output'
  if (identical(old[oldcontext, ], manifest[context, ])) {
    ii <- match(targets, old$file)
    stopifnot(!anyNA(ii))
    same <- old$sha256[ii] == manifest$sha256[match(targets, manifest$file)]
    if (!all(same)) stop('T083 STOP: repeated output bytes differ: ', paste(targets[!same], collapse = ', '))
    cat(sprintf('T083 repeat-run PASS: %d/%d generated outputs byte-identical.\n', sum(same), length(same)))
  }
}
csv(manifest, 'run_manifest')
for (s in staged) stopifnot(file.copy(s['path'], s['target'], overwrite = TRUE))
unlink(vapply(staged, `[[`, character(1), 'path'))
cat(sprintf('T083 protected files PASS: %d/%d SHA-256 unchanged (all existing T066/T077 artifacts included).\n', length(protected), length(protected)))
cat(sprintf('T083 validation PASS: %d/%d checks; maximum TWFE/event equality error %.12g pp.\n',
  length(checks), length(checks), max(bind(checks)$value[bind(checks)$check %in% c('twfe_equals_t077_pp', 'event_equals_t077_pp')])))
cat(sprintf('T083 complete: %d output files; no T066/T077 script sourced; no download or installation.\n', length(staged)))
