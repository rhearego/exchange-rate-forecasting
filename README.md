# Forecasting the Real Exchange Rate Between Ireland and the US

**Rhea Rego · MSc Business Analytics, University College Cork**

A time-series case study investigating Ireland–US real exchange-rate behaviour through purchasing power parity (PPP), stationarity testing and ARIMA forecasting.

## Three-slide visual overview

Open [the three-slide case study](./index.html) in this repository, or [view the portfolio](https://rhearego.github.io/). The visual overview uses the same blush pink, pale blue, rose and butter-yellow palette as my personal website.

1. **Business question and economic context** — why real exchange-rate movements matter, and how PPP informs the analysis.
2. **Method and model comparison** — prepare the time series, assess stationarity and compare six ARIMA specifications.
3. **Forecast and interpretation** — selected AR(1) / ARIMA(1,0,0) specification, ten-step-ahead forecast and the importance of uncertainty intervals.

## Project at a glance

| Area | Detail |
| --- | --- |
| Tools | R, time-series analysis |
| Theme | Real exchange rate and purchasing power parity |
| Diagnostics | Stationarity testing |
| Model comparison | Six candidate ARIMA specifications |
| Selected model | ARIMA(1,0,0), also called AR(1) |
| Forecast horizon | Ten steps ahead, with uncertainty intervals |

## Analytical workflow

1. Define and construct the real exchange-rate series from relevant economic variables.
2. Explore the historical time-series pattern and assess stationarity.
3. Fit six candidate ARIMA specifications and evaluate their suitability.
4. Select an AR(1) model based on the original academic analysis.
5. Produce a ten-step forecast with uncertainty intervals, and interpret its limitations.

## Important reproducibility note

This repository currently contains a **portfolio presentation of the reported academic work**. The supplied 264-month dataset and a corrected R script are now included. The visual model-comparison BIC figures and forecast bands were independently calculated using Python conditional sum of squares, and may differ from the R script's exact maximum-likelihood outputs. Run the R script to generate the authoritative R comparison CSV, ten-month forecast CSV and plot. The original draft is preserved outside this repository.

## Reproduce the analysis

1. Clone the repository and install the R packages `forecast` and `tseries`.
2. Run `Rscript analysis/forecast.R` from the repository root.
3. Review `model_comparison.csv`, `forecast_10_months.csv`, and `forecast_plot.png` generated locally.

Data: [monthly 2003–2024 source series](./data/exchange_rate_monthly.csv). Corrected code: [analysis/forecast.R](./analysis/forecast.R).

## Project links

- [Personal portfolio](https://rhearego.github.io/)
- [Three-slide case study source](./index.html)
