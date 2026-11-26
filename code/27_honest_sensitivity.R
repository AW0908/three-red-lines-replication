#!/usr/bin/env Rscript
# T078: offline sensitivity analysis, official HonestDiD, fixed card specification.
# Run from replication/. No downloads and no changes to T077 or proposal.
options(stringsAsFactors=FALSE,scipen=999)
stopifnot(any(grepl('^status: (APPROVED|REWORK|EXECUTED|CANDIDATE|PASS|DELIVERED)$',readLines('../tasks/T078.md'))))
.libPaths(c('software/t078/library',.libPaths()))
stopifnot(requireNamespace('HonestDiD',quietly=TRUE))
root<-'software/t078'
wr<-function(x,n)write.csv(x,paste0('outputs/tables/t078_',n,'.csv'),row.names=FALSE,na='NA',eol='\n')
rd<-function(p)read.csv(p,check.names=FALSE)
protected<-sort(unique(unlist(lapply(c('data','outputs','code','../Daten','../proposal','../presentation','../public_release','../state','../protocols'),list.files,recursive=TRUE,full.names=TRUE,all.files=TRUE))))
protected<-protected[!dir.exists(protected)&!grepl('(^|/)t078_|code/27_honest_sensitivity[.]R$|(^|/)state/(terminal|runs)[.]log$|(^|/)presentation/slides/',protected)]
before<-tools::md5sum(protected)
source('code/theme_proposal.R')
seed<-20261113L;alpha<-.05;Mgrid<-c(0,.5,1,1.5,2)
pre<-c('2017-06-30','2017-12-31','2018-06-30','2018-12-31','2019-06-30')
post<-as.vector(rbind(paste0(2020:2022,'-06-30'),paste0(2020:2022,'-12-31')))
ref<-'2019-12-31';dates<-c(pre,post);common<-c(pre,post[-1]);lvec<-c(0,rep(.2,5))
stopifnot(length(dates)==11L,length(post)==6L,sum(lvec)==1)
panel<-rd('outputs/tables/t077_analysis_panel.csv');panel<-panel[panel$scenario=='primary',]
oldcoef<-rd('outputs/tables/t077_dynamics.csv');oldcov<-rd('outputs/tables/t077_covariance.csv');oldest<-rd('outputs/tables/t077_estimates.csv')
zfun<-function(r)as.numeric(r>=.66&r<.70)-.5*(as.numeric(r>=.56&r<.60)+as.numeric(r>=.76&r<.80))
allinput<-list();allcov<-list();targets<-list();validation<-list();messages<-list();runs<-list();calls<-list()
addcheck<-function(name,market,value,tolerance){validation[[length(validation)+1L]]<<-data.frame(check=name,market=market,value=value,tolerance=tolerance,pass=is.finite(value)&&value<=tolerance);stopifnot(is.finite(value),value<=tolerance)}
# Record exact installed function definitions and formal arguments for audit.
writeLines(capture.output(print(HonestDiD::createSensitivityResults_relativeMagnitudes)),file.path(root,'relative_magnitudes_function.txt'))
writeLines(capture.output(print(HonestDiD::constructOriginalCS)),file.path(root,'original_cs_function.txt'))
writeLines(capture.output(formals(HonestDiD::createSensitivityResults_relativeMagnitudes)),file.path(root,'relative_magnitudes_formals.txt'))
writeLines(capture.output(print(CVXR::installed_solvers())),file.path(root,'installed_solvers.txt'))
normalcheck<-function(b,V,np,nq,l,market){
 f<-HonestDiD::constructOriginalCS(b,V,np,nq,l_vec=l,alpha=alpha)
 ids<-np+seq_len(nq);target<-sum(l*b[ids]);se<-sqrt(as.numeric(t(l)%*%V[ids,ids,drop=FALSE]%*%l))
 direct<-target+c(-1,1)*qnorm(1-alpha/2)*se
 addcheck('original_cs_vs_direct_normal',market,max(abs(c(as.numeric(f$lb),as.numeric(f$ub))-direct)),1e-10)
 ff<-HonestDiD::constructOriginalCS(b*100,V*10000,np,nq,l_vec=l,alpha=alpha)
 addcheck('original_cs_unit_scaling',market,max(abs(c(as.numeric(ff$lb),as.numeric(ff$ub))-direct*100)),1e-9)
 list(target=target,se=se,lb=direct[1],ub=direct[2])
}
# Included authors' BCdata_EventStudy example: documented indices and inputs.
data('BCdata_EventStudy',package='HonestDiD')
ex<-BCdata_EventStudy
exnormal<-normalcheck(ex$betahat,ex$sigma,length(ex$prePeriodIndices),length(ex$postPeriodIndices),rep(1/length(ex$postPeriodIndices),length(ex$postPeriodIndices)),'author_example')
# Reproduce the documented relative-magnitude call on the supplied example.
# Author documentation supplies no printed numeric expected answer for BCdata;
# independently validated normal CS and feasibility/repeatability checks are explicit.
example_args<-list(betahat=ex$betahat,sigma=ex$sigma,numPrePeriods=length(ex$prePeriodIndices),numPostPeriods=length(ex$postPeriodIndices),Mbarvec=.5,method='C-LF',bound='deviation from parallel trends',l_vec=rep(.25,4),alpha=.05,gridPoints=1000L,parallel=FALSE,seed=seed)
cat('T078 validating authors included BCdata example\n');flush.console()
example_warnings<-character()
example_result<-withCallingHandlers(do.call(HonestDiD::createSensitivityResults_relativeMagnitudes,example_args),warning=function(w){example_warnings<<-c(example_warnings,conditionMessage(w));invokeRestart('muffleWarning')})
wr(data.frame(warning=example_warnings),'author_example_warnings')
stopifnot(nrow(example_result)==1L,all(is.finite(c(example_result$lb,example_result$ub))),example_result$lb<=example_result$ub)
wr(as.data.frame(example_result),'author_example')
writeLines(capture.output(dput(example_args)),file.path(root,'author_example_arguments.R.txt'))
cat('T078 author example and independent normal validation PASS\n');flush.console()
inputs<-list()
for(mkt in c('A','HK')){
 x<-panel[panel$market==mkt,];stopifnot(!anyDuplicated(x[c('firm_id','date')]))
 histories<-function(group){q<-x[x$group==group,];ids<-sort(unique(q$firm_id));rr<-c(pre,ref,post)
  mat<-matrix(NA_real_,length(ids),length(rr),dimnames=list(ids,rr));keep<-q$date%in%rr
  mat[cbind(match(q$firm_id[keep],ids),match(q$date[keep],rr))]<-zfun(q$rl1[keep])
  stopifnot(all(is.finite(mat)),all(table(q$firm_id)==13L))
  mat[,dates,drop=FALSE]-mat[,ref]
 }
 dv<-histories('developer');ct<-histories('control');beta<-colMeans(dv)-colMeans(ct);V<-cov(dv)/nrow(dv)+cov(ct)/nrow(ct)
 stopifnot(identical(names(beta),dates),all(is.finite(V)),max(abs(V-t(V)))<1e-12)
 eg<-eigen(V,symmetric=TRUE,only.values=TRUE)$values
 stopifnot(qr(V,tol=1e-10)$rank==11L,qr(V,tol=1e-12)$rank==11L,min(eg)>1e-10)
 q<-oldcoef[oldcoef$scenario=='primary'&oldcoef$market==mkt&oldcoef$outcome=='Z',]
 addcheck('common_coefficients_vs_T077',mkt,max(abs(beta[common]-q$estimate_pp[match(common,q$date)]/100)),1e-10)
 cv<-oldcov[oldcov$scenario=='primary'&oldcov$market==mkt&oldcov$kind=='linear_firm',]
 vo<-matrix(NA_real_,10,10,dimnames=list(common,common));vo[cbind(match(cv$row_date,common),match(cv$col_date,common))]<-cv$covariance_probability_squared
 addcheck('common_covariance_vs_T077',mkt,max(abs(V[common,common]-vo)),1e-10)
 nrm<-normalcheck(beta,V,5,6,lvec,mkt)
 pooled<-oldest$estimate_pp[oldest$scenario=='primary'&oldest$market==mkt&oldest$outcome=='Z']/100
 # The baseline difference is known and explicit: the old pre average includes reference zero.
 preaverage<-sum(beta[pre])/6
 addcheck('pooled_pre_target_relationship',mkt,abs(nrm$target-preaverage-pooled),1e-10)
 allinput[[mkt]]<-data.frame(market=mkt,index=1:11,date=dates,role=c(rep('pre',5),'transition',rep('post_target',5)),beta=beta,beta_pp=100*beta,target_weight=c(rep(0,5),lvec))
 cv<-expand.grid(row_date=dates,col_date=dates,stringsAsFactors=FALSE);cv$market<-mkt;cv$covariance<-as.vector(V);allcov[[mkt]]<-cv
 targets[[mkt]]<-data.frame(market=mkt,target_pp=100*nrm$target,se_pp=100*nrm$se,original_lb_pp=100*nrm$lb,original_ub_pp=100*nrm$ub,T077_pooled_pre_pp=100*pooled,pre_average_vs_reference_pp=100*preaverage,n_developer=nrow(dv),n_control=nrow(ct),cov_min_eigen=min(eg),cov_rank=11)
 inputs[[mkt]]<-list(beta=beta,V=V,normal=nrm)
}
wr(do.call(rbind,allinput),'input_coefficients');wr(do.call(rbind,allcov),'input_covariance');wr(do.call(rbind,targets),'original_targets');wr(do.call(rbind,validation),'validation')
# C-LF's internal solver choices are those of the unmodified installed package.
# Capture all warnings/messages, and the complete calls, rather than changing solvers.
callrun<-function(mkt,grid,multiple){
 inp<-inputs[[mkt]];nrm<-inp$normal
 args<-list(betahat=inp$beta,sigma=inp$V,numPrePeriods=5L,numPostPeriods=6L,bound='deviation from parallel trends',method='C-LF',Mbarvec=Mgrid,l_vec=lvec,monotonicityDirection=NULL,biasDirection=NULL,alpha=alpha,gridPoints=as.integer(grid),grid.lb=nrm$target-multiple*nrm$se,grid.ub=nrm$target+multiple*nrm$se,parallel=FALSE,seed=seed)
 label<-paste(mkt,grid,multiple,sep='_')
 calls[[label]]<<-args
 writeLines(capture.output(dput(args)),file.path(root,paste0('arguments_',label,'.R.txt')))
 cat('T078 estimating',mkt,'grid',grid,'range +/-',multiple,'SE\n');flush.console()
 warns<-character();notes<-character()
 out<-withCallingHandlers(do.call(HonestDiD::createSensitivityResults_relativeMagnitudes,args),warning=function(w){warns<<-c(warns,conditionMessage(w));invokeRestart('muffleWarning')},message=function(m){notes<<-c(notes,conditionMessage(m));invokeRestart('muffleMessage')})
 messages[[label]]<<-data.frame(call=rep(label,length(warns)+length(notes)),type=c(rep('warning',length(warns)),rep('message',length(notes))),text=c(warns,notes))
 stopifnot(nrow(out)==5L,all(is.finite(out$lb)),all(is.finite(out$ub)),all(out$lb<=out$ub),identical(as.numeric(out$Mbar),Mgrid))
 step<-(args$grid.ub-args$grid.lb)/(grid-1)
 out<-as.data.frame(out);out$market<-mkt;out$grid_points<-grid;out$range_se<-multiple
 out$grid_lower<-args$grid.lb;out$grid_upper<-args$grid.ub;out$grid_step<-step
 out$touches_boundary<-out$lb<=args$grid.lb+1.01*step|out$ub>=args$grid.ub-1.01*step
 out$lb_pp<-100*out$lb;out$ub_pp<-100*out$ub;out$includes_zero<-out$lb<=0&out$ub>=0
 runs[[label]]<<-out
 wr(do.call(rbind,runs),'all_grid_results')
 if(any(out$touches_boundary))cat('T078 boundary contact:',label,'\n')
 out
}
final<-list();convergence<-list();breakdown<-list()
for(mkt in c('A','HK')){
 for(mult in c(20,40,80)){
  r1<-callrun(mkt,1000,mult)
  if(!any(r1$touches_boundary))break
 }
 if(any(r1$touches_boundary))stop(paste('Unresolved numerical grid boundary',mkt))
 r2<-callrun(mkt,2000,mult)
 if(any(r2$touches_boundary))stop(paste('Refined grid boundary contact',mkt))
 err<-pmax(abs(r1$lb_pp-r2$lb_pp),abs(r1$ub_pp-r2$ub_pp))
 convergence[[mkt]]<-data.frame(market=mkt,Mbar=Mgrid,max_endpoint_difference_pp=err,tolerance_pp=.5,resolved=err<=.5)
 final[[mkt]]<-rbind(r1,r2)
 # Use the planned 1000-point results for the grid bracket; show both numerical grids.
 for(g in c(1000,2000)){
  z<-if(g==1000)r1 else r2;inc<-which(z$includes_zero)
  first<-if(length(inc))Mgrid[min(inc)] else NA_real_
  lower<-if(length(inc)&&min(inc)>1)Mgrid[min(inc)-1] else NA_real_
  breakdown[[length(breakdown)+1L]]<-data.frame(market=mkt,grid_points=g,first_grid_value_including_zero=first,previous_grid_value_excluding_zero=lower,status=if(!length(inc))'zero excluded through Mbar=2; no exact breakdown estimated' else if(min(inc)==1)'zero included already at Mbar=0' else 'grid bracket only; not exact breakdown',inclusion_monotone=all(diff(as.integer(z$includes_zero))>=0))
 }
}
final<-do.call(rbind,final);convergence<-do.call(rbind,convergence)
wr(final,'sensitivity');wr(convergence,'grid_convergence');wr(do.call(rbind,breakdown),'zero_inclusion')
msg<-Filter(function(z)nrow(z)>0,messages)
wr(if(length(msg))do.call(rbind,msg) else data.frame(call=character(),type=character(),text=character()),'solver_messages')
wr(data.frame(package='HonestDiD',version=as.character(packageVersion('HonestDiD')),method='C-LF',bound='deviation from parallel trends',num_pre=5,num_post=6,weights='0;0.2;0.2;0.2;0.2;0.2',Mbar='0;0.5;1;1.5;2',alpha=alpha,seed=seed,parallel=FALSE,solver_policy='unaltered package defaults; installed solver inventory saved; no extra solver-status field exposed by public sensitivity API'),'specification')
# Shared percentage-point scales for both market panels; both grids visible.
ylim<-range(c(final$lb_pp,final$ub_pp,unlist(lapply(targets,function(z)c(z$original_lb_pp,z$original_ub_pp)))),finite=TRUE)
ylim<-ylim+c(-.04,.04)*diff(ylim)
proposal_pdf('outputs/figures/t078_sensitivity.pdf',width=9,height=5)
par(mfrow=c(1,2),mar=c(4.5,4.6,3.2,1))
for(mkt in c('A','HK')){
 z<-final[final$market==mkt,];nrm<-targets[[mkt]]
 plot(c(0,2),ylim,type='n',xlim=c(-.12,2.12),ylim=ylim,xlab='Relative-magnitude bound (Mbar)',ylab='Robust interval (percentage points)',main='')
 mtext(mkt,side=3,line=2,cex=1)
 abline(h=0,col='grey55');abline(h=c(nrm$original_lb_pp,nrm$original_ub_pp),col='grey70',lty=3)
 for(g in c(1000,2000)){q<-z[z$grid_points==g,];off<-if(g==1000)-.035 else .035;col<-if(g==1000)proposal_col['primary'] else proposal_col['blue'];segments(q$Mbar+off,q$lb_pp,q$Mbar+off,q$ub_pp,col=col,lwd=2);points(q$Mbar+off,rep(nrm$target_pp,nrow(q)),pch=if(g==1000)16 else 1,col=col)}
 mtext('Dots: original estimate; dotted lines: original CI',side=3,line=1.1,cex=.6)
 mtext('Green: 1000-point grid; blue: 2000-point grid',side=3,line=.3,cex=.6)
}
dev.off()
after<-tools::md5sum(protected);stopifnot(identical(before,after))
wr(data.frame(path=names(before),md5_before=unname(before),md5_after=unname(after),unchanged=before==after),'protected_files')
stopifnot(all(convergence$resolved))
cat('T078 all input, package, normal-CS, covariance and numerical checks PASS\n')
cat('T078 protected files unchanged:',length(protected),'\n')
print(final[,c('market','grid_points','Mbar','lb_pp','ub_pp','includes_zero')],row.names=FALSE)
