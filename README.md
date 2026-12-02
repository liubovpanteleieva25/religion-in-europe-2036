# Religion in Europe, 2036: Germany

## Project Overview

This project examines changes in religious beliefs, religious affiliation, and religious practice in Germany and develops forecasts for 2036.

The analysis is based on data from the World Values Survey (WVS) Trend File, Version 4.1, covering survey waves from 1981 to 2022.

## Research Questions

The project focuses on three dimensions of religiosity:

- **Believing:** whether respondents consider themselves religious people.
- **Belonging:** whether respondents belong to a religious denomination.
- **Practice:** how frequently respondents attend religious services.

The analysis examines differences between birth cohorts and changes across survey waves.

## Data and Methodology

- **Country:** Germany (DEU)
- **Survey waves:** 1997, 2006, 2013, 2018
- **Birth cohorts:** 1930s, 1940s, 1950s, 1960s, 1970s
- **Data source:** World Values Survey Trend File, Version 4.1

The analysis uses the following variables:

- `F034` – religious self-identification.
- `F025` – religious denomination membership.
- `F028` – attendance at religious services.
- `X002` – year of birth.

Logistic regression models were used to estimate future values for 2036. A backcasting exercise was also conducted to evaluate forecast accuracy by comparing predicted values with historical observations.

## Repository Contents

| File | Description |
|---|---|
| `religion_analysis.R` | R script used for data processing, analysis, forecasting, and visualisation. |
| `believing_forecast.png` | Forecast chart for religious beliefs. |
| `belonging_forecast.png` | Forecast chart for religious affiliation. |
| `practice_forecast.png` | Forecast chart for religious practice. |
| `SCENARIO.md` | Description of a possible religious landscape in Germany in 2036. |
| `MY_FORECAST.md` | Initial personal forecast written before the data analysis. |
| `AI_log.md` | Documentation of AI assistance used during the project. |

## Main Findings

The forecasts suggest that religious affiliation may remain relatively high compared with religious practice. Religious self-identification and affiliation are expected to vary across birth cohorts, while regular attendance at religious services is projected to remain comparatively lower.

The estimates include prediction intervals, reflecting uncertainty in the projections.

## Limitations

The forecasts are based on a limited number of survey waves and historical observations. They represent model-based projections rather than certain predictions of future behaviour. The results should therefore be interpreted with caution.

## Data Source

World Values Survey Association. *World Values Survey Trend File 1981–2022, Version 4.1.*

Official website: https://www.worldvaluessurvey.org/
