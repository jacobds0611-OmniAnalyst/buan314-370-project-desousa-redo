# Prompt 8.3: analyst-authorized linear probability model only.
# Run from repository root; no changes to raw/processed data or numeric model.
source("scripts/10_figure_style.R")
d <- read.csv("data/processed/fresno_daily.csv", stringsAsFactors=FALSE, na.strings=c("","NA"))
x <- c("aqi_yesterday","tmax_yesterday_f","wind_yesterday_mph","season")
# Existing approved codebook: 1 exactly when AQI > 100, 0 otherwise.
target <- as.integer(d$aqi > 100)
stopifnot(nrow(d)==1827,ncol(d)==23,!anyNA(target),identical(target,as.integer(d$unhealthy)))
d$unhealthy <- target # only in memory; confirm the existing target rather than changing the dataset
keep <- complete.cases(d[c("unhealthy",x)])
stopifnot(identical(keep,complete.cases(d[c("aqi",x)])),sum(keep)==1819)
z <- d[keep,c("date","unhealthy",x)]
z$season <- factor(z$season,levels=c("Spring","Winter","Summer","Fall"))
numeric <- read.csv("output/tables/model_aqi_predictions.csv",stringsAsFactors=FALSE)
stopifnot(identical(z$date,numeric$date),all(z$unhealthy==as.integer(numeric$aqi>100)),
          all(z$aqi_yesterday==numeric$aqi_yesterday),
          isTRUE(all.equal(z$tmax_yesterday_f,numeric$tmax_yesterday_f)),
          isTRUE(all.equal(z$wind_yesterday_mph,numeric$wind_yesterday_mph)),
          identical(as.character(z$season),numeric$season))
fit <- lm(unhealthy ~ aqi_yesterday + tmax_yesterday_f + wind_yesterday_mph + season,
          data=z,na.action=na.fail,contrasts=list(season=contr.treatment(levels(z$season),base=1)))
stopifnot(nobs(fit)==1819,fit$rank==7L)
s <- summary(fit); b <- coef(fit); p <- unname(fitted(fit))
# Retain full precision, including estimates outside [0,1]. Fixed assignment cutoff.
pred <- as.integer(p>=0.5)
n <- nrow(z); yes <- sum(z$unhealthy); no <- n-yes
tn <- sum(pred==0 & z$unhealthy==0); fp <- sum(pred==1 & z$unhealthy==0)
fn <- sum(pred==0 & z$unhealthy==1); tp <- sum(pred==1 & z$unhealthy==1)
below <- sum(p<0); above <- sum(p>1)
stopifnot(tn+fp+fn+tp==n, fn+tp==yes, tn+fp==no,
          abs(mean(p)-mean(z$unhealthy))<1e-12)
est <- data.frame(term=names(b),estimate=unname(b),standard_error=s$coefficients[,2],
                  t_statistic=s$coefficients[,3],p_value=s$coefficients[,4],row.names=NULL)
ci <- confint(fit); est$lower_95 <- ci[,1]; est$upper_95 <- ci[,2]
metrics <- data.frame(N_total=nrow(d),N_used=n,N_excluded=sum(!keep),actual_yes=yes,actual_no=no,
  actual_yes_share=yes/n,mean_predicted_probability=mean(p),R_squared=s$r.squared,
  adjusted_R_squared=s$adj.r.squared,predicted_min=min(p),predicted_max=max(p),
  below_zero=below,below_zero_share=below/n,above_one=above,above_one_share=above/n,
  outside_range=below+above,outside_range_share=(below+above)/n,cutoff=0.5,
  correct=tn+tp,accuracy=(tn+tp)/n,majority_class=ifelse(no>=yes,0,1),
  majority_correct=max(no,yes),majority_accuracy=max(no,yes)/n,
  sensitivity=tp/yes,specificity=tn/no)
conf <- data.frame(actual=c(0,1),predicted_no=c(tn,fn),predicted_yes=c(fp,tp),
                   actual_total=c(no,yes))
predictions <- data.frame(z,predicted_probability=p,predicted_unhealthy=pred)
excl <- read.csv("output/tables/model_aqi_exclusions.csv",stringsAsFactors=FALSE)
stopifnot(identical(d$date[!keep],excl$date))
excluded <- data.frame(date=excl$date,unhealthy=target[!keep],reason=excl$reason)
write.csv(est,"output/tables/model_lpm_coefficients.csv",row.names=FALSE)
write.csv(metrics,"output/tables/model_lpm_metrics.csv",row.names=FALSE)
write.csv(conf,"output/tables/model_lpm_confusion.csv",row.names=FALSE)
write.csv(predictions,"output/tables/model_lpm_predictions.csv",row.names=FALSE)
write.csv(excluded,"output/tables/model_lpm_exclusions.csv",row.names=FALSE)
# Shared bin boundaries and axes; within-group percentages show distributions despite unequal group size.
br <- seq(floor(min(c(p,0))*10)/10,ceiling(max(c(p,1))*10)/10,by=.1)
h <- lapply(0:1,function(k)hist(p[z$unhealthy==k],breaks=br,plot=FALSE,include.lowest=TRUE))
pct <- lapply(1:2,function(i)100*h[[i]]$counts/sum(h[[i]]$counts))
bins <- do.call(rbind,lapply(1:2,function(i)data.frame(actual=i-1,lower=br[-length(br)],
  upper=br[-1],count=h[[i]]$counts,group_n=sum(h[[i]]$counts),percent=pct[[i]])))
stopifnot(sum(bins$count)==n)
write.csv(bins,"output/tables/model_lpm_probability_bins.csv",row.names=FALSE)
save_figure("model_lpm_probabilities_by_actual",function(){
  figstyle(mfrow=c(2,1),mar=c(3.1,4.4,2.1,.9),oma=c(4.1,0,4.0,0))
  ymax <- ceiling(max(unlist(pct))/5)*5
  for(i in 1:2){
    plot(NA,xlim=range(br),ylim=c(0,ymax),xaxs="i",yaxs="i",xlab="",ylab="Share of group (%)",
         xaxt="n",main=if(i==1)sprintf("Actual AQI <= 100 (n = %s)",format(no,big.mark=",")) else sprintf("Actual AQI > 100 (n = %s)",format(yes,big.mark=",")))
    axis(1,at=seq(ceiling(min(br)*2)/2,floor(max(br)*2)/2,by=.5))
    grid(nx=NA,ny=NULL,col=grid_col,lty=1)
    rect(br[-length(br)],0,br[-1],pct[[i]],col=pal$unhealthy[i],border="white")
    abline(v=c(0,1),col=neutral,lty=3,lwd=1.2);abline(v=.5,col=ink,lty=2,lwd=1.5)
  }
  mtext("Raw fitted probability (not capped)",side=1,outer=TRUE,line=2.5,cex=.85,col=ink)
  heading("Predicted probability by actual air quality status",sprintf("N = %s; dashed line = 0.5 cutoff; dotted lines = 0 and 1. Percentages within actual groups; raw fitted values.",format(n,big.mark=",")))
},6.5)
print(est,row.names=FALSE); print(metrics,row.names=FALSE); print(conf,row.names=FALSE)
cat("Verified: mean fitted probability equals observed yes share; dates and predictors match numeric model.\n")