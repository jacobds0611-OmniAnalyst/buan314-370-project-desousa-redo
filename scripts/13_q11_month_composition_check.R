# Prompt 6.3, Q11 alternative explanation 2: within-fall month composition.
# Student-approved descriptive check only. No changes to analytical data or prior outputs.
d <- read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
stopifnot(nrow(d)==1827,ncol(d)==23,all(d$unhealthy==(d$aqi>100)))
f <- d[d$season=="Fall",]
stopifnot(nrow(f)==455,all(f$month %in% 9:11))
valid <- complete.cases(f[,c("month","tmax_f","wind_mph","aqi","unhealthy")])
z <- f[valid,]
hot <- z$tmax_f>=90; calm <- z$wind_mph<5
z$weather_group <- ifelse(hot&calm,"Hot and calm",ifelse(hot&!calm,"Hot but not calm",ifelse(!hot&calm,"Calm but not hot","Neither")))
groups <- c("Hot and calm","Hot but not calm","Calm but not hot")
denoms <- table(factor(z$weather_group,levels=groups))
stopifnot(all(as.integer(denoms)==c(84,49,211)))
rows <- list(); k <- 0L
for(m in 9:11) for(g in groups) {
  a <- z[z$month==m & z$weather_group==g,]
  n <- nrow(a); k <- k+1L; total <- as.integer(denoms[g])
  rows[[k]] <- data.frame(month=month.name[m],weather_group=g,N=n,
    mean_AQI=if(n)mean(a$aqi)else NA_real_,
    unhealthy_days=sum(a$unhealthy),
    share_unhealthy=if(n)mean(a$unhealthy)else NA_real_,
    mean_high_temp_F=if(n)mean(a$tmax_f)else NA_real_,
    mean_wind_mph=if(n)mean(a$wind_mph)else NA_real_,
    group_fall_total=total,share_of_group_fall=n/total,
    small_group=n<30,zero_observations=n==0,stringsAsFactors=FALSE)
}
result <- do.call(rbind,rows)
stopifnot(nrow(result)==9,sum(result$N)==344,
  all(abs(tapply(result$share_of_group_fall,result$weather_group,sum)-1)<1e-10))
write.csv(result,"output/tables/eda_11_month_composition_check.csv",row.names=FALSE,na="")
cat("Fall observations:",nrow(f),"\nComplete:",nrow(z),"\nComparison group observations:",sum(result$N),"\nNeither:",sum(z$weather_group=="Neither"),"\n")
print(result,row.names=FALSE)
