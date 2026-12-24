# Part 7.2: Figure prototypes for the twelve approved questions. No data modifications.
source("scripts/10_figure_style.R")
write_palette()
save_palette_sample()
d<-read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
d$date<-as.Date(d$date)
stopifnot(nrow(d)==1827,ncol(d)==23)
tab<-function(q)read.csv(file.path("output/tables",q),stringsAsFactors=FALSE,check.names=FALSE)
book<-read.csv("documentation/codebook.csv",stringsAsFactors=FALSE)
lab<-function(v){
  i<-match(v,book$variable); a<-book$label[i]; u<-book$units[i]
  if(u %in% c("category","year","month 1-12","ISO date","0/1"))a else paste0(a," (",u,")")
}
N<-nrow(d); seasons<-names(pal$season)
aqilab<-lab("aqi")
rate_label<-"Days with AQI >100 (%)"
pct<-function(x)sprintf("%.1f%%",100*x)
group_nums<-function(x) paste0(x$unhealthy_days,"/",x$N)
group_plot<-function(x,labels,colors,mode=c("mean","share"),main="",ylim=NULL,cex=.73) {
  mode<-match.arg(mode); y<-if(mode=="mean")x$mean_AQI else 100*x$share_unhealthy
  lim<-if(is.null(ylim))c(0,max(y)*1.28+if(max(y)==0)1 else 0) else ylim
  bx<-barplot(y,names.arg=paste0(labels,"\nN=",x$N),col=colors,border=NA,ylim=lim,
      axes=FALSE,cex.names=cex,ylab=if(mode=="mean")"Mean daily AQI (points)"else rate_label,main=main)
  yt<-pretty(lim);yt<-yt[yt>=0&yt<=lim[2]]
  abline(h=yt,col=grid_col,lwd=.65); # redraw bars above grid
  rect(bx-.5,0,bx+.5,y,col=colors,border=NA)
  axis(2,at=yt);abline(h=0,col=ink)
  val<-if(mode=="mean")sprintf("%.1f",y)else paste0(sprintf("%.1f%%",y),"\n",group_nums(x))
  text(bx,y,labels=val,pos=3,offset=.22,cex=.70,col=ink,xpd=NA)
}
scatter<-function(x,y,xlab,main="",color=neutral,ylim=c(0,350),xlim=range(x,na.rm=TRUE),addcor=TRUE){
  ok<-complete.cases(x,y); x<-x[ok];y<-y[ok]
  plot(x,y,type="n",xlab=xlab,ylab="Daily AQI (points)",main=main,ylim=ylim,xlim=xlim)
  grid(col=grid_col,lty=1);abline(h=100,lty=2,lwd=1,col=pal$unhealthy[2])
  points(x,y,pch=16,col=adjustcolor(rep(color,length.out=length(ok))[ok],alpha.f=.38),cex=.62)
  if(addcor)legend("topleft",legend=sprintf("r = %.3f | N = %s",cor(x,y),format(length(y),big.mark=",")),bty="n",cex=.76,text.col=ink)
}
# Figure 1: distribution and threshold, explicit count.
save_figure("eda_01_aqi_distribution",function(){
  figstyle(mfrow=c(1,1),mar=c(4,4.2,1,1))
  h<-hist(d$aqi,breaks=seq(0,360,10),plot=FALSE)
  plot(h,col=ifelse(h$mids>100,pal$unhealthy[2],pal$unhealthy[1]),border="white",main="",xlab=aqilab,ylab="Number of days",xlim=c(20,360),ylim=c(0,max(h$counts)*1.15))
  abline(v=100,col=ink,lty=2,lwd=1.4)
  legend("topright",c("AQI <=100: 1,439 days","AQI >100: 388 days (21.2%)"),fill=pal$unhealthy,border=NA,bty="n",cex=.79)
  heading("I found that most days had moderate air quality, with an average AQI of 78.","N = 1,827; 10-point bins, with right endpoints included; 1,056 Moderate days (57.8%).")
},4.6)
# Figure 2: boxplots by season for five measures, valid sample sizes under each group.
save_figure("eda_02_weather_by_season",function(){
  figstyle(mfrow=c(3,2),mar=c(3.6,3.9,2,.6),oma=c(3,0,4,0))
  vs<-c("tmax_f","tmin_f","wind_mph","humidity_pct","precip_in")
  for(v in vs){
    z<-lapply(seasons,function(s)d[d$season==s,v]);nn<-sapply(z,function(x)sum(!is.na(x)))
    boxplot(z,names=paste0(substr(seasons,1,3),"\n",nn),col=pal$season,border=ink,
            main=if(v=="humidity_pct")"Relative humidity (%)"else lab(v),xlab="",ylab="",cex.axis=.73,outline=TRUE,pch=16,cex=.35)
    grid(nx=NA,col=grid_col,lty=1)
  }
  plot.new();text(.08,.9,"How to read the plots",adj=c(0,1),font=2,cex=.9,col=ink)
  text(.08,.68,"Boxes: middle 50%\nLine: median\nPoints: beyond whiskers\nNumbers: valid N",adj=c(0,1),cex=.78,col=neutral)
  heading("This supported my expectations about seasonal weather differences and showed how much weather conditions change throughout the year.","N = 1,827 dates; missing values omitted only for their own measurement.")
},8.0)
# Figure 3: direct comparison of two outcomes.
save_figure("eda_03_seasonal_outcomes",function(){
  a<-tab("eda_03_season.csv");a<-a[match(seasons,a$season),]
  figstyle(mfrow=c(2,1),mar=c(3.6,4.3,1.8,.8),oma=c(3,0,4,0))
  group_plot(a,seasons,pal$season,"mean","Mean AQI",c(0,125))
  group_plot(a,seasons,pal$season,"share","Share of unhealthy days",c(0,47))
  heading("Fall had the highest average AQI, summer had the highest share of unhealthy days, and spring had the best air quality.","N = 1,827; threshold AQI >100; rate labels show unhealthy days / days in season.")
},6.75)
# Figure 4: month and year patterns on separate scales; show exact values with counts in data table.
save_figure("eda_04_month_and_year",function(){
  m<-tab("eda_04_month.csv");y<-tab("eda_04_year.csv")
  figstyle(mfrow=c(2,2),mar=c(3.2,3.5,2.0,.6),oma=c(3.2,0,4.0,0))
  for(outcome in c("mean","share")){
    for(a in list(m,y)){
      monthly<-"month"%in%names(a); xx<-if(monthly)a$month else a$year
      v<-if(outcome=="mean")a$mean_AQI else 100*a$share_unhealthy
      ylim<-if(outcome=="mean")c(0,120)else c(0,52)
      plot(xx,v,type="n",xaxt="n",ylim=ylim,xlim=if(monthly)c(.7,12.3)else c(min(xx)-.45,max(xx)+.45),xlab="",ylab=if(outcome=="mean")"Mean AQI (points)"else "AQI >100 (%)",main=if(monthly)"Calendar month"else"Calendar year")
      grid(col=grid_col,lty=1);lines(xx,v,col=pal$unhealthy[1],lwd=2);points(xx,v,pch=16,col=pal$unhealthy[1],cex=.7)
      if(monthly)axis(1,at=seq(1,11,2),labels=month.abb[seq(1,11,2)],cex.axis=.72)else axis(1,at=xx,labels=xx,cex.axis=.72)
      if(!monthly)text(xx,v,labels=if(outcome=="mean")sprintf("%.1f",v)else sprintf("%.1f%%",v),pos=3,cex=.7,col=ink)
      if(monthly){k<-which.max(v); text(xx[k],v[k],labels=paste(month.abb[xx[k]],if(outcome=="mean")sprintf("%.1f",v[k])else sprintf("%.1f%%",v[k])),pos=3,cex=.69,col=ink)}
    }
  }
  heading("I found that September was the worst month for air quality, with an average AQI of 103 and 43.3% unhealthy days (65 out of 150).","N = 1,827; month N = 142-155; year N = 365-366. Exact group counts: EDA 04 tables.")
},6.5)
# Figure 5: composition of defining pollutant in all and unhealthy days. Direct count labels.
save_figure("eda_05_pollutant_by_season",function(){
  a<-tab("eda_05_season_pollutant.csv")
  k<-names(pal$defining_pollutant)
  mat<-function(v){m<-matrix(0,nrow=length(k),ncol=length(seasons),dimnames=list(k,seasons));m[cbind(match(a$defining_pollutant,k),match(a$season,seasons))]<-a[[v]];m}
  figstyle(mfrow=c(2,1),mar=c(3.5,4.4,2,.8),oma=c(3.4,0,4,0))
  for(v in c("N","unhealthy_days")){
    m<-mat(v);n<-colSums(m);p<-sweep(m,2,n,"/")*100
    bp<-barplot(p,col=pal$defining_pollutant,border="white",names.arg=paste0(seasons,"\nN=",n,ifelse(n<30,"*","")),ylim=c(0,130),
                yaxt="n",ylab="Share of days (%)",main=if(v=="N")"All observed days"else"Days with AQI >100",cex.names=.8)
    axis(2,at=seq(0,100,20))
    mids<-apply(p,2,cumsum)-p/2
    for(i in seq_len(nrow(p)))for(j in seq_len(ncol(p)))if(p[i,j]>=17)text(bp[j],mids[i,j],paste0(k[i],"\n",m[i,j]),cex=.65,col=if(i==1)"white"else ink)
    legend(mean(range(bp)),128,legend=k,fill=pal$defining_pollutant,bty="n",horiz=TRUE,cex=.72,xjust=.5,yjust=1)
  }
  heading("I found that ozone was the main pollutant during the summer, accounting for 85% of summer days (391 out of 460).","N = 1,827 all days; 388 unhealthy days. * N <30. Segment labels are counts; all counts in EDA 05 tables.")
},7.0)
# Figure 6: high and low temp association on same y scale, same-day descriptive only.
save_figure("eda_06_temperature_and_aqi",function(){
  figstyle(mfrow=c(2,1),mar=c(3.8,4.3,1.4,.8),oma=c(3,0,4,0))
  scatter(d$tmax_f,d$aqi,lab("tmax_f"),"Daily high temperature",color=pal$unhealthy[1])
  scatter(d$tmin_f,d$aqi,lab("tmin_f"),"Daily low temperature",color=pal$unhealthy[1])
  heading("I found a positive relationship between daily high temperatures and AQI, with a correlation of 0.405 across 1,827 observations.","N = 1,827 paired days in each panel; dashed line: AQI 100. Association, not causation.")
},6.7)
# Figure 7: ordered wind bands.
save_figure("eda_07_wind_and_aqi",function(){
  a<-tab("eda_07_wind_band.csv");a<-a[match(names(pal$wind_band),a$wind_band),]; labels<-c("Calm <5 mph","Light 5-<10 mph","Breezy >=10 mph")
  figstyle(mfrow=c(2,1),mar=c(3.6,4.4,1.6,.8),oma=c(3,0,4,0))
  group_plot(a,labels,pal$wind_band,"mean","Mean AQI",c(0,112))
  group_plot(a,labels,pal$wind_band,"share","Share of unhealthy days",c(0,38))
  heading("Higher wind speeds were associated with lower average AQI and a smaller percentage of unhealthy days.","N = 1,820 valid wind days; 7 missing wind measurements; rate labels show unhealthy count / group N.")
},6.5)
# Figure 8: dry vs rain.
save_figure("eda_08_rain_and_aqi",function(){
  a<-tab("eda_08_rain.csv");a<-a[match(names(pal$rain_day),a$rain_status),]
  figstyle(mfrow=c(1,2),mar=c(4,4.1,1.7,.8),oma=c(3.2,0,4,0))
  group_plot(a,a$rain_status,pal$rain_day,"mean","Mean AQI",c(0,107))
  group_plot(a,a$rain_status,pal$rain_day,"share","Unhealthy days",c(0,34))
  heading("I found that dry days had an average AQI of 81.6 across 1,632 days, compared to 47.6 across 195 rainy days.","N = 1,827 days; rain means measurable precipitation >0 inches. Rate labels give unhealthy count / group N.")
},4.8)
# Figure 9: faceted relationship across season, shared axes.
save_figure("eda_09_humidity_by_season",function(){
  figstyle(mfrow=c(2,2),mar=c(3.7,3.7,1.5,.6),oma=c(3,0,4,0))
  for(s in seasons){a<-d[d$season==s,];scatter(a$humidity_pct,a$aqi,"Relative humidity (%)",s,pal$season[s],xlim=c(0,100))}
  heading("The results showed that the relationship was much stronger during certain seasons than others.","N = 1,823 valid humidity days; 4 missing. Same axes in all panels; dashed line: AQI 100.")
},6.25)
# Figure 10: persistence and conditional rates.
save_figure("eda_10_previous_aqi",function(){
  a<-tab("eda_10_transitions.csv")
  # explicit order, independent of table sorting
  a<-a[match(c("Previous day AQI <=100","Previous day AQI >100"),a$prior_status),]
  figstyle(mfrow=c(2,1),mar=c(3.9,4.4,1.7,.8),oma=c(3,0,4,0))
  scatter(d$aqi_yesterday,d$aqi,"Previous calendar day's AQI (points)","AQI on consecutive days",color=pal$unhealthy[1],xlim=c(0,350))
  abline(v=100,col=neutral,lty=2)
  group_plot(a,c("Prior AQI <=100","Prior AQI >100"),pal$unhealthy,"share","Today's unhealthy share",c(0,87))
  heading("I found a strong positive relationship between yesterday's AQI and today's AQI, with an overall correlation of 0.785 across 1,826 observations.","N = 1,826 paired days; January 1, 2020 has no prior day in the dataset.")
},6.6)
# Figure 11: group heat maps; no-obs cells are explicitly NA, N<30 flagged.
save_figure("eda_11_heat_wind_season",function(){
  a<-tab("eda_11_heat_wind_season.csv")
  rowlab<-unlist(lapply(seasons,function(s)paste(s,c("<90 F",">=90 F"))))
  wind<-names(pal$wind_band)
  # column order needs group table's heat_band string
  hlabel<-ifelse(grepl("^90",a$heat_band),">=90 F","<90 F")
  ix<-cbind(match(paste(a$season,hlabel),rowlab),match(a$wind_band,wind))
  n<-matrix(0,8,3);m<-p<-matrix(NA_real_,8,3);b<-matrix(0,8,3)
  n[ix]<-a$N;m[ix]<-a$mean_AQI;p[ix]<-100*a$share_unhealthy;b[ix]<-a$unhealthy_days
  figstyle(mfrow=c(1,2),mar=c(3.7,5,3,.5),oma=c(3.5,0,4.2,0))
  ramp<-colorRampPalette(c("#FFFFFF","#B8D4E8","#0072B2"))(101)
  for(kind in c("mean","rate")){
    z<-if(kind=="mean")m else p; maxval<-if(kind=="mean")150 else 100
    plot.new();plot.window(xlim=c(.5,3.5),ylim=c(.5,8.5),xaxs="i",yaxs="i")
    axis(2,at=8:1,labels=rowlab,las=1,tick=FALSE,cex.axis=.69)
    axis(1,at=1:3,labels=c("Calm\n<5","Light\n5-<10","Breezy\n>=10"),tick=FALSE,cex.axis=.65)
    title(main=if(kind=="mean")"Mean AQI (points)"else"AQI >100 (%)",cex.main=.82)
    for(i in 1:8)for(j in 1:3){
      v<-z[i,j];cval<-if(is.na(v))missing_col else ramp[1+min(100,round(100*v/maxval))]
      rect(j-.5,8.5-i,j+.5,9.5-i,col=cval,border="white")
      s<-if(is.na(v))"No days" else paste0(sprintf(if(kind=="mean")"%.1f"else"%.1f%%",v),"\n",if(kind=="mean")paste0("N=",n[i,j])else paste0(b[i,j],"/",n[i,j]),if(n[i,j]<30)"*"else"")
      text(j,9-i,s,cex=.63,col=if(!is.na(v)&&v/maxval>.67)"white"else ink)
    }
    mtext("Wind speed (mph)",side=1,line=2.6,cex=.7,col=ink)
  }
  heading("I found that hot and calm days during the fall had particularly poor air quality.","N = 1,820 valid wind days. * N <30; gray = no observed days (not 0% risk). Heat defined by daily high temperature.")
},6.0)
# Figure 12: 11 spikes plus missing measurements and sensitivity comparison.
save_figure("eda_12_extreme_and_missing",function(){
  a<-tab("eda_12_extreme_sensitivity.csv"); a<-a[a$scope=="All dates",]
  figstyle(mfrow=c(2,1),mar=c(4,4.3,1.8,.8),oma=c(3.5,0,4,0))
  plot(d$date,d$aqi,type="l",col=adjustcolor(neutral,.6),xlab="Calendar day",ylab="Daily AQI (points)",main="Observed AQI spikes; weather missingness")
  grid(col=grid_col,lty=1);abline(h=200,col=pal$unhealthy[2],lty=2)
  k<-d$aqi>200; points(d$date[k],d$aqi[k],pch=16,col=pal$unhealthy[2],cex=.9)
  miss<-is.na(d$wind_mph)|is.na(d$humidity_pct);points(d$date[miss],d$aqi[miss],pch=4,col=pal$unhealthy[1],cex=.9,lwd=1.2)
  legend("topright",c("AQI >200 (11)","Missing weather (11)"),pch=c(16,4),col=c(pal$unhealthy[2],pal$unhealthy[1]),bty="n",cex=.72)
  bar<-a; group_plot(bar,c("All days","AQI <=200 only"),pal$sensitivity,"share","Sensitivity analysis (temporary subset)",c(0,32))
  heading("This showed that extreme values influenced some of the overall results, but the changes were relatively small.","N = 1,827; sensitivity N = 1,816. Mean AQI 78.01 vs. 76.94. All days retained in analytical data.")
},6.4)
# Report-size counterpart of the original full-label 18x18 correlation heat map.
# Abbreviated codebook labels make this 6.5-inch wide page readable; complete labels are in the matrix CSV.
save_figure("correlation_heatmap_report",function(){
  C<-cor(d[vapply(d,is.numeric,TRUE)],use="pairwise.complete.obs")
  nm<-colnames(C); short<-c(aqi="Daily AQI",sites_reporting="Sites reporting",tmax_f="High temp",tmin_f="Low temp",precip_in="Precipitation",wind_mph="Wind speed",humidity_pct="Rel. humidity",year="Calendar year",month="Calendar month",weekend="Weekend",aqi_yesterday="Prior AQI",unhealthy="AQI >100",rain_day="Rain day",tmax_yesterday_f="Prior high temp",tmin_yesterday_f="Prior low temp",precip_yesterday_in="Prior precip.",wind_yesterday_mph="Prior wind speed",humidity_yesterday_pct="Prior humidity")
  stopifnot(!anyNA(short[nm]))
  n<-ncol(C)
  layout(matrix(c(1,2),nrow=1),widths=c(12,1.8))
  par(mar=c(9.2,8,3.5,.2),oma=c(2.8,0,0,0),family="sans",bg="white",fg=ink,cex.axis=.66,las=1,tcl=-.12)
  colors<-colorRampPalette(c("#0072B2","#FFFFFF","#D55E00"))(201)
  image(1:n,1:n,C[,n:1],col=colors,zlim=c(-1,1),axes=FALSE,xlab="",ylab="")
  axis(1,at=1:n,labels=unname(short[nm]),las=2,tick=FALSE)
  axis(2,at=1:n,labels=rev(unname(short[nm])),las=1,tick=FALSE)
  for(i in seq_len(n))for(j in seq_len(n)) {v<-C[i,n+1-j];text(i,j,sprintf("%.2f",v),cex=.44,col=ifelse(abs(v)>.68,"white",ink))}
  mtext("Yesterday's AQI has the strongest lagged association",side=3,line=1.2,cex=.75,font=2,col=ink)
  par(mar=c(9.2,.1,3.5,2.2))
  image(1,seq(-1,1,length.out=201),matrix(seq(-1,1,length.out=201),nrow=1),col=colors,zlim=c(-1,1),axes=FALSE,xlab="",ylab="")
  axis(4,at=c(-1,-.5,0,.5,1),las=1,cex.axis=.65);mtext("Pearson r",side=3,line=.3,cex=.63)
  mtext(paste(strwrap(paste(source_caption,"18 numeric variables; pairwise N = 1,814-1,827; full labels and counts in correlation tables."),width=100),collapse="\n"),side=1,outer=TRUE,line=.5,cex=.62,col=neutral)
},6.6)
cat("Rendered twelve numbered figures, report correlation heat map and palette sample: PNG and PDF.\n")
