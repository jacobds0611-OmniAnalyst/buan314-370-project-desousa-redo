# Part 4: obtain and verify original source data (base R only).
# Run from repository root. Never overwrite pre-existing raw files.
stopifnot(file.exists("README.md"), dir.exists("data/raw"))
dir.create("scratch", showWarnings=FALSE)
options(timeout=30)
supplied <- read.csv("data/raw/download_manifest.csv", stringsAsFactors=FALSE)
stopifnot(nrow(supplied)==6L, !anyDuplicated(supplied$file))
manifest <- data.frame(file=supplied$file, url=supplied$url,
  expected_rows=supplied$rows, expected_cols=supplied$columns,
  expected_md5=supplied$md5, bytes=NA_real_, md5=NA_character_,
  rows=NA_integer_, columns=NA_integer_, recorded_utc=NA_character_,
  status="UNVERIFIED", stringsAsFactors=FALSE)
out <- "documentation/raw_manifest.csv"
save_manifest <- function() write.csv(manifest, out, row.names=FALSE, na="")
for (i in seq_len(nrow(manifest))) {
  dest <- file.path("data/raw", manifest$file[i])
  if (!file.exists(dest)) {
    temp <- tempfile(pattern="download_", tmpdir="scratch")
    ok <- tryCatch(download.file(manifest$url[i], temp, mode="wb")==0,
      error=function(e){message(conditionMessage(e)); FALSE})
    if (!ok) {
      manifest$status[i] <- "DOWNLOAD FAILED; raw file not created"
      save_manifest()
      stop("Download failed: ", manifest$url[i])
    }
    if (unname(tools::md5sum(temp)) != manifest$expected_md5[i])
      stop("Source version differs; do not substitute without approval: ", manifest$file[i])
    stopifnot(file.rename(temp,dest))
  }
  manifest$bytes[i] <- file.info(dest)$size
  manifest$md5[i] <- unname(tools::md5sum(dest))
  if (manifest$md5[i] != manifest$expected_md5[i]) {
    manifest$status[i] <- "CHECKSUM MISMATCH"
    save_manifest()
    stop("Checksum mismatch: ", manifest$file[i])
  }
  if(grepl("\\.zip$", dest)) {
    listing <- unzip(dest,list=TRUE)
    members <- listing$Name[grepl("\\.csv$",listing$Name,ignore.case=TRUE)]
    stopifnot(length(members)==1L)
    con <- unz(dest,members[1],open="r")
    d <- read.csv(con,check.names=FALSE)
    close(con)
  } else {
    d <- read.csv(dest, check.names=FALSE)
  }
  manifest$rows[i] <- nrow(d); manifest$columns[i] <- ncol(d)
  manifest$recorded_utc[i] <- format(Sys.time(),tz="UTC",usetz=TRUE)
  cat("\n",manifest$file[i],": actual rows=",nrow(d),", expected=",manifest$expected_rows[i],
      "; actual columns=",ncol(d),", expected=",manifest$expected_cols[i],"\n",sep="")
  if(grepl("\\.zip$",dest)) print(head(d,5)) else
    print(head(d[,intersect(c("STATION","DATE","NAME","TMAX","TMIN","AWND","RHAV","PRCP"),names(d))],5))
  if(nrow(d)!=manifest$expected_rows[i] || ncol(d)!=manifest$expected_cols[i]) {
    manifest$status[i] <- "DIMENSION MISMATCH"
    save_manifest()
    stop("Dimension mismatch: ",manifest$file[i])
  }
  manifest$status[i] <- "VERIFIED against original manifest"
  save_manifest()
}
# Dictionaries are public documentation, not analysis data. Obtain original
# bytes if not already present, without editing the publisher's files.
docs <- c(FileFormats.html="https://aqs.epa.gov/aqsweb/airdata/FileFormats.html",
          readme.txt="https://www.ncei.noaa.gov/pub/data/ghcn/daily/readme.txt")
doc_status <- data.frame(file=names(docs),url=unname(docs),bytes=NA_real_,
                         md5=NA_character_,status="UNVERIFIED")
for (i in seq_along(docs)) {
  dest <- file.path("data/raw",names(docs)[i])
  if(!file.exists(dest)) {
    temp <- tempfile(tmpdir="scratch")
    ok <- tryCatch(download.file(docs[i],temp,mode="wb")==0,
       error=function(e){message(conditionMessage(e)); FALSE})
    if(ok && file.exists(temp) && file.info(temp)$size>0) {
      stopifnot(file.rename(temp,dest))
    } else {
      doc_status$status[i] <- "Manual documentation download required"
      next
    }
  }
  doc_status$bytes[i] <- file.info(dest)$size
  doc_status$md5[i] <- unname(tools::md5sum(dest))
  doc_status$status[i] <- "FILE PRESENT; checksum recorded"
}
write.csv(doc_status,"documentation/dictionary_manifest.csv",row.names=FALSE,na="")
if(any(doc_status$status=="Manual documentation download required"))
  cat("\nOriginal data verified. Local dictionary downloads still pending.\n")
