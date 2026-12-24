# Prompt 8.4: three analyst-approved hypothetical cases.
# Use accepted coefficient tables; no refitting or data changes.
num <- read.csv("output/tables/model_aqi_coefficients.csv",stringsAsFactors=FALSE)
bin <- read.csv("output/tables/model_lpm_coefficients.csv",stringsAsFactors=FALSE)
b_aqi <- setNames(num$estimate,num$term)
b_lpm <- setNames(bin$estimate,bin$term)
d <- read.csv("output/tables/model_aqi_predictions.csv",stringsAsFactors=FALSE)
lpm <- read.csv("output/tables/model_lpm_predictions.csv",stringsAsFactors=FALSE)
stopifnot(nrow(d)==1819,identical(d$date,lpm$date))
lev <- c("Spring","Winter","Summer","Fall")
cases <- data.frame(case_id=1:3,
 case_name=c("Lower-concern morning","Potentially concerning hot day","Continued poor air quality"),
 aqi_yesterday=c(50,100,150),tmax_yesterday_f=c(70,100,95),wind_yesterday_mph=c(7,4,3),
 season=factor(c("Spring","Summer","Fall"),levels=lev))
make_X <- function(z) {
  z$season <- factor(z$season,levels=lev)
  model.matrix(~aqi_yesterday+tmax_yesterday_f+wind_yesterday_mph+season,data=z,
      contrasts.arg=list(season=contr.treatment(lev,base=1)))
}
X <- make_X(cases)
stopifnot(identical(colnames(X),names(b_aqi)),identical(colnames(X),names(b_lpm)))
# Confirm coefficients reproduce saved predictions on the existing fitting sample.
Xd <- make_X(d)
stopifnot(max(abs(drop(Xd %*% b_aqi)-d$predicted_AQI))<1e-10,
          max(abs(drop(Xd %*% b_lpm)-lpm$predicted_probability))<1e-10)
pa <- drop(X %*% b_aqi); pb <- drop(X %*% b_lpm)
numeric_names <- c("aqi_yesterday","tmax_yesterday_f","wind_yesterday_mph")
outside <- function(row,ref) {
  flags <- numeric_names[vapply(numeric_names,function(v)row[[v]]<min(ref[[v]]) || row[[v]]>max(ref[[v]]),logical(1))]
  if (!(as.character(row$season) %in% ref$season)) flags <- c(flags,"season")
  if(length(flags)) paste(flags,collapse="; ") else "None"
}
flags <- vapply(1:nrow(cases),function(i)outside(cases[i,],d),character(1))
season_flags <- vapply(1:nrow(cases),function(i)outside(cases[i,],d[d$season==as.character(cases$season[i]),]),character(1))
result <- data.frame(cases,predicted_AQI=pa,predicted_probability_raw=pb,
 probability_outside_0_1=pb<0|pb>1,overall_predictors_outside_range=flags,
 seasonal_predictors_outside_range=season_flags)
# One worked case for both models: independent direct coefficient substitution.
i <- 2
manual <- function(b) {
  c(intercept=unname(b["(Intercept)"]),
    prior_AQI=unname(b["aqi_yesterday"]*100),
    prior_high_F=unname(b["tmax_yesterday_f"]*100),
    prior_wind_mph=unname(b["wind_yesterday_mph"]*4),
    season_Summer=unname(b["seasonSummer"]))
}
ma <- manual(b_aqi); mb <- manual(b_lpm)
stopifnot(abs(sum(ma)-pa[i])<1e-12,abs(sum(mb)-pb[i])<1e-12)
check <- data.frame(case_id=2,term=c(names(ma),"manual_total","matrix_prediction"),
 numeric_AQI=c(ma,sum(ma),pa[i]),linear_probability=c(mb,sum(mb),pb[i]))
ref_ranges <- data.frame(predictor=numeric_names,minimum=vapply(d[numeric_names],min,numeric(1)),
 maximum=vapply(d[numeric_names],max,numeric(1)),N=nrow(d),row.names=NULL)
write.csv(result,"output/tables/model_case_predictions.csv",row.names=FALSE)
write.csv(check,"output/tables/model_case_equation_check.csv",row.names=FALSE)
write.csv(ref_ranges,"output/tables/model_case_predictor_ranges.csv",row.names=FALSE)
print(result,row.names=FALSE); print(check,row.names=FALSE);print(ref_ranges,row.names=FALSE)
cat("Verified: both models reproduced from accepted coefficients; Case 2 arithmetic matches both matrix predictions.\n")