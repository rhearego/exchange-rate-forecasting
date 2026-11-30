# Ireland–US real exchange-rate forecasting
# Reproducible revision of the original academic R draft.
# Run from the repository root: Rscript analysis/forecast.R
# Dependencies: read.csv (base R), stats (base R), forecast (CRAN), tseries (CRAN)

suppressPackageStartupMessages(library(forecast))
suppressPackageStartupMessages(library(tseries))
d <- read.csv("data/exchange_rate_monthly.csv", check.names = TRUE)
stopifnot(nrow(d) == 264, all(complete.cases(d)))
d$real_rate <- d$NominalExchangeRate_Euro_to_USD * d$CPI_US / d$CPI_Ireland
dates <- seq(as.Date("2003-01-01"), by="month", length.out=nrow(d))
nominal <- ts(d$NominalExchangeRate_Euro_to_USD,start=c(2003,1),frequency=12)
real_rate <- ts(d$real_rate,start=c(2003,1),frequency=12)
cpi_ireland <- ts(d$CPI_Ireland,start=c(2003,1),frequency=12)
cpi_us <- ts(d$CPI_US,start=c(2003,1),frequency=12)
ln_nominal <- log(nominal)
ln_real <- log(real_rate)
ln_cpi_ireland <- log(cpi_ireland)
ln_cpi_us <- log(cpi_us)
diff_ln_nominal <- diff(ln_nominal) # missing in original draft
diff_ln_real <- diff(ln_real)
inflation_differential <- diff(ln_cpi_ireland)-diff(ln_cpi_us)

cat("Observations:",length(ln_real),"monthly, Jan 2003–Dec 2024\n")
cat("ADF p-value, log real rate:",adf.test(ln_real)$p.value,"\n")
cat("ADF p-value, difference:",adf.test(diff_ln_real)$p.value,"\n")
# PPP relation is nominal = Irish CPI / US CPI, subject to index-base limitations.
absolute_ppp_gap <- ln_nominal - (ln_cpi_ireland - ln_cpi_us)
cat("ADF p-value, PPP gap:",adf.test(absolute_ppp_gap)$p.value,"\n")
relative_ppp <- lm(as.numeric(diff_ln_nominal) ~ as.numeric(inflation_differential))
print(summary(relative_ppp))

orders <- list(c(1,0,0),c(0,0,1),c(1,0,1),c(2,0,1),c(1,0,2),c(2,0,2))
models <- lapply(orders,function(o) stats::arima(ln_real,order=o,method="ML"))
comparison <- data.frame(
 model=vapply(orders,function(o) paste0("ARIMA(",paste(o,collapse=","),")"),character(1)),
 AIC=vapply(models,AIC,numeric(1)),
 BIC=vapply(models,BIC,numeric(1)),
 Ljung_Box_12_p=vapply(models,function(m) Box.test(residuals(m),lag=12,type="Ljung-Box",fitdf=length(m$coef)-1)$p.value,numeric(1))
)
print(comparison)
write.csv(comparison,"model_comparison.csv",row.names=FALSE)

# Preserve the AR(1) selection in the original study; don't claim a new global optimum.
selected <- models[[1]]
f <- forecast::forecast(selected,h=10,level=95)
forecast_out <- data.frame(
 month=format(seq(as.Date("2025-01-01"),by="month",length.out=10),"%Y-%m"),
 predicted_real_rate=as.numeric(exp(f$mean)),
 lower95=as.numeric(exp(f$lower[,1])),
 upper95=as.numeric(exp(f$upper[,1]))
)
print(forecast_out)
write.csv(forecast_out,"forecast_10_months.csv",row.names=FALSE)
png("forecast_plot.png",width=1100,height=700,res=140)
plot(f, main="Log real exchange rate: 10-month AR(1) forecast",xlab="Year",ylab="Log real exchange rate")
dev.off()
