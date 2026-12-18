# Part 4.3: execute the approved date join, keeping all EPA dates.
# Raw source files remain untouched. Base R, paths relative to project.
stopifnot(file.exists("README.md"))
manifest <- read.csv("data/raw/download_manifest.csv",stringsAsFactors=FALSE)
paths <- file.path("data/raw",manifest$file)
stopifnot(all(file.exists(paths)),all(unname(tools::md5sum(paths))==manifest$md5))
files <- list.files("data/raw",pattern="^daily_aqi_by_county_202[0-4]\\.zip$",full.names=TRUE)
stopifnot(length(files)==5L)
counts <- integer(length(files))
parts <- lapply(seq_along(files),function(i){
  f<-files[i]
  m<-unzip(f,list=TRUE)$Name
  m<-m[grepl("\\.csv$",m,ignore.case=TRUE)]
  stopifnot(length(m)==1L)
  con<-unz(f,m,open="r")
  on.exit(close(con))
  d<-read.csv(con,check.names=FALSE)
  counts[i]<<-nrow(d)
  keep<-d[["State Code"]]==6 & d[["County Code"]]==19
  a<-d[keep,]
  stopifnot(all(a[["State Name"]]=="California"),all(a[["county Name"]]=="Fresno"))
  a
})
aqi<-do.call(rbind,parts)
weather_raw<-read.csv("data/raw/USW00093193.csv",check.names=FALSE)
weather<-weather_raw[weather_raw$STATION=="USW00093193" &
  weather_raw$DATE>="2020-01-01" & weather_raw$DATE<="2024-12-31",]
expected_dates<-as.character(seq(as.Date("2020-01-01"),as.Date("2024-12-31"),by="day"))
stopifnot(nrow(aqi)==1827L,nrow(weather)==1827L,
          !anyDuplicated(aqi$Date),!anyDuplicated(weather$DATE),
          setequal(aqi$Date,expected_dates),setequal(weather$DATE,expected_dates))
joined<-merge(aqi,weather,by.x="Date",by.y="DATE",all.x=TRUE,sort=TRUE)
stopifnot(nrow(joined)==nrow(aqi),ncol(joined)==ncol(aqi)+ncol(weather)-1L,
          identical(joined$Date,expected_dates),sum(is.na(joined$AWND))==7L,
          sum(is.na(joined$RHAV))==4L,sum(is.na(joined$AQI))==0L)
write.csv(joined,"data/processed/fresno_joined.csv",row.names=FALSE,na="")
cat("EPA national rows:",sum(counts),"; Fresno rows:",nrow(aqi),
    "\nNOAA source rows:",nrow(weather_raw),"; scoped weather rows:",nrow(weather),
    "\nJoined actual rows:",nrow(joined),"; expected:",nrow(aqi),
    "; columns:",ncol(joined),"\n")
print(head(joined[,c("Date","AQI","Category","TMAX","TMIN","AWND","RHAV","PRCP")],5))
log<-c("# Wrangling log","", "Only the scope and join below have been approved and executed. No rows with missing weather were removed; no values imputed. All source checksums were verified first.",
 "", "| Step | Approved change | Reason | Rows before | Rows after | Script |",
 "|---|---|---|---:|---:|---|",
 sprintf("| 1 | Select Fresno County from five annual nationwide EPA files | Project geography and years | %d | %d | scripts/03_join.R |",sum(counts),nrow(aqi)),
 sprintf("| 2 | Select station USW00093193 and 2020-2024 weather | Match AQI scope | %d | %d | scripts/03_join.R |",nrow(weather_raw),nrow(weather)),
 sprintf("| 3 | One-to-one left join on calendar date; retain all AQI dates and missing weather | Analyst approved preservation | %d | %d | scripts/03_join.R |",nrow(aqi),nrow(joined)),
 "", "Expected and actual joined row count: 1827. No dates dropped at join. Intermediate file preserves all source columns except the duplicate weather date key; the final analytical column selection and unit conversions await approval.")
writeLines(log,"documentation/wrangling_log.md")
