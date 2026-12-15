# Religion in Europe, 2036: Germany

## Project Overview

This project examines changes in religious beliefs, religious affiliation, and religious practice in Germany and develops model-based forecasts for 2036.

The analysis is based on data from the World Values Survey (WVS) Trend File, Version 4.1. It uses German survey data from four waves: 1997, 2006, 2013, and 2018.

## Research Questions

The project focuses on three dimensions of religiosity:

- **Believing:** whether respondents consider themselves religious people.
- **Belonging:** whether respondents belong to a religious denomination.
- **Practice:** how frequently respondents attend religious services.

The analysis examines differences between birth cohorts and changes across survey waves.

## Data and Methodology

- **Country:** Germany (DEU)
- **Survey waves:** 1997, 2006, 2013, 2018
- **Forecasting cohorts:** 1930–1939, 1940–1949, 1950–1959, 1960–1969, 1970–1979, 1980–1989
- **Descriptive analysis:** also includes the 1990–1999 cohort
- **Data source:** World Values Survey Trend File, Version 4.1

The analysis uses the following variables:

- `F034` – religious self-identification.
- `F025` – religious denomination membership.
- `F028` – attendance at religious services.
- `X002` – year of birth.
- `S017` – survey weight.

Weighted cohort-level percentages were calculated to examine changes in religiosity across survey waves. Logistic regression models with a quasibinomial family and logit link were used to estimate future values for 2036. The models include survey year and birth cohort as predictors.

A backcasting exercise was also conducted to evaluate forecast accuracy by comparing model estimates with historical observations. Approximate 95% confidence intervals were calculated for the model-based mean estimates using standard errors on the logit scale. These intervals reflect uncertainty in the estimated mean and should not be interpreted as prediction intervals for individual respondents.

## Forecast Results for 2036

The model-based forecasts for Germany are presented below as percentages.

| Birth cohort | Believing (%) | Belonging (%) | Practice (%) |
|---|---:|---:|---:|
| 1930–1939 | 73.43 | 84.78 | 35.95 |
| 1940–1949 | 69.55 | 81.05 | 32.36 |
| 1950–1959 | 64.55 | 78.44 | 28.84 |
| 1960–1969 | 61.24 | 79.70 | 27.45 |
| 1970–1979 | 59.83 | 82.05 | 23.75 |
| 1980–1989 | 47.12 | 80.17 | 19.78 |

The results suggest differences between the three dimensions of religiosity. Religious belonging remains relatively high across cohorts, while religious self-identification and practice show lower predicted values among younger cohorts.

## Model Evaluation

Backcasting was used to assess model performance by comparing predicted values with historical observations. The overall mean absolute error (MAE) was approximately **6.49 percentage points**.

## Limitations

The forecasts are model-based extrapolations and should be interpreted cautiously. The models include survey year and birth cohort but do not explicitly account for ageing, mortality, or selective survival. This is particularly important for the 1930–1939 cohort, whose members would be approximately 97–106 years old in 2036.

The models also assume a common linear time trend across cohorts. Therefore, the forecasts represent possible future patterns under the model assumptions rather than certain predictions of future religious behaviour.

## Repository Contents

- `religion_analysis.R` – R script used for data processing and analysis.
- `SCENARIO.md` – forecast scenario and interpretation.
- `AI_log.md` – documentation of AI assistance.
- `MY_FORECAST.md` – initial forecast.
- `believing_forecast.png` – forecast of religious self-identification.
- `belonging_forecast.png` – forecast of religious affiliation.
- `practice_forecast.png` – forecast of religious practice.
- `cohort_results_with_CI.csv` – descriptive cohort results with confidence intervals.
- `forecast_2036_with_CI.csv` – model-based forecasts for 2036 with confidence intervals.
