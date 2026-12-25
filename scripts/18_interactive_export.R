# Prompt 11.1: export only the data needed by the planned offline report.
# Run from project root: Rscript --vanilla scripts/18_interactive_export.R
# Base R only; no model fitting, no changes to processed data or existing outputs.
options(digits=17)
T <- function(name) read.csv(file.path("output/tables",paste0(name,".csv")),
                             stringsAsFactors=FALSE, check.names=FALSE, encoding="UTF-8")
d <- read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE)
book <- read.csv("documentation/codebook.csv",stringsAsFactors=FALSE,encoding="UTF-8")
stopifnot(nrow(d)==1827L,ncol(d)==23L,identical(d$unhealthy,as.integer(d$aqi>100)))
season <- c("Winter","Spring","Summer","Fall")
vars <- c("tmax_f","tmin_f","wind_mph","humidity_pct","precip_in")
outcome <- T("eda_01_outcomes")
weather <- T("eda_02_weather_distributions")
# Native R boxplot exactly as in script 11. Keep every outlier, including duplicates.
boxes <- do.call(rbind,lapply(vars,function(v) do.call(rbind,lapply(season,function(s) {
  x <- d[d$season==s,v]; b <- boxplot.stats(x)
  data.frame(variable=v,season=s,N=b$n,low=b$stats[1],q1=b$stats[2],
             median=b$stats[3],q3=b$stats[4],high=b$stats[5],
             outliers=I(list(as.list(b$out))),stringsAsFactors=FALSE)
}))))
# Use original histogram's right-inclusive 10-point bins.
h <- hist(d$aqi,breaks=seq(0,360,10),plot=FALSE)
bins <- data.frame(lower=head(h$breaks,-1),upper=tail(h$breaks,-1),count=h$counts)
# Shared individual observations (no sampling): used across Figures 6,9,10,12, explorer.
daily <- d[,c("date","season","aqi","unhealthy","tmax_f","tmin_f","humidity_pct","aqi_yesterday")]
daily$missing_weather <- is.na(d$wind_mph)|is.na(d$humidity_pct)
m <- T("eda_04_month"); y <- T("eda_04_year"); ym <- T("eda_04_year_month")
se <- T("eda_03_season"); po <- T("eda_05_season_pollutant")
wind <- T("eda_07_wind_band"); rain <- T("eda_08_rain")
trans <- T("eda_10_transitions"); heat <- T("eda_11_heat_wind_season")
sensitivity <- T("eda_12_extreme_sensitivity")
sensitivity <- sensitivity[sensitivity$scope=="All dates",]
C <- T("correlation_matrix"); P <- T("correlation_pair_counts")
stopifnot(identical(names(C),names(P)),identical(C[[1]],P[[1]]))
pred <- T("model_aqi_predictions")
am <- T("model_aqi_metrics"); lm <- T("model_lpm_metrics")
pbin <- T("model_lpm_probability_bins")
# Export information needed by the two model plots, using same 1819 rows for both.
mp <- pred[,c("aqi","predicted_AQI","residual_actual_minus_predicted")]
# Validation against existing saved results: report and stop on any mismatch.
checks <- list()
verify <- function(view,records,stat,exported,saved) {
  stopifnot(length(exported)==1L,length(saved)==1L,
            isTRUE(all.equal(as.numeric(exported),as.numeric(saved),tolerance=1e-10)))
  checks[[length(checks)+1L]] <<- data.frame(view=view,records=records,stat=stat,
                                          exported=exported,saved=saved)
}
verify("1",nrow(bins),"days",sum(bins$count),outcome$N)
verify("1 threshold",nrow(bins),"unhealthy days",sum(bins$count[bins$lower>=100]),outcome$unhealthy_days)
for(i in seq_len(nrow(boxes))) {
  b <- boxes[i,]; k <- weather$scope==b$season & weather$variable==switch(b$variable,
    tmax_f="Daily high temperature (F)",tmin_f="Daily low temperature (F)",
    wind_mph="Average wind speed (mph)",humidity_pct="Average humidity (%)",precip_in="Precipitation (inches)")
  stopifnot(sum(k)==1, b$N==weather$N[k],
            isTRUE(all.equal(b$median,weather$median[k],tolerance=1e-10)))
}
verify("2",nrow(boxes),"summer high N",boxes$N[boxes$variable=="tmax_f"&boxes$season=="Summer"],
       weather$N[weather$scope=="Summer"&weather$variable=="Daily high temperature (F)"])
