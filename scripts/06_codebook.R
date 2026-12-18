# Part 5.4: generate the final codebook from actual analysis data.
d<-read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
n<-names(d)
labels<-c("Calendar day","Daily Air Quality Index, Fresno County","EPA AQI category","Pollutant with highest reported AQI","Monitoring sites reporting AQI","Daily high temperature","Daily low temperature","Daily precipitation","Average daily wind speed","Average daily relative humidity","Calendar year","Calendar month","Meteorological season","Weekend indicator","Previous calendar day's AQI","AQI above 100 indicator","Measurable precipitation indicator","Daily wind speed band","Previous day's high temperature","Previous day's low temperature","Previous day's precipitation","Previous day's average wind speed","Previous day's average relative humidity")
units<-c("ISO date","AQI points","category","category","sites","degrees F","degrees F","inches","mph","percent","year","month 1–12","category","0/1","AQI points","0/1","0/1","category","degrees F","degrees F","inches","mph","percent")
types<-c("Date","integer","category","category","integer","number","number","number","number","integer","integer","integer","category","binary","integer","binary","binary","category","number","number","number","number","integer")
from<-c("EPA Date","EPA AQI","EPA Category","EPA Defining Parameter","EPA Number of Sites Reporting","NOAA TMAX","NOAA TMIN","NOAA PRCP","NOAA AWND","NOAA RHAV","date","date","month","date","aqi","aqi","precip_in","wind_mph","tmax_f","tmin_f","precip_in","wind_mph","humidity_pct")
transform<-c("ISO calendar date","Unchanged","Unchanged","Unchanged","Unchanged","Tenths C /10 *9/5 +32","Tenths C /10 *9/5 +32","Tenths mm /10 /25.4","Tenths m/s /10 *2.2369362920544","Unchanged","Year from date","Month from date","Dec-Feb winter; Mar-May spring; Jun-Aug summer; Sep-Nov fall","1 for Saturday/Sunday; 0 otherwise","Lag one calendar day; first day NA","1 if AQI >100; otherwise 0","1 if precipitation >0; otherwise 0","Under 5; 5 to under 10; 10 or more mph","Lag one calendar day; first day NA","Lag one calendar day; first day NA","Lag one calendar day; first day NA","Lag one calendar day; first day and missing prior wind NA","Lag one calendar day; first day and missing prior humidity NA")
allow<-c("2020-01-01 to 2024-12-31","Nonnegative AQI points","Good; Moderate; Unhealthy for Sensitive Groups; Unhealthy; Very Unhealthy; Hazardous","Ozone; PM2.5; PM10","Positive integer","Observed weather measurement","Observed weather measurement","Nonnegative","Nonnegative","0 to 100","2020–2024","1 to 12","Winter; Spring; Summer; Fall","0; 1","Nonnegative AQI points or NA","0; 1","0; 1","Calm (under 5 mph); Light (5 to under 10 mph); Breezy (10 mph or more)","Observed weather or NA","Observed weather or NA","Nonnegative or NA","Nonnegative or NA","0 to 100 or NA")
source<-c(rep("EPA AirData FileFormats.html; county AQI description",5),rep("NOAA GHCN-Daily readme.txt",5),rep("Analyst-approved derivation, scripts/05_clean.R",8),rep("NOAA definition; analyst-approved lag",5))
stopifnot(length(n)==23,all(lengths(list(labels,units,types,from,transform,allow,source))==23))
observed<-vapply(d,function(x){v<-x[!is.na(x)];if(is.numeric(v))paste(format(min(v),digits=8),format(max(v),digits=8),sep=" to ") else if(length(unique(v))>10)paste(min(v),max(v),sep=" to ") else paste(sort(unique(v)),collapse="; ")},"")
book<-data.frame(variable=n,label=labels,type=types,units=units,allowed=allow,
 missing_n=as.integer(colSums(is.na(d))),missing_pct=round(100*colMeans(is.na(d)),3),
 source_column=from,transformation=transform,definition_source=source,observed=observed,stringsAsFactors=FALSE)
write.csv(book,"documentation/codebook.csv",row.names=FALSE,na="")
escape<-function(x)gsub("\\|","\\\\|",as.character(x))
lines<-c("# Codebook — final analytical dataset","","One row per variable in data/processed/fresno_daily.csv; observed ranges and missing counts computed by scripts/06_codebook.R. Raw definitions: EPA FileFormats.html and NOAA readme.txt; derived definitions were approved by the analyst.","","| Variable | Label | Type | Units | Allowed | Missing n (%) | Source | Transformation | Definition source | Observed range / levels |","|---|---|---|---|---|---|---|---|---|---|",
 apply(book,1,function(x)paste0("| ",paste(escape(c(x[1:5],paste0(x[6]," (",x[7],"%)"),x[8:11])),collapse=" | ")," |")))
writeLines(lines,"documentation/codebook.md")
stopifnot(nrow(book)==ncol(d))
print(book[,c("variable","missing_n","missing_pct","observed")],row.names=FALSE)

