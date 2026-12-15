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

A backcasting exercise was also conducted to evaluate forecast accuracy by comparing model estimates with historical observations. Approximate 95%
