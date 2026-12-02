
source("scripts/report_figures.R")
fields <- c("Y","BMI","AGE","BP",serum)
summary_data <- t(vapply(raw[fields], function(z) {
  c(mean=mean(z),sd=sd(z),minimum=min(z),q25=unname(quantile(z,.25)),
    median=median(z),q75=unname(quantile(z,.75)),maximum=max(z))
}, numeric(7)))
write.csv(summary_data,file.path(out,"report_descriptive.csv"))
fit_full_ols <- lm(full_formula,d)
for (i in 1:4) {
  draw(paste0("report_ols_",i), plot(ols,which=i,id.n=0))
}
draw("report_distribution",{
  hist(raw$Y,breaks="FD",col="#A4CBC6",border="white",
       main="Bir yıl sonraki ilerleme skoru",xlab="Skor (puan)",ylab="Kişi sayısı")
  abline(v=median(raw$Y),col="#A14F27",lwd=3,lty=2)
})
draw("report_bmi_scatter",{
  plot(raw$BMI,raw$Y,pch=16,col=adjustcolor("#087C78",.35),
       main="Başlangıç VKİ ile takip skoru",xlab="VKİ",ylab="İlerleme skoru")
  lines(lowess(raw$BMI,raw$Y),col="#A14F27",lwd=3)
})
cd <- cooks.distance(ols)
influential <- order(cd,decreasing=TRUE)[1:3]
sensitivity <- sapply(influential,function(i) {
  100*unname(coef(lm(base_formula,d[-i,]))["bmi5"])
})
checks_summary <- data.frame(
  n=nrow(d),missing=sum(is.na(raw)),sex_1=sum(raw$SEX==1),sex_2=sum(raw$SEX==2),
  pearson_bmi_score=cor(raw$BMI,raw$Y),spearman_bmi_score=cor(raw$BMI,raw$Y,method="spearman"),
  r2_core=summary(ols)$r.squared,r2_full=summary(fit_full_ols)$r.squared,
  cook_index_1=influential[1],cook_value_1=cd[influential[1]],
  cook_index_2=influential[2],cook_value_2=cd[influential[2]],
  cook_index_3=influential[3],cook_value_3=cd[influential[3]],
  bmi_drop_one_min=min(sensitivity),bmi_drop_one_max=max(sensitivity)
)
write.csv(checks_summary,file.path(out,"report_diagnostics_summary.csv"),row.names=FALSE)
print(checks_summary)


