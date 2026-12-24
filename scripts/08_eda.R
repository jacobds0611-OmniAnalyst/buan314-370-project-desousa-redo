# Part 6.2: numerical exploration of the twelve student-approved questions.
# No alteration to analytical data, no model fitting.
d<-read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
stopifnot(nrow(d)==1827,ncol(d)==23)
out<-"output/tables"
save<-function(x,q,label)write.csv(x,file.path(out,sprintf("eda_%02d_%s.csv",q,label)),row.names=FALSE,na="")
outcomes<-function(x){
  n<-sum(!is.na(x$aqi)); y<-sum(x$unhealthy,na.rm=TRUE)
  data.frame(N=n,mean_AQI=if(n)mean(x$aqi,na.rm=TRUE)else NA,
    median_AQI=if(n)median(x$aqi,na.rm=TRUE)else NA,
    unhealthy_days=y,share_unhealthy=if(n)y/n else NA,small_group=n<30)
}
group<-function(x, keys){
  ok<-complete.cases(x[keys]); xx<-x[ok,]
  if(!nrow(xx))return(data.frame())
  gr<-do.call(interaction,c(xx[keys],list(drop=TRUE,lex.order=TRUE)))
  do.call(rbind,lapply(split(xx,gr),function(v)cbind(v[1,keys,drop=FALSE],outcomes(v))))
}
profile<-function(x,variable,scope="All dates"){
  v<-x[!is.na(x)]
  data.frame(scope=scope,variable=variable,N=length(v),missing_N=sum(is.na(x)),mean=mean(v),median=median(v),sd=sd(v),
     min=min(v),q1=unname(quantile(v,.25)),q3=unname(quantile(v,.75)),max=max(v),small_group=length(v)<30)
}
pair<-function(x,y,scope,predictor){
  ok<-complete.cases(x,y);n<-sum(ok)
  data.frame(scope=scope,predictor=predictor,N=n,correlation=if(n>1&&sd(x[ok])>0&&sd(y[ok])>0)cor(x[ok],y[ok])else NA,small_group=n<30)
}
seasons<-c("Winter","Spring","Summer","Fall")
d$season<-factor(d$season,levels=seasons)
# Q1: distribution and AQI categories.
save(profile(d$aqi,"Daily Air Quality Index (points)"),1,"distribution")
cats<-c("Good","Moderate","Unhealthy for Sensitive Groups","Unhealthy","Very Unhealthy","Hazardous")
a<-as.data.frame(table(factor(d$aqi_category,levels=cats)))
names(a)<-c("EPA AQI category","days");a$denominator<-nrow(d);a$share<-a$days/a$denominator;a$small_group<-a$days<30
save(a,1,"categories");save(outcomes(d),1,"outcomes")
# Q2: overall and seasonal distribution of the five weather variables.
wx<-c("tmax_f","tmin_f","precip_in","wind_mph","humidity_pct")
labels<-c("Daily high temperature (F)","Daily low temperature (F)","Precipitation (inches)","Average wind speed (mph)","Average humidity (%)")
scopes<-c(list("All dates"=d),split(d,d$season))
q2<-do.call(rbind,lapply(names(scopes),function(s)do.call(rbind,lapply(seq_along(wx),function(i)profile(scopes[[s]][[wx[i]]],labels[i],s)))))
save(q2,2,"weather_distributions")
# Q3: seasons.
save(group(d,"season"),3,"season")
# Q4: monthly, year and each actual year-month.
save(group(d,"month"),4,"month")
save(group(d,"year"),4,"year")
save(group(d,c("year","month")),4,"year_month")
# Q5: pollutants by season and all dates.
q5<-group(d,c("season","defining_pollutant"))
q5$season_days<-as.integer(table(d$season)[as.character(q5$season)])
q5$season_pollutant_share<-q5$N/q5$season_days
season_bad<-tapply(d$unhealthy,d$season,sum)
q5$season_unhealthy_total<-as.integer(season_bad[as.character(q5$season)])
q5$share_of_season_unhealthy<-q5$unhealthy_days/q5$season_unhealthy_total
save(q5,5,"season_pollutant");save(group(d,"defining_pollutant"),5,"pollutant")
# Q6: numeric temperature relationships, pooled and by season.
q6<-do.call(rbind,lapply(names(scopes),function(s)do.call(rbind,lapply(c("tmax_f","tmin_f"),function(v)pair(scopes[[s]][[v]],scopes[[s]]$aqi,s,v)))))
save(q6,6,"temperature_correlations")
# Reuse the approved 90 F grouped-analysis threshold for daily highs only.
q6groups<-transform(d,heat_band=ifelse(tmax_f>=90,"90 F or higher","Below 90 F"))
save(group(q6groups,c("season","heat_band")),6,"high_temperature_groups")
# Q7: wind and both outcomes.
save(group(d,"wind_band"),7,"wind_band")
save(rbind(pair(d$wind_mph,d$aqi,"All dates","wind_mph vs AQI"),pair(d$wind_mph,d$unhealthy,"All dates","wind_mph vs unhealthy")),7,"wind_correlations")
# Q8: precipitation.
rain<-transform(d,rain_status=ifelse(rain_day==1,"Rain","Dry"))
save(group(rain,"rain_status"),8,"rain")
# Q9: humidity and seasonal differences.
save(do.call(rbind,lapply(names(scopes),function(s)pair(scopes[[s]]$humidity_pct,scopes[[s]]$aqi,s,"humidity_pct"))),9,"humidity_correlations")
# Q10: persistence, previous-day binary status.
prev<-transform(d,prior_status=ifelse(is.na(aqi_yesterday),NA,ifelse(aqi_yesterday>100,"Previous day AQI >100","Previous day AQI <=100")))
save(group(prev,"prior_status"),10,"transitions")
save(rbind(pair(d$aqi_yesterday,d$aqi,"All valid pairs","previous AQI vs AQI"),pair(d$aqi_yesterday,d$unhealthy,"All valid pairs","previous AQI vs unhealthy")),10,"lag_correlations")
# Q11: approved 90 F threshold and previously approved wind bands, within seasons.
x<-transform(d,heat_band=ifelse(tmax_f>=90,"90 F or higher","Below 90 F"))
save(group(x,c("season","heat_band","wind_band")),11,"heat_wind_season")
# Q12: preserve original data and compare sensitivity only.
d$missing_weather<-ifelse(is.na(d$wind_mph)|is.na(d$humidity_pct),"Missing wind or humidity","Complete weather")
save(group(d,"missing_weather"),12,"missing_weather")
save(d[d$missing_weather=="Missing wind or humidity",c("date","aqi","unhealthy","season","wind_mph","humidity_pct")],12,"missing_dates")
save(d[d$aqi>200,c("date","aqi","aqi_category","defining_pollutant","season","tmax_f","wind_mph")],12,"extreme_dates")
sens<-rbind(cbind(scope="All dates",sample="All AQI",outcomes(d)),
  cbind(scope="All dates",sample="AQI <=200",outcomes(d[d$aqi<=200,])),
  do.call(rbind,lapply(seasons,function(s){v<-d[d$season==s,];rbind(cbind(scope=s,sample="All AQI",outcomes(v)),cbind(scope=s,sample="AQI <=200",outcomes(v[v$aqi<=200,])))})))
