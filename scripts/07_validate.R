# Part 5.5: fail loudly if final analytical dataset or raw sources are altered.
d<-read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
book<-read.csv("documentation/codebook.csv",stringsAsFactors=FALSE)
raw<-read.csv("data/raw/download_manifest.csv",stringsAsFactors=FALSE)
lagvars<-c("aqi_yesterday","tmax_yesterday_f","tmin_yesterday_f","precip_yesterday_in","wind_yesterday_mph","humidity_yesterday_pct")
nowvars<-c("aqi","tmax_f","tmin_f","precip_in","wind_mph","humidity_pct")
dates<-as.character(seq(as.Date("2020-01-01"),as.Date("2024-12-31"),by="day"))
cats<-c("Good","Moderate","Unhealthy for Sensitive Groups","Unhealthy","Very Unhealthy","Hazardous")
bands<-c("Calm (under 5 mph)","Light (5 to under 10 mph)","Breezy (10 mph or more)")
lagok<-all(vapply(seq_along(lagvars),function(i)isTRUE(all.equal(d[[lagvars[i]]],c(NA,d[[nowvars[i]]][-nrow(d)]),check.attributes=FALSE)),TRUE))
tests<-c(
 raw_hashes=all(unname(tools::md5sum(file.path("data/raw",raw$file)))==raw$md5),
 rows_and_columns=nrow(d)==1827L&&ncol(d)==23L,
 unique_complete_calendar=identical(d$date,dates)&&!anyDuplicated(d$date),
 codebook_coverage=identical(book$variable,names(d))&&all(book$missing_n==colSums(is.na(d))),
 aqi_range=all(d$aqi>=0&d$aqi<=500),
 category_values=all(d$aqi_category%in%cats),
 aqi_category_matches=all(d$aqi_category==as.character(cut(d$aqi,c(-Inf,50,100,150,200,300,Inf),labels=cats))),
 pollutant_values=all(d$defining_pollutant%in%c("PM2.5","PM10","Ozone")),
 sites_positive=all(d$sites_reporting>=1),
 temperature_order=all(d$tmax_f>=d$tmin_f),
 precip_nonnegative=all(d$precip_in>=0),
 wind_nonnegative=all(d$wind_mph>=0,na.rm=TRUE),
 humidity_range=all(d$humidity_pct>=0&d$humidity_pct<=100,na.rm=TRUE),
 calendar_groups=all(d$year%in%2020:2024)&&all(d$month%in%1:12)&&all(d$season%in%c("Winter","Spring","Summer","Fall"))&&all(d$weekend%in%0:1),
 exact_target=all(d$unhealthy==as.integer(d$aqi>100))&&sum(d$unhealthy)==388L,
 rain_indicator=all(d$rain_day==as.integer(d$precip_in>0)),
 wind_band=identical(d$wind_band,as.character(cut(d$wind_mph,c(-Inf,5,10,Inf),labels=bands,right=FALSE))),
 missing_retained=sum(is.na(d$wind_mph))==7L&&sum(is.na(d$humidity_pct))==4L,
 first_lag_missing=all(is.na(d[1,lagvars])),
 exact_lags=lagok,
 eligible_full_model=sum(complete.cases(d[lagvars]))==1815L,
 row_accounting=nrow(read.csv("data/processed/fresno_joined.csv"))==nrow(d)
)
res<-data.frame(test=names(tests),status=ifelse(tests,"PASS","FAIL"))
write.csv(res,"output/tables/validation_results.csv",row.names=FALSE)
print(res,row.names=FALSE)
if(!all(tests))stop("Validation failed: ",paste(names(tests)[!tests],collapse=", "))
cat("All",length(tests),"validation checks passed.\n")


