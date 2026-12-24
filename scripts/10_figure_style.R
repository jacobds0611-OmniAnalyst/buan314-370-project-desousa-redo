# Part 7.1: reusable figure style and palette. Base R only.
# Category colors drawn from R's Okabe-Ito palette; use direct labels as redundant encodings.
pal <- list(
 season=c(Winter="#0072B2",Spring="#009E73",Summer="#E69F00",Fall="#CC79A7"),
 defining_pollutant=c(Ozone="#0072B2",PM2.5="#E69F00",PM10="#009E73"),
 aqi_category=c(Good="#0072B2",Moderate="#56B4E9","Unhealthy for Sensitive Groups"="#E69F00",Unhealthy="#D55E00","Very Unhealthy"="#CC79A7",Hazardous="#444444"),
 wind_band=c("Calm (under 5 mph)"="#D55E00","Light (5 to under 10 mph)"="#E69F00","Breezy (10 mph or more)"="#0072B2"),
 rain_day=c(Dry="#E69F00",Rain="#0072B2"),
 unhealthy=c("AQI <=100"="#0072B2","AQI >100"="#D55E00"),
 sensitivity=c("All AQI"="#0072B2","AQI <=200"="#009E73")
)
ink <- "#203448"; grid_col <- "#DDE4EB"; neutral <- "#5B7184"; missing_col <- "#E2E6E9"
source_caption <- "Source: EPA AirData; NOAA GHCN-Daily, Fresno County, 2020-2024."
figstyle <- function(mfrow=c(1,1),mar=c(4.1,4.2,2.1,0.8),oma=c(3.1,0.3,3.5,0.3)) {
  par(mfrow=mfrow,mar=mar,oma=oma,bg="white",fg=ink,col.axis=ink,col.lab=ink,col.main=ink,
      family="sans",cex=1,cex.axis=.78,cex.lab=.85,cex.main=.88,las=1,bty="l",mgp=c(2.5,.65,0),tcl=-.22)
}
heading <- function(title,note) {
  mtext(paste(strwrap(title,width=73),collapse="\n"),side=3,outer=TRUE,line=.8,cex=.92,font=2,col=ink)
  mtext(paste(strwrap(paste(source_caption,note),width=99),collapse="\n"),
        side=1,outer=TRUE,line=.8,cex=.64,col=neutral)
}
save_figure <- function(stem,draw,height=4.8) {
  pdf(file.path("output/figures",paste0(stem,".pdf")),width=6.5,height=height,onefile=TRUE,family="Helvetica")
  draw(); dev.off()
  png(file.path("output/figures",paste0(stem,".png")),width=6.5,height=height,units="in",res=300,bg="white")
  draw(); dev.off()
}
write_palette <- function(){
  p<-do.call(rbind,lapply(names(pal),function(v)data.frame(variable=v,category=names(pal[[v]]),hex=unname(pal[[v]]))))
  write.csv(p,"documentation/figure_palette.csv",row.names=FALSE)
  invisible(p)
}

# Color-vision simulation using full-severity linear-RGB matrices from
# Machado, Oliveira & Fernandes (2009), with sRGB gamma conversion and gamut clipping.
# Source: https://www.inf.ufrgs.br/~oliveira/pubs_files/CVD_Simulation/CVD_Simulation.html
cvd_mat<-list(
  Original=diag(3),
  Protan=matrix(c(.152286,1.052583,-.204868,.114503,.786281,.099216,-.003882,-.048116,1.051998),3,byrow=TRUE),
  Deutan=matrix(c(.367322,.860646,-.227968,.280085,.672501,.047413,-.011820,.042940,.968881),3,byrow=TRUE),
  Tritan=matrix(c(1.255528,-.076749,-.178779,-.078411,.930809,.147602,.004733,.691367,.303900),3,byrow=TRUE)
)
simulate_cvd<-function(hex,M){
  srgb<-col2rgb(hex)/255
  lin<-ifelse(srgb<=.04045,srgb/12.92,((srgb+.055)/1.055)^2.4)
  new<-M%*%lin;new[new<0]<-0;new[new>1]<-1
  srgb<-ifelse(new<=.0031308,12.92*new,1.055*new^(1/2.4)-.055)
  rgb(srgb[1,],srgb[2,],srgb[3,])
}
save_palette_sample<-function(){
  a<-write_palette()
  sim<-sapply(cvd_mat,function(M)simulate_cvd(a$hex,M))
  write.csv(cbind(a,as.data.frame(sim)),"documentation/figure_palette_cvd.csv",row.names=FALSE)
  draw<-function(){
    figstyle(mar=c(1.5,1,1.2,1),oma=c(3.1,0,3.5,0))
    plot.new();plot.window(xlim=c(0,10),ylim=c(0,nrow(a)+1),xaxs="i",yaxs="i")
    x<-c(5.5,6.8,8.1,9.4);text(x,nrow(a)+.5,names(cvd_mat),cex=.72,font=2,col=ink)
    for(i in seq_len(nrow(a))){
      y<-nrow(a)+.5-i
      text(.05,y,paste(a$variable[i],a$category[i],sep=": "),adj=0,cex=.65,col=ink)
      for(j in seq_along(x))rect(x[j]-.47,y-.34,x[j]+.47,y+.34,col=sim[i,j],border=neutral)
    }
    mtext("Project palette and color-vision simulations",side=3,outer=TRUE,line=1.0,font=2,cex=1.0,col=ink)
    mtext("Approximate full-severity simulations; chart labels, group order and facet titles also identify categories.",side=1,outer=TRUE,line=1,cex=.66,col=neutral)
  }
  save_figure("figure_palette_sample",draw,8.5)
}
