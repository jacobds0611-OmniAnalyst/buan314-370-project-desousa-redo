# Prompt 6.3, Q11 alternative explanation 1: pollution persistence.
# Student-approved comparison only. No data edits, row deletions, model fitting or inference.
d <- read.csv("data/processed/fresno_daily.csv", stringsAsFactors=FALSE, na.strings=c("", "NA"))
stopifnot(nrow(d)==1827, ncol(d)==23, all(d$unhealthy==(d$aqi>100)))
f <- d[d$season=="Fall", ]
stopifnot(nrow(f)==455)
valid <- complete.cases(f[, c("tmax_f","wind_mph","aqi_yesterday","aqi","unhealthy")])
z <- f[valid, ]
hot <- z$tmax_f>=90
calm <- z$wind_mph<5
z$weather_group <- ifelse(hot & calm,"Hot and calm",ifelse(hot & !calm,"Hot but not calm",ifelse(!hot & calm,"Calm but not hot","Neither")))
z$prior_category <- ifelse(z$aqi_yesterday>100,"Previous AQI >100","Previous AQI <=100")
groups <- c("Hot and calm","Hot but not calm","Calm but not hot")
prior <- c("Previous AQI <=100","Previous AQI >100")
rows <- list()
k <- 0L
for(p in prior) for(g in groups) {
  a <- z[z$prior_category==p & z$weather_group==g, ]
  n <- nrow(a)
  k <- k+1L
  rows[[k]] <- data.frame(prior_category=p,weather_group=g,N=n,
    mean_previous_AQI=if(n)mean(a$aqi_yesterday)else NA_real_,
    mean_today_AQI=if(n)mean(a$aqi)else NA_real_,
    unhealthy_today=sum(a$unhealthy),share_unhealthy_today=if(n)mean(a$unhealthy)else NA_real_,
    small_group=n<30,stringsAsFactors=FALSE)
}
result <- do.call(rbind,rows)
stopifnot(all(tapply(result$N,result$weather_group,sum)[groups]==c(84,49,211)))
stopifnot(sum(result$N)==sum(z$weather_group %in% groups))
write.csv(result,"output/tables/eda_11_persistence_check.csv",row.names=FALSE,na="")
cat("Fall rows:",nrow(f),"\nComplete fall rows:",nrow(z),"\nIncluded comparison rows:",sum(result$N),"\nNeither hot nor calm (outside approved comparison):",sum(z$weather_group=="Neither"),"\n")
print(result,row.names=FALSE)
