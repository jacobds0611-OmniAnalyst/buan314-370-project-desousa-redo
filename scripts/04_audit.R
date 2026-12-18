# Part 5.1: read-only raw and scoped data profiles. No data changes.
stopifnot(file.exists("README.md"))
profile <- function(d, source) {
  do.call(rbind,lapply(names(d),function(n){
    x<-d[[n]]
    miss<-is.na(x) | if(is.character(x)) trimws(x)=="" else FALSE
    v<-x[!miss]; numeric<-is.numeric(x)
    counts<-sort(table(v),decreasing=TRUE)
    data.frame(source=source,variable=n,type=class(x)[1],rows=length(x),
        missing=sum(miss),missing_pct=round(100*mean(miss),3),distinct=length(unique(v)),
        min=if(numeric&&length(v)) min(v) else NA,
        median=if(numeric&&length(v)) median(v) else NA,
        mean=if(numeric&&length(v)) mean(v) else NA,
        max=if(numeric&&length(v)) max(v) else NA,
        top_values=if(!numeric&&length(counts)) paste(paste0(names(head(counts,5))," (",as.integer(head(counts,5)),")"),collapse="; ") else "",
        stringsAsFactors=FALSE)
  }))
}
files<-list.files("data/raw",pattern="^daily_aqi_by_county_202[0-4]\\.zip$",full.names=TRUE)
profiles<-lapply(files,function(f){
  member<-unzip(f,list=TRUE)$Name
  member<-member[grepl("\\.csv$",member,ignore.case=TRUE)]
  con<-unz(f,member[1],open="r"); on.exit(close(con))
  profile(read.csv(con,check.names=FALSE),basename(f))
})
w<-read.csv("data/raw/USW00093193.csv",check.names=FALSE)
j<-read.csv("data/processed/fresno_joined.csv",check.names=FALSE)
all<-do.call(rbind,c(profiles,list(profile(w,"USW00093193.csv"),profile(j,"scoped joined (pre-cleaning)"))))
write.csv(all,"output/tables/raw_column_audit.csv",row.names=FALSE,na="")
# Check constraints on variables proposed for use.
cat_labels<-c("Good","Moderate","Unhealthy for Sensitive Groups","Unhealthy","Very Unhealthy","Hazardous")
expected_cat<-as.character(cut(j$AQI,c(-Inf,50,100,150,200,300,Inf),labels=cat_labels))
qflag<-function(x){
   x[is.na(x)]<-""
   m<-grepl("^[^,]*,[^,]+,",x)
   m
}
vars<-c("TMAX","TMIN","PRCP","AWND","RHAV")
flags<-sapply(vars,function(n)sum(qflag(j[[paste0(n,"_ATTRIBUTES")]])))
issues<-data.frame(check=c("Duplicate date", "Date outside scope", "Missing AQI", "AQI < 0", "AQI category inconsistent", "TMAX < TMIN", "Precipitation < 0", "Wind < 0", "Humidity outside 0-100", "Missing wind", "Missing humidity", paste("Nonempty NOAA quality flag",vars)),
 counts=c(sum(duplicated(j$Date)),sum(j$Date<"2020-01-01"|j$Date>"2024-12-31"),sum(is.na(j$AQI)),sum(j$AQI<0,na.rm=TRUE),
 sum(is.na(j$Category)|expected_cat!=j$Category,na.rm=TRUE),
 sum(j$TMAX<j$TMIN,na.rm=TRUE),sum(j$PRCP<0,na.rm=TRUE),sum(j$AWND<0,na.rm=TRUE),
 sum(j$RHAV<0|j$RHAV>100,na.rm=TRUE),sum(is.na(j$AWND)),sum(is.na(j$RHAV)),unname(flags)))
write.csv(issues,"output/tables/audit_checks.csv",row.names=FALSE)
print(issues,row.names=FALSE)
print(all[all$source=="scoped joined (pre-cleaning)" & all$variable %in% c("AQI","Category","Defining Parameter","Number of Sites Reporting",vars),],row.names=FALSE)
cols<-c("Date","AQI","TMAX","TMIN","PRCP","AWND","RHAV")
bad<-j[is.na(j$AWND)|is.na(j$RHAV)|j$TMAX<j$TMIN,cols]
write.csv(bad,"output/tables/audit_missing_examples.csv",row.names=FALSE,na="")
cat("Columns profiled:",nrow(all),"source-column combinations.\n")