save(sens,12,"extreme_sensitivity")
# Sensitivity for major numeric relationships, comparing identical definitions.
vs<-c("tmax_f","tmin_f","wind_mph","humidity_pct","precip_in","aqi_yesterday")
cs<-do.call(rbind,lapply(vs,function(v)rbind(pair(d[[v]],d$aqi,"All AQI",v),pair(d[[v]][d$aqi<=200],d$aqi[d$aqi<=200],"AQI <=200",v))))
save(cs,12,"correlation_sensitivity")
# Student-requested follow-up: by-season lag correlations and mutually exclusive fall weather groups.
save(do.call(rbind,lapply(seasons,function(s){
  v<-d[d$season==s,];pair(v$aqi_yesterday,v$aqi,s,"previous AQI vs AQI")
})),10,"lag_correlations_season")
f<-d[d$season=="Fall" & !is.na(d$wind_mph),]
hot<-f$tmax_f>=90; calm<-f$wind_mph<5
save(rbind(cbind(group="Hot only",outcomes(f[hot & !calm,])),
           cbind(group="Calm only",outcomes(f[calm & !hot,])),
           cbind(group="Hot and calm",outcomes(f[hot & calm,]))),11,"fall_exclusive_groups")
cat("Completed numerical summaries for all twelve questions. No data altered.\n")
