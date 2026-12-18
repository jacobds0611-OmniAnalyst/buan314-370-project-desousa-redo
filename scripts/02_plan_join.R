# Part 4.3: assess join keys without performing or saving any join.
# Reads original sources and selects candidate rows in memory only.
stopifnot(file.exists("README.md"))
files <- list.files("data/raw",pattern="^daily_aqi_by_county_202[0-4]\\.zip$",full.names=TRUE)
stopifnot(length(files)==5)
parts <- lapply(files,function(f){
  n <- unzip(f,list=TRUE)$Name
  n <- n[grepl("\\.csv$",n,ignore.case=TRUE)]
  stopifnot(length(n)==1L)
  con <- unz(f,n,open="r")
  on.exit(close(con))
  d <- read.csv(con,check.names=FALSE)
  a <- d[d[["State Code"]]==6 & d[["County Code"]]==19,]
  stopifnot(all(a[["State Name"]]=="California"),all(a[["county Name"]]=="Fresno"))
  a
})
aqi <- do.call(rbind,parts)
weather <- read.csv("data/raw/USW00093193.csv",check.names=FALSE)
weather <- weather[weather$STATION=="USW00093193" & weather$DATE>="2020-01-01" &
                     weather$DATE<="2024-12-31",]
dates <- as.character(seq(as.Date("2020-01-01"),as.Date("2024-12-31"),by="day"))
ad <- aqi$Date; wd <- weather$DATE
miss <- c(sum(!ad %in% wd),sum(!wd %in% ad))
summary <- data.frame(table=c("EPA Fresno County","NOAA Fresno Airport"),
   rows=c(nrow(aqi),nrow(weather)),duplicate_dates=c(sum(duplicated(ad)),sum(duplicated(wd))),
   distinct_dates=c(length(unique(ad)),length(unique(wd))),
   missing_calendar_days=c(sum(!dates%in%ad),sum(!dates%in%wd)),
   date_min=c(min(ad),min(wd)),date_max=c(max(ad),max(wd)),
   unmatched_to_other=miss)
print(summary)
stopifnot(all(summary$duplicate_dates==0))
needed <- c("TMAX","TMIN","PRCP","AWND","RHAV")
weather_missing <- data.frame(variable=needed,missing=sapply(weather[needed],function(x)sum(is.na(x))))
print(weather_missing)
cat("Proposed one-to-one left join of EPA dates to weather dates; expected rows:",nrow(aqi),"\n")
lines <- c("# Proposed join — awaits student approval",
  "", "This is a read-only planning check. No joined or cleaned dataset has been written.",
  "", "Proposed keys: EPA Date and NOAA DATE, restricted to Fresno County (state code 06 / county code 019) and Fresno Yosemite International station USW00093193 from 2020-01-01 through 2024-12-31.",
  "", "| Table | Rows | Duplicate dates | Distinct dates | Missing calendar days | Start | End | Unmatched to other table |",
  "|---|---:|---:|---:|---:|---|---|---:|",
  apply(summary,1,function(x)paste0("| ",paste(x,collapse=" | ")," |")),
  "", sprintf("Relationship: one-to-one. Proposed left join would preserve all %d Fresno AQI rows. Every calendar day with AQI is kept. Missing individual measurements are not missing date matches.",nrow(aqi)),
  "", "| Candidate weather variable | Missing observations |","|---|---:|",
  apply(weather_missing,1,function(x)paste0("| ",paste(x,collapse=" | ")," |")),
  "", "Decision pending: join the two tables on Date/DATE, preserving every AQI calendar day; retain missing weather observations rather than impute or delete rows. Separate cleaning plan and approvals follow.")
writeLines(lines,"documentation/join_plan.md")
