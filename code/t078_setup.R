#!/usr/bin/env Rscript
# Run from replication/. Installs only into software/t078/library.
options(timeout=180, repos=c(CRAN='https://cloud.r-project.org'))
stopifnot(any(grepl('^status: (APPROVED|REWORK|EXECUTED|CANDIDATE|PASS|DELIVERED)$',readLines('../tasks/T078.md'))))
root <- 'software/t078'
dir.create(root,recursive=TRUE,showWarnings=FALSE)
lib <- file.path(root,'library'); cache <- file.path(root,'downloads')
dir.create(lib,recursive=TRUE,showWarnings=FALSE);dir.create(cache,recursive=TRUE,showWarnings=FALSE)
log <- file(file.path(root,'setup.log'),open='wt');sink(log,split=TRUE);sink(log,type='message')
tryCatch({
 global <- .libPaths(); oldfiles <- unlist(lapply(global,list.files,recursive=TRUE,full.names=TRUE))
 before <- tools::md5sum(oldfiles[!dir.exists(oldfiles)])
 .libPaths(c(normalizePath(lib),global))
 cat('T078 isolated setup\n',R.version.string,'\nLibrary:',normalizePath(lib),'\n')
 type <- .Platform$pkgType
 cat('Official CRAN binary type:',type,'\n')
 avail <- available.packages(contriburl=contrib.url(getOption('repos'),type=type),type=type)
 saveRDS(avail,file.path(root,'cran_binary_index.rds'),version=2)
 if(!'HonestDiD'%in%rownames(avail)) stop('HonestDiD absent from official compatible binary index; source fallback requires explicit dependency assessment')
 # install.packages resolves required dependency versions, reusing installed packages where suitable.
 install.packages('HonestDiD',lib=lib,type=type,dependencies=c('Depends','Imports','LinkingTo'),destdir=cache)
 stopifnot(requireNamespace('HonestDiD',quietly=TRUE))
 ip <- installed.packages(lib.loc=.libPaths())
 deps <- unique(c('HonestDiD',unlist(tools::package_dependencies('HonestDiD',db=ip,which=c('Depends','Imports','LinkingTo'),recursive=TRUE))))
 deps <- sort(setdiff(deps,c('R','NA')))
 used <- ip[match(deps,ip[,'Package']),c('Package','Version','LibPath'),drop=FALSE]
 stopifnot(!anyNA(used))
 write.csv(as.data.frame(used),file.path(root,'dependencies.csv'),row.names=FALSE)
 files <- sort(list.files(cache,full.names=TRUE)); files <- files[!dir.exists(files)]
 sha <- function(p)strsplit(system2('/usr/bin/shasum',c('-a','256',shQuote(p)),stdout=TRUE),' +')[[1]][1]
 provenance <- data.frame(file=basename(files),sha256=vapply(files,sha,character(1)),size_bytes=file.info(files)$size,
   url=paste0(contrib.url(getOption('repos'),type=type),'/',basename(files)))
 write.csv(provenance,file.path(root,'downloads_manifest.csv'),row.names=FALSE)
 rd <- tools::Rd_db('HonestDiD')
 for(n in c('createSensitivityResults_relativeMagnitudes.Rd','constructOriginalCS.Rd'))
   writeLines(capture.output(tools::Rd2txt(rd[[n]])),file.path(root,paste0(n,'.txt')))
 writeLines(capture.output(sessionInfo()),file.path(root,'sessionInfo.txt'))
 after <- tools::md5sum(names(before));stopifnot(identical(before,after))
 write.csv(data.frame(path=names(before),md5=unname(before),unchanged=before==after),file.path(root,'global_library_guard.csv'),row.names=FALSE)
 writeLines(paste('PASS HonestDiD',as.character(packageVersion('HonestDiD'))),file.path(root,'STATUS.txt'))
 cat('T078 setup PASS; global library unchanged\n')
},error=function(e){
 writeLines(paste('BLOCKED:',conditionMessage(e)),file.path(root,'STATUS.txt'))
 cat('T078 setup BLOCKED:',conditionMessage(e),'\n')
 sink(type='message');sink();close(log);quit(status=1)
})
sink(type='message');sink();close(log)
