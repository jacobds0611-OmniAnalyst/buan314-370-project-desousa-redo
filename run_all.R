# Prompt 9.1 master runner. Base/recommended R only, no installations.
# Run from repository root: Rscript --vanilla run_all.R
# Rebuild in a unique scratch folder; never overwrite accepted working files.
run_all <- function() {
  start <- proc.time()[["elapsed"]]
  root <- normalizePath(".",winslash="/",mustWork=TRUE)
  if (!file.exists(file.path(root,"README.md")) || !dir.exists(file.path(root,"data/raw")))
    stop("Open the repository root first; README.md and data/raw must be there.")
  scripts <- sort(list.files(file.path(root,"scripts"),pattern="^[0-9]{2}_.*[.]R$",full.names=TRUE))
  ids <- as.integer(substr(basename(scripts),1,2))
  if (!identical(ids,seq_len(18L))) stop("Expected numbered scripts 01 through 18 exactly once.")
  dir.create(file.path(root,"scratch"),showWarnings=FALSE)
  dest <- tempfile("replication_",tmpdir=file.path(root,"scratch"))
  stopifnot(dir.create(dest),dir.exists(dest))
  dest <- normalizePath(dest,winslash="/")
  dirs <- c("data/raw","data/processed","scripts","documentation","output/tables","output/figures","docs","scratch","run_logs")
  for (d in dirs) if(!dir.create(file.path(dest,d),recursive=TRUE,showWarnings=FALSE) && !dir.exists(file.path(dest,d))) stop("Cannot create ",d)
  raw <- list.files(file.path(root,"data/raw"),all.files=FALSE,full.names=TRUE)
  stopifnot(file.exists(file.path(root,"data/raw/download_manifest.csv")))
  # Copy actual source material only, not earlier processed data or outputs.
  stopifnot(all(file.copy(raw,file.path(dest,"data/raw"),overwrite=FALSE)),
            all(file.copy(scripts,file.path(dest,"scripts"),overwrite=FALSE)),
            file.copy(file.path(root,"README.md"),file.path(dest,"README.md"),overwrite=FALSE))
  # The handwritten page is source material; script 18 refreshes its embedded data.
  stopifnot(file.copy(file.path(root,"docs/index.html"),file.path(dest,"docs/index.html"),overwrite=FALSE))
  rscript <- file.path(R.home("bin"),if(.Platform$OS.type=="windows")"Rscript.exe" else "Rscript")
  if(!file.exists(rscript)) stop("Rscript not found in the current R installation.")
  cat("Isolated run directory: ",dest,"\n",sep="")
  old <- setwd(dest); on.exit(setwd(old),add=TRUE)
  # Per-step clean R process; no sharing of global variables.
  status <- data.frame(step=integer(),script=character(),seconds=numeric(),exit_code=integer())
  files <- function() sort(list.files(c("data","documentation","output","docs"),recursive=TRUE,full.names=TRUE))
  before <- files()
  for (i in seq_along(scripts)) {
    f <- basename(scripts[i]); log <- file.path("run_logs",paste0(f,".log"))
    cat(sprintf("[%02d/%02d] %s ...\n",i,length(scripts),f)); flush.console()
    t <- proc.time()[["elapsed"]]
    code <- system2(rscript,c("--vanilla",shQuote(file.path("scripts",f))),stdout=log,stderr=log)
    if(is.null(code)) code <- 0L
    sec <- proc.time()[["elapsed"]]-t
    status <- rbind(status,data.frame(step=i,script=f,seconds=sec,exit_code=code))
    write.csv(status,"run_logs/step_status.csv",row.names=FALSE)
    cat(sprintf("  Exit %d | %.2f seconds | %s\n",code,sec,log)); flush.console()
    if(code!=0) {
      cat(paste(tail(readLines(log,warn=FALSE),20),collapse="\n"),"\n")
      stop("Replication stopped at ",f,". Existing project untouched; review the isolated log.")
    }
  }
  after <- sort(unique(c(setdiff(files(),before),"docs/index.html")))
  # Raw inputs already copied are not outputs. Newly downloaded raw files, if any, are listed.
  paths <- sub("^\\./","",after)
  generated <- data.frame(path=paths,bytes=file.info(paths)$size,md5=unname(tools::md5sum(paths)))
  write.csv(generated,"run_logs/generated_files.csv",row.names=FALSE)
  elapsed <- proc.time()[["elapsed"]]-start
  writeLines(c(R.version.string,paste("Locale:",Sys.getlocale()),paste("Elapsed seconds:",elapsed)),
             "run_logs/run_info.txt")
  cat(sprintf("Completed %d steps in %.2f seconds. %d generated files.\n",nrow(status),elapsed,nrow(generated)))
  cat("Generated file list: ",file.path(dest,"run_logs/generated_files.csv"),"\n",sep="")
  invisible(dest)
}
run_all()
