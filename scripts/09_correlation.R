# Part 6.4: numeric correlation matrices, sample sizes and heat map.
d<-read.csv("data/processed/fresno_daily.csv",stringsAsFactors=FALSE,na.strings=c("","NA"))
book<-read.csv("documentation/codebook.csv",stringsAsFactors=FALSE)
num<-d[vapply(d,is.numeric,TRUE)]
nm<-names(num); labs<-book$label[match(nm,book$variable)]
stopifnot(!anyNA(labs),"unhealthy"%in%nm)
C<-cor(num,use="pairwise.complete.obs",method="pearson")
N<-crossprod(!is.na(as.matrix(num)))
dimnames(N)<-dimnames(C)
write.csv(C,"output/tables/correlation_matrix.csv")
write.csv(N,"output/tables/correlation_pair_counts.csv")
display<-C; dimnames(display)<-list(labs,labs)
write.csv(display,"output/tables/correlation_matrix_labeled.csv")
ix<-which(upper.tri(C)&abs(C)>=0.2,arr.ind=TRUE)
pairs<-data.frame(variable_1=nm[ix[,1]],variable_2=nm[ix[,2]],correlation=C[ix],N=N[ix])
pairs<-pairs[order(-abs(pairs$correlation)),]
write.csv(pairs,"output/tables/correlation_pairs_at_least_020.csv",row.names=FALSE)
targets<-c("aqi","unhealthy")
prior<-c("aqi_yesterday","tmax_yesterday_f","tmin_yesterday_f","precip_yesterday_in","wind_yesterday_mph","humidity_yesterday_pct")
initial<-matrix(c(.7849580543,.3669045698,.3069743459,-.1922412063,-.3391219896,-.2442260970,
 .6206964123,.3327252688,.2929580320,-.1083806802,-.2061616995,-.2231880153),nrow=6,dimnames=list(prior,targets))
comp<-do.call(rbind,lapply(targets,function(t)data.frame(predictor=prior,target=t,initial_screen=initial[,t],final=C[prior,t],N=N[prior,t],difference=C[prior,t]-initial[,t])))
write.csv(comp,"output/tables/correlation_screen_comparison.csv",row.names=FALSE)
# Color scale centered at zero, text values, exact codebook labels.
png("output/figures/correlation_heatmap.png",width=3600,height=3600,res=220,bg="white")
layout(matrix(c(1,2),1),widths=c(12,1))
par(mar=c(15,14,4,1),family="sans",las=1)
k<-ncol(C); pal<-colorRampPalette(c("#2166AC","#FFFFFF","#B2182B"))(201)
image(seq_len(k),seq_len(k),C[,k:1],col=pal,zlim=c(-1,1),axes=FALSE,xlab="",ylab="",main="Correlations among daily air quality and weather variables")
axis(1,at=seq_len(k),labels=labs,las=2,cex.axis=.73,tck=0)
axis(2,at=seq_len(k),labels=rev(labs),las=2,cex.axis=.73,tck=0)
for(i in seq_len(k))for(j in seq_len(k)){v<-C[i,k+1-j];text(i,j,sprintf("%.2f",v),cex=.68,col=ifelse(abs(v)>.68,"white","#222222"))}
box(col="grey70")
mtext("Source: EPA AirData and NOAA GHCN-Daily, Fresno County, 2020-2024. Pairwise complete observations; maximum N = 1,827.",side=1,line=13,cex=.70)
par(mar=c(15,.6,4,3))
image(1,seq(-1,1,length.out=201),matrix(seq(-1,1,length.out=201),nrow=1),col=pal,zlim=c(-1,1),axes=FALSE,xlab="",ylab="")
axis(4,at=c(-1,-.5,0,.5,1),las=1,cex.axis=.8)
mtext("Pearson r",side=3,line=1,cex=.8)
dev.off()
cat("Correlation matrix:",k,"numeric variables; pairwise N range",min(N),"to",max(N),". Changes above .05:",sum(abs(comp$difference)>.05),"\n")
print(comp,row.names=FALSE)



