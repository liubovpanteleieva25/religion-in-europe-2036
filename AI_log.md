# AI Usage Log

## Project: Religion in Europe, 2036 — Germany

### 1. AI tools, plan and dates

**AI tool:** ChatGPT (OpenAI)  
**Plan:** Free  
**Period of project work:** 2–16 December 2026

**Other tools used:** RStudio (R) for data analysis and visualisation; GitHub for storing and publishing the project.

ChatGPT was used to assist with understanding the assignment, exploring the World Values Survey dataset, preparing R code, analysing historical data, developing forecasts and organising the final project.

### 2. Prompts used

The following examples represent the main prompts and requests used during the project. Some are reconstructed summaries of the interaction rather than verbatim quotations.

**1. Understanding the assignment and planning the analysis**

"Help me complete the Religion in Europe, 2036 assignment. I have selected Germany, created a forecast and uploaded it to my GitHub repository. Help me continue the project in RStudio."

**Purpose:** To organise the remaining tasks and establish a workflow for the analysis.

**2. Exploring the dataset**

"Help me work with the World Values Survey Trend File in RStudio. I need to identify the relevant variables, filter the data for Germany and check the available survey waves."

**Purpose:** To identify the appropriate dataset variables and prepare the German sample.

**3. Operationalising religiosity**

"Help me operationalise three dimensions of religiosity using the WVS variables F034, F025 and F028: believing, belonging and religious practice. Explain how to handle missing values and response categories."

**Purpose:** To define the indicators consistently and prepare them for statistical analysis.

**4. Calculating historical cohort trends**

"Write R code to calculate weighted and unweighted percentages for believing, belonging and practice by birth cohort and survey year. Include sample sizes."

**Purpose:** To examine historical differences between generations and survey waves.

**5. Developing and evaluating forecasting models**

"Help me develop regression models to forecast the three religiosity indicators for Germany in 2036. Explain how to compare the models and evaluate their accuracy using back-casting."

**Purpose:** To select and evaluate an appropriate forecasting approach.

**6. Calculating confidence intervals**

"Help me calculate approximate 95% confidence intervals for the forecasted mean percentages for each indicator and birth cohort, and save the results as a CSV file."

**Purpose:** To quantify uncertainty in the model estimates and provide a results table.

**7. Interpreting the results**

"Help me interpret the forecast results and identify the limitations of extrapolating historical religious trends to 2036, particularly for the oldest and youngest birth cohorts."

**Purpose:** To prepare a cautious interpretation of the forecasts.

**8. Improving the project documentation**

"Review my README.md, SCENARIO.md and AI_log.md against the assignment requirements and instructor feedback. Identify inconsistencies and suggest necessary corrections without changing the actual analysis results."

**Purpose:** To improve the documentation and ensure that the reported methodology and results correspond to the completed analysis.

### 3. How AI output was used and why

**Data exploration and preparation**

ChatGPT assistance was used to understand the WVS Trend dataset, identify relevant variables and prepare the data for analysis in RStudio. The analysis focused on Germany, which had four available survey waves: 1997, 2006, 2013 and 2018.

The selected variables were:

- F034 — religious self-identification (Believing);
- F025 — religious denomination membership (Belonging);
- F028 — frequency of religious service attendance (Practice).

I used the suggested R code to filter the German data, handle missing values and group respondents by decade of birth.

**Historical analysis**

ChatGPT helped develop R code for calculating weighted and unweighted percentages and sample sizes for the three dimensions of religiosity by birth cohort and survey wave.

I ran the code in RStudio, examined the outputs and used the results to compare historical changes across the four survey waves. The descriptive analysis also included the 1990–1999 birth cohort.

**Forecasting and validation**

ChatGPT helped implement regression models, compare modelling approaches, calculate model-based confidence intervals and perform back-casting.

The final forecasting models used a quasibinomial distribution with a logit link. Survey year and birth cohort were included as predictors. The models were used to estimate the three dimensions of religiosity for 2036.

Back-casting was used to assess how well the models reproduced historical observations. The average MAE across the validation results was approximately 6.49 percentage points.

Approximate 95% confidence intervals were calculated for the model-based mean estimates using standard errors on the logit scale. These intervals describe uncertainty in the estimated mean percentages and should not be interpreted as prediction intervals for individual respondents. They also do not capture every possible source of future uncertainty.

**Visualisation**

ChatGPT provided R code for producing three graphs showing the 2036 forecasts for Believing, Belonging and Practice across six birth cohorts. The graphs display predicted percentages and approximate 95% confidence intervals. I ran the code in RStudio and saved the resulting graphs as PNG files.

**Interpretation**

ChatGPT helped explain the differences between the three dimensions, interpret the forecasts and identify limitations, including extrapolation beyond the last survey wave, uncertainty in the estimates, cohort sample sizes and the limitations of repeated cross-sectional data.

**GitHub preparation**

ChatGPT provided guidance on saving the R script, uploading the graphs and project documents, and organising the GitHub repository.

I uploaded the project materials and checked that the files were available in the repository.

### 4. Source verification

**Named source:** World Values Survey Association, *World Values Survey Trend File 1981–2022, Version 4.1*.

**Official website:** https://www.worldvaluessurvey.org/

The downloaded dataset was examined in RStudio. I checked the country identifier, survey wave variable (S020), survey weight (S017) and variable labels and response categories for F034, F025 and F028.

The German data contained four survey waves: 1997, 2006, 2013 and 2018.

I also checked the dataset labels in RStudio: S003 identifies the country, S020 identifies the survey wave, and S017 is labelled as "Weight". Germany was selected using country code 276.

The operational definitions were checked against the variable labels and response categories in the dataset:

- **F034:** response 1 was coded as identifying as a religious person; responses 2 and 3 were coded as not identifying as a religious person.
- **F025:** response 0 was coded as not belonging to a denomination; responses 1–9 were coded as belonging to a denomination.
- **F028:** responses 1–3 (attendance more than once a week, once a week, or once a month) were coded as regular religious practice. Responses 4–8 were not included in this category.

These checks were used to verify the operational definitions applied in the R analysis rather than relying only on AI-generated descriptions.

### 5. Human contribution and responsibility

I selected Germany as the country of analysis, worked with the dataset in RStudio, ran the code, examined the statistical outputs and made decisions about the indicators and forecasting approach.

I compared the modelling approaches, selected the final approach, reviewed the graphs and prepared the final interpretation and scenario.

ChatGPT was used as an assistance tool for coding, statistical procedures and explanations. The final analysis, selection of indicators, interpretation and project decisions were reviewed by me.

The forecasts are model-based estimates derived from historical survey data. They should be interpreted as possible scenarios rather than certain predictions of future religious behaviour.
