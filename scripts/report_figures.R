
source("scripts/extend_models.R")
out <- "reports/generated"
draw <- function(name, code) {
  png(file.path(out, paste0(name, ".png")), width=1250, height=740, res=135)
  on.exit(dev.off())
  par(mar=c(5,5,3,1), las=1, col.axis="#30485B", cex.lab=1.1)
  force(code)
}
draw("r_data_overview", {
  par(mfrow=c(1,2))
  hist(raw$Y, breaks="FD", col="#B3DAD5", border="white",
       main="İlerleme skoru", xlab="Bir yıl sonraki skor", ylab="Kişi sayısı")
  plot(raw$BMI, raw$Y, pch=16, col=adjustcolor("#087C78", .35),
       main="VKİ ve ilerleme skoru", xlab="Başlangıç VKİ", ylab="İlerleme skoru")
  lines(lowess(raw$BMI, raw$Y), col="#9E4116", lwd=3)
})
draw("r_cv_comparison", {
  par(mar=c(5,12,3,1))
  pos <- seq_len(nrow(comparison))
  plot(comparison$RMSE, pos, xlim=c(53,62), ylim=c(5.5,.5), yaxt="n",
       pch=19, cex=1.5, col="#087C78", xlab="Kat dışı RMSE (puan)", ylab="",
       main="Aynı 10 katta öngörü hatası")
  axis(2, at=pos, labels=c("OLS temel", "Bayes temel","OLS + serum",
                           "Bayes + serum","Bayes + serum + VKİ²"), tick=FALSE)
  abline(h=pos, col="#E0E8EE")
  points(comparison$RMSE,pos,pch=19,cex=1.5,col="#087C78")
  text(comparison$RMSE+.18,pos,sprintf("%.2f",comparison$RMSE),pos=4)
})
draw("r_bmi_contrasts", {
  par(mar=c(5,12,3,1))
  pos <- 3:1
  plot(bmi$estimate,pos,xlim=c(16,53),ylim=c(.5,3.5),yaxt="n",pch=19,
       col="#087C78", xlab="VKİ 30 ile 25 arasındaki beklenen skor farkı",
       ylab="",main="VKİ farkına ait %95 sonsal aralıklar")
  axis(2,at=pos,labels=c("Temel","+ serum","+ serum + VKİ²"),tick=FALSE)
  segments(bmi$lower,pos,bmi$upper,pos,lwd=3,col="#087C78")
  points(bmi$estimate,pos,pch=19,col="#087C78")
})
x_full <- design(full_formula,d,d)$train
fits <- list(Temel=list(x=X, fit=weak),
             Serum=list(x=x_full, fit=bayes(x_full,y,4)))
set.seed(5125)
ppc <- do.call(rbind,lapply(names(fits),function(name) {
  obj <- fits[[name]]
  fit <- obj$fit
  root <- t(chol(fit$V))
  simulated <- replicate(2000,{
    v <- 1/rgamma(1,shape=fit$a,rate=fit$b)
    beta <- fit$m + sqrt(v)*drop(root %*% rnorm(ncol(obj$x)))
    statistics(rnorm(nrow(obj$x),drop(obj$x %*% beta),sqrt(v)))
  })
  limits <- t(apply(simulated,1,quantile,c(.025,.975)))
  data.frame(model=name, statistic=names(observed), observed=unname(observed),
             lower=limits[,1],upper=limits[,2],row.names=NULL)
}))
write.csv(ppc,file.path(out,"r_ppc_comparison.csv"),row.names=FALSE)
draw("r_ppc_comparison", {
  par(mfrow=c(1,2),mar=c(5,6,3,1))
  for (stat in c("q05","skew")) {
    p <- ppc[ppc$statistic==stat,]
    mult <- if (stat=="q05") 100 else 1
    xlim <- range(c(p$lower,p$upper,p$observed))*mult
    plot(p$lower*mult,2:1,xlim=xlim,ylim=c(.5,2.5),type="n",yaxt="n",
         xlab=if (stat=="q05") "%5 kantili (puan)" else "Çarpıklık",
         ylab="",main=if (stat=="q05") "Alt kuyruk" else "Asimetri")
    axis(2,at=2:1,labels=p$model,tick=FALSE)
    segments(p$lower*mult,2:1,p$upper*mult,2:1,col="#087C78",lwd=4)
    abline(v=p$observed[1]*mult,col="#A94A15",lwd=2,lty=2)
  }
})
print(ppc,row.names=FALSE)


