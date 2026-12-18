# Part 5.3: apply only the analyst-approved cleaning decisions.
# Read the unaltered intermediate; preserve all 1827 observations.
stopifnot(file.exists("README.md"))
j<-read.csv("data/processed/fresno_joined.csv",check.names=FALSE)
stopifnot(nrow(j)==1827L,ncol(j)==121L)
j<-j[order(j$Date),]
date<-as.Date(j$Date)
stopifnot(identical(as.character(date),as.character(seq(as.Date("2020-01-01"),as.Date("2024-12-31"),by="day"))))
# The original ten dimensions, with labels and approved unit conversions.
d<-data.frame(date=date,aqi=as.integer(j$AQI),
 aqi_category=j$Category,defining_pollutant=j[["Defining Parameter"]],
 sites_reporting=as.integer(j[["Number of Sites Reporting"]]),
 tmax_f=j$TMAX/10*9/5+32,tmin_f=j$TMIN/10*9/5+32,
 precip_in=j$PRCP/10/25.4,wind_mph=j$AWND/10*2.2369362920544,
 humidity_pct=as.integer(j$RHAV),stringsAsFactors=FALSE)
stopifnot(nrow(d)==1827,ncol(d)==10)
# Calendar groups and threshold outcome. Retain NA for incomplete measurements.
d$year<-as.integer(format(date,"%Y"))
d$month<-as.integer(format(date,"%m"))
d$season<-c("Winter","Winter","Spring","Spring","Spring","Summer","Summer","Summer","Fall","Fall","Fall","Winter")[d$month]
d$weekend<-as.integer(as.POSIXlt(date,tz="UTC")$wday %in% c(0L,6L))
d$unhealthy<-as.integer(d$aqi>100)
d$rain_day<-as.integer(d$precip_in>0)
d$wind_band<-as.character(cut(d$wind_mph,breaks=c(-Inf,5,10,Inf),right=FALSE,
 labels=c("Calm (under 5 mph)","Light (5 to under 10 mph)","Breezy (10 mph or more)")))
lag1<-function(x)c(NA,x[-length(x)])
d$aqi_yesterday<-lag1(d$aqi)
d$tmax_yesterday_f<-lag1(d$tmax_f)
d$tmin_yesterday_f<-lag1(d$tmin_f)
d$precip_yesterday_in<-lag1(d$precip_in)
d$wind_yesterday_mph<-lag1(d$wind_mph)
d$humidity_yesterday_pct<-lag1(d$humidity_pct)
# Preserve the original 18-variable ordering before the five new lagged weather fields.
d<-d[c("date","aqi","aqi_category","defining_pollutant","sites_reporting","tmax_f","tmin_f","precip_in","wind_mph","humidity_pct","year","month","season","weekend","aqi_yesterday","unhealthy","rain_day","wind_band","tmax_yesterday_f","tmin_yesterday_f","precip_yesterday_in","wind_yesterday_mph","humidity_yesterday_pct")]
stopifnot(nrow(d)==1827L,ncol(d)==23L,sum(is.na(d$wind_mph))==7L,
 sum(is.na(d$humidity_pct))==4L,sum(d$unhealthy)==388L)
lags<-c("aqi_yesterday","tmax_yesterday_f","tmin_yesterday_f","precip_yesterday_in","wind_yesterday_mph","humidity_yesterday_pct")
stopifnot(all(is.na(d[1,lags])),sum(complete.cases(d[lags]))==1815L)
write.csv(d,"data/processed/fresno_daily.csv",row.names=FALSE,na="")
# Replace only the generated cleaning section; preserve earlier join accounting.
p<-"documentation/wrangling_log.md"
log<-readLines(p,warn=FALSE)
marker<-match("## Approved analytical preparation",log)
if(!is.na(marker))log<-log[seq_len(marker-1L)]
log<-c(log,"","## Approved analytical preparation","","| Step | Approved change | Reason | Rows before | Rows after | Script |","|---|---|---|---:|---:|---|",
 "| 4 | Retain 11 distinct dates missing wind or humidity; no imputation | Keep valid AQI and available weather | 1827 | 1827 | scripts/05_clean.R |",
 "| 5 | Select 10 base variables from 121-column intermediate | Retain analysis-relevant columns; full raw material stays intact | 1827 | 1827 | scripts/05_clean.R |",
 "| 6 | Rename base variables and convert units (tenths C to F, tenths mm to inches, tenths m/s to mph); retain numeric precision | Interpretable units | 1827 | 1827 | scripts/05_clean.R |",
 "| 7 | Derive year, month, season, weekend, unhealthy AQI >100, rain_day and wind_band | Calendar groups, weather comparisons and binary outcome | 1827 | 1827 | scripts/05_clean.R |",
 "| 8 | Sort by date; create six previous-day variables | Prediction uses only earlier observations; first date remains NA | 1827 | 1827 | scripts/05_clean.R |",
 "","Final analytical data: 1827 rows x 23 columns. No rows removed after joining; no imputation. There are 1815 complete rows with all six prior-day predictors, or 1819 with only prior-day AQI, high temperature and wind.")
writeLines(log,p)
cat("Final rows:",nrow(d),"columns:",ncol(d),"AQI >100:",sum(d$unhealthy), "\n")
cat("Eligible with all lagged predictors:",sum(complete.cases(d[lags])),"\n")
print(head(d[,c("date","aqi","unhealthy",lags)],3))