verify("3",nrow(se),"days",sum(se$N),outcome$N)
verify("4",nrow(m)+nrow(y)+nrow(ym),"year/month days",sum(ym$N),outcome$N)
verify("4 pooled months",nrow(m),"days",sum(m$N),outcome$N)
verify("4 years",nrow(y),"days",sum(y$N),outcome$N)
verify("5",nrow(po),"unhealthy days",sum(po$unhealthy_days),outcome$unhealthy_days)
verify("6",sum(complete.cases(daily[,c("tmax_f","aqi")]))+sum(complete.cases(daily[,c("tmin_f","aqi")])),
       "high temperature paired N",sum(complete.cases(daily[,c("tmax_f","aqi")])),T("eda_06_temperature_correlations")$N[1])
verify("7",nrow(wind),"valid days",sum(wind$N),T("eda_07_wind_correlations")$N[1])
verify("8",nrow(rain),"days",sum(rain$N),outcome$N)
verify("9",sum(complete.cases(daily[,c("humidity_pct","aqi")])),"valid humidity days",
       sum(complete.cases(daily[,c("humidity_pct","aqi")])),T("eda_09_humidity_correlations")$N[1])
verify("10",sum(!is.na(daily$aqi_yesterday)),"paired days",sum(!is.na(daily$aqi_yesterday)),sum(trans$N))
verify("11",nrow(heat),"valid wind days",sum(heat$N),sum(wind$N))
verify("12",nrow(daily),"extreme days",sum(daily$aqi>200),nrow(T("eda_12_extreme_dates")))
verify("12 missing",nrow(daily),"missing-weather days",sum(daily$missing_weather),nrow(T("eda_12_missing_dates")))
verify("12 sensitivity",nrow(sensitivity),"retained subset days",sensitivity$N[sensitivity$sample=="AQI <=200"],sum(daily$aqi<=200))
verify("Correlation",324,"prior/current AQI r",C$aqi_yesterday[C[[1]]=="aqi"],T("eda_10_lag_correlations")$correlation[1])
verify("Correlation counts",324,"prior/current AQI pairs",P$aqi_yesterday[P[[1]]=="aqi"],sum(trans$N))
verify("Numerical diagnostic",nrow(mp),"model N",nrow(mp),am$N_used)
verify("Residual diagnostic",nrow(mp),"maximum residual",max(mp$residual_actual_minus_predicted),am$residual_max)
verify("LPM diagnostic",nrow(pbin),"total bin count",sum(pbin$count),lm$N_used)
default <- daily[daily$tmax_f>=40&daily$tmax_f<=115,]
verify("Explorer",nrow(daily),"default N",nrow(default),outcome$N)
verify("Explorer mean",nrow(daily),"default mean AQI",mean(default$aqi),outcome$mean_AQI)
verify("Explorer unhealthy",nrow(daily),"default unhealthy count",sum(default$unhealthy),outcome$unhealthy_days)
verify("Explorer share",nrow(daily),"default unhealthy fraction",mean(default$unhealthy),outcome$share_unhealthy)
box_marks <- nrow(boxes)+sum(lengths(boxes$outliers))
stopifnot(box_marks<5000,nrow(daily)*2<5000,nrow(mp)<5000)
# Saved supporting tables: exact data, not recalculated; use only report-relevant fields.
group <- function(x,keys) x[,c(keys,"N","mean_AQI","unhealthy_days","share_unhealthy")]
matrix_data <- function(x) { numeric <- as.matrix(x[,-1,drop=FALSE]); lapply(seq_len(nrow(numeric)),function(i) unname(numeric[i,])) }
data <- list(
  labels=book[,c("variable","label","units")],
  daily=daily,
  q1=list(bins=bins,categories=T("eda_01_categories")[,c(1,2,3,4)],outcome=outcome[,c("N","mean_AQI","median_AQI","unhealthy_days","share_unhealthy")]),
  q2=list(boxes=boxes),
  q3=group(se,"season"),
  q4=list(month=group(m,"month"),year=group(y,"year"),year_month=group(ym,c("year","month"))),
  q5=po[,c("season","defining_pollutant","N","unhealthy_days","season_days","season_unhealthy_total")],
  q6=T("eda_06_temperature_correlations"),
  q7=group(wind,"wind_band"),
  q8=group(rain,"rain_status"),
  q9=T("eda_09_humidity_correlations"),
  q10=list(transitions=group(trans,"prior_status"),correlations=T("eda_10_lag_correlations")),
  q11=group(heat,c("season","heat_band","wind_band")),
  q12=group(sensitivity,"sample"),
  correlation=list(variables=C[[1]],r=matrix_data(C),N=matrix_data(P)),
  models=list(aqi_points=mp,probability_bins=pbin,aqi_metrics=am,lpm_metrics=lm,
              aqi_coefficients=T("model_aqi_coefficients")[,c("term","estimate","standard_error","p_value")],
              lpm_coefficients=T("model_lpm_coefficients")[,c("term","estimate","standard_error","p_value")],
              confusion=T("model_lpm_confusion"),cases=T("model_case_predictions")[,1:8])
)
# Small dependency-free JSON encoder; exact double precision, no display rounding.
# Encode Unicode as JSON escapes, including control characters and surrogate pairs.
string_json <- function(x) {
  vapply(x,function(s) {
    stopifnot(!is.na(s))
    u <- utf8ToInt(enc2utf8(s))
    stopifnot(!anyNA(u))
    chars <- vapply(u,function(k) {
      if(k==34L) return('\\\"')
      if(k==92L) return('\\\\')
      if(k<32L || k>126L) {
        if(k<=65535L) return(sprintf("\\u%04x",k))
        k <- k-65536L
        return(sprintf("\\u%04x\\u%04x",55296L+k%/%1024L,56320L+k%%1024L))
      }
      intToUtf8(k)
    },character(1))
    paste0('"',paste(chars,collapse=""),'"')
  },character(1),USE.NAMES=FALSE)
}
json <- function(x) {
  if(is.data.frame(x)) {
    if(!nrow(x)) return("[]")
    return(paste0("[",paste(vapply(seq_len(nrow(x)),function(i) {
      r <- lapply(x,function(col) if(is.list(col)) col[[i]] else col[i])
      json(r)
    },character(1)),collapse=","),"]"))
  }
  if(is.list(x)) {
    if(!is.null(names(x))) return(paste0("{",paste(paste0(string_json(names(x)),":",vapply(x,json,character(1))),collapse=","),"}"))
    return(paste0("[",paste(vapply(x,json,character(1)),collapse=","),"]"))
  }
  if(!length(x)) return("[]")
  elem <- function(v) {
    if(is.na(v)) return("null")
    if(is.logical(v)) return(if(v)"true" else "false")
    if(is.numeric(v)) {stopifnot(is.finite(v));return(sprintf("%.17g",v))}
    string_json(as.character(v))
  }
  z <- vapply(x,elem,character(1))
  if(length(z)==1L) z else paste0("[",paste(z,collapse=","),"]")
}
# Outliers are list-column arrays even when empty or length one.
# File is regenerated directly from data and the existing tables.
path <- "output/interactive_data.json"
payload <- json(data)
writeLines(payload,path,useBytes=TRUE)
# Rebuild only the marked data block in the hand-authored offline page.
page <- "docs/index.html"
if (file.exists(page)) {
  html <- readLines(page,encoding="UTF-8",warn=FALSE)
  start <- which(html == '<script id="report-data" type="application/json">')
  stopifnot(length(start)==1L)
  finish <- which(seq_along(html)>start & html=="</script>")[1]
  stopifnot(!is.na(finish),finish>start,!grepl("</script",payload,ignore.case=TRUE,fixed=FALSE))
  rebuilt <- c(html[seq_len(start)],payload,html[finish:length(html)])
  writeLines(rebuilt,page,useBytes=TRUE)
  cat("Updated marked page data block:",page,"\n")
}
print(do.call(rbind,checks),row.names=FALSE)
cat("Weather boxplots:",nrow(boxes),"groups;",sum(lengths(boxes$outliers)),"outlier marks;",box_marks,"total box/outlier marks.\n")
cat("Data file:",path,"|",file.info(path)$size,"bytes\n")
