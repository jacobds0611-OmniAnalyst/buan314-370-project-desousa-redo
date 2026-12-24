# Prompt 6.3, Q11 alternative explanation 3: extreme AQI sensitivity.
# Approved temporary analysis subset; no changes to processed data or previous results.
d <- read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
stopifnot(nrow(d)==1827,ncol(d)==23,all(d$unhealthy==(d$aqi>100)))
f <- d[d$season=="Fall",]
stopifnot(nrow(f)==455)
valid <- complete.cases(f[,c("tmax_f","wind_mph","aqi","unhealthy")])
z <- f[valid,]
hot <- z$tmax_f>=90; calm <- z$wind_mph<5
z$weather_group <- ifelse(hot&calm,"Hot and calm",ifelse(hot&!calm,"Hot but not calm",ifelse(!hot&calm,"Calm but not hot","Neither")))
groups <- c("Hot and calm","Hot but not calm","Calm but not hot")
denoms <- table(factor(z$weather_group,levels=groups))
stopifnot(all(as.integer(denoms)==c(84,49,211)))
rows <- list();k <- 0L
for(g in groups) {
  a <- z[z$weather_group==g,]; b <- a[a$aqi<=200,]
  e <- sum(a$aqi>200)
  for(sample in c("All observations","AQI <=200 only")) {
    q <- if(sample=="All observations")a else b
    n <- nrow(q); k <- k+1L
    rows[[k]] <- data.frame(weather_group=g,sample=sample,N=n,
      extreme_days_original=e,extreme_days_excluded=if(sample=="All observations")0 else e,
      mean_AQI=if(n)mean(q$aqi)else NA_real_,
      median_AQI=if(n)median(q$aqi)else NA_real_,
      unhealthy_days=sum(q$unhealthy),
      share_unhealthy=if(n)mean(q$unhealthy)else NA_real_,
      small_group=n<30,stringsAsFactors=FALSE)
  }
  stopifnot(nrow(a)-nrow(b)==e,sum(a$unhealthy)-sum(b$unhealthy)==e)
}
result <- do.call(rbind,rows)
all <- result[result$sample=="All observations",]
sens <- result[result$sample=="AQI <=200 only",]
pairs <- combn(groups,2,simplify=FALSE)
gaps <- do.call(rbind,lapply(pairs,function(p){
  a<-all$mean_AQI[match(p,all$weather_group)]
  b<-sens$mean_AQI[match(p,sens$weather_group)]
  data.frame(group_1=p[1],group_2=p[2],gap_all=a[1]-a[2],gap_sensitivity=b[1]-b[2],
    change_signed_gap=(b[1]-b[2])-(a[1]-a[2]),
    change_absolute_gap=abs(b[1]-b[2])-abs(a[1]-a[2]))
}))
write.csv(result,"output/tables/eda_11_extreme_sensitivity_check.csv",row.names=FALSE,na="")
write.csv(gaps,"output/tables/eda_11_extreme_sensitivity_gaps.csv",row.names=FALSE,na="")
cat("Fall observations:",nrow(f),"\nComplete:",nrow(z),"\nCompared before:",sum(all$N),"\nCompared after:",sum(sens$N),"\nExtreme observations excluded in comparison:",sum(sens$extreme_days_excluded),"\n")
print(result,row.names=FALSE)
print(gaps,row.names=FALSE)
