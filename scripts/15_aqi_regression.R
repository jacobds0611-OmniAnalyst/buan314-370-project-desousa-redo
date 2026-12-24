# Prompt 8.2: analyst-approved initial numeric AQI OLS regression only.
# Run from repository root. No modifications to processed or raw data.
source("scripts/10_figure_style.R")
d <- read.csv("data/processed/fresno_daily.csv", stringsAsFactors=FALSE, na.strings=c("","NA"))
x <- c("aqi_yesterday","tmax_yesterday_f","wind_yesterday_mph","season")
stopifnot(nrow(d)==1827,ncol(d)==23,all(d$unhealthy==as.integer(d$aqi>100)))
keep <- complete.cases(d[c("aqi",x)])
keep_binary <- complete.cases(d[c("unhealthy",x)])
stopifnot(identical(keep,keep_binary),sum(keep)==1819)
z <- d[keep,c("date","aqi",x)]
z$season <- factor(z$season,levels=c("Spring","Winter","Summer","Fall"))
stopifnot(!anyNA(z$season))
fit <- lm(aqi ~ aqi_yesterday + tmax_yesterday_f + wind_yesterday_mph + season,
          data=z,na.action=na.fail,contrasts=list(season=contr.treatment(levels(z$season),base=1)))
stopifnot(nobs(fit)==1819,fit$rank==7L)
b <- coef(fit); s <- summary(fit); pred <- unname(fitted(fit)); err <- z$aqi-pred
stopifnot(isTRUE(all.equal(err,unname(resid(fit)))))
est <- data.frame(term=names(b),estimate=unname(b),standard_error=s$coefficients[,2],
                  t_statistic=s$coefficients[,3],p_value=s$coefficients[,4],row.names=NULL)
ci <- confint(fit);est$lower_95 <- ci[,1];est$upper_95 <- ci[,2]
rmse <- sqrt(mean(err^2))
met <- data.frame(N_total=nrow(d),N_used=nrow(z),N_excluded=sum(!keep),R_squared=s$r.squared,
 adjusted_R_squared=s$adj.r.squared,RMSE_AQI_points=rmse,mean_error=mean(err),
 mean_absolute_error=mean(abs(err)),actual_min=min(z$aqi),actual_max=max(z$aqi),
 predicted_min=min(pred),predicted_max=max(pred),residual_min=min(err),residual_max=max(err))
excluded<-d[!keep,c("date","aqi",x)]
excluded$reason<-ifelse(is.na(excluded$aqi_yesterday),"First date lacks all previous-day measurements","Missing previous-day wind")
predictions <- data.frame(z,predicted_AQI=pred,residual_actual_minus_predicted=err)
# Three fixed dates selected before inspecting model predictions.
dates <- c("2020-01-02","2022-04-01","2024-09-01")
k <- match(dates,z$date);stopifnot(!anyNA(k))
v <- z[k,]
season_effect <- ifelse(v$season=="Spring",0,b[paste0("season",v$season)])
check <- data.frame(v,intercept=unname(b[1]),AQI_term=unname(b["aqi_yesterday"]*v$aqi_yesterday),
 temp_term=unname(b["tmax_yesterday_f"]*v$tmax_yesterday_f),
 wind_term=unname(b["wind_yesterday_mph"]*v$wind_yesterday_mph),season_term=unname(season_effect))
check$manual_prediction <- with(check,intercept+AQI_term+temp_term+wind_term+season_term)
check$R_prediction <- unname(predict(fit,newdata=v))
stopifnot(isTRUE(all.equal(check$manual_prediction,check$R_prediction,tolerance=1e-12)))
cat("Equation verification passed for all three dates.\n")
write.csv(est,"output/tables/model_aqi_coefficients.csv",row.names=FALSE)
write.csv(met,"output/tables/model_aqi_metrics.csv",row.names=FALSE)
write.csv(predictions,"output/tables/model_aqi_predictions.csv",row.names=FALSE)
write.csv(excluded,"output/tables/model_aqi_exclusions.csv",row.names=FALSE,na="")
write.csv(check,"output/tables/model_aqi_equation_check.csv",row.names=FALSE)
# Standard project palette, source caption, static PNG and vector PDF.
save_figure("model_aqi_predicted_vs_actual",function(){
  figstyle(mar=c(4.2,4.3,1.4,.8),oma=c(3,0,4,0))
  rng<-range(c(0,z$aqi,pred));lim<-c(floor(rng[1]/50)*50,ceiling(rng[2]/50)*50)
  par(pty="s"); plot(z$aqi,pred,type="n",xlim=lim,ylim=lim,asp=1,xaxs="i",yaxs="i",xlab="Actual AQI (points)",ylab="Predicted AQI (points)")
  grid(col=grid_col,lty=1);abline(a=0,b=1,lty=2,col=ink,lwd=1.5)
  points(z$aqi,pred,pch=16,cex=.57,col=adjustcolor(pal$unhealthy[1],alpha.f=.42))
  legend("topleft",c("Exact prediction (45-degree line)","In-sample fitted values"),lty=c(2,NA),pch=c(NA,16),col=c(ink,pal$unhealthy[1]),bty="n",cex=.73)
  heading("Predicted and actual daily AQI for the initial regression",sprintf("N = %s; R-squared = %.3f; RMSE = %.2f AQI points. In-sample fit; 8 dates excluded for missing predictors.",format(nrow(z),big.mark=","),s$r.squared,rmse))
},6.3)
save_figure("model_aqi_residuals",function(){
  figstyle(mar=c(4.2,4.3,1.4,.8),oma=c(3,0,4,0))
  yr<-max(abs(err))*1.06
  plot(pred,err,type="n",ylim=c(-yr,yr),xlab="Predicted AQI (points)",ylab="Actual minus predicted AQI (points)")
  grid(col=grid_col,lty=1);abline(h=0,lty=2,col=ink,lwd=1.5)
  points(pred,err,pch=16,cex=.57,col=adjustcolor(pal$unhealthy[1],alpha.f=.42))
  heading("Regression prediction errors versus fitted AQI","N = 1,819; positive errors are underpredictions, negative errors are overpredictions. In-sample diagnostic.")
},5.2)
print(est,row.names=FALSE);print(met,row.names=FALSE);print(check,row.names=FALSE)
