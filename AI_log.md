# AI Usage Log

## Project: Religion in Europe, 2036 — Germany

### 1. AI tools, plan and dates

**AI tool:** ChatGPT (OpenAI)  
**Plan:** Free  
**Date of project work:** 2 December 2026

**Other tools used:** RStudio (R) for data analysis and visualisation; GitHub for storing and publishing the project.

ChatGPT was used to assist with understanding the assignment, exploring the World Values Survey dataset, preparing R code, analysing historical data, forecasting religious trends and organising the final project.

### 2. Prompts used

The following are original user messages from the project conversation that are preserved in the available conversation history. They are presented in their original wording.

**Starting the project and working in RStudio:**

- "допоможи мені виконати це завдання"
- "я вже обрала країну, зробила прогноз, та створила репозиторій куди завантажила forecast"
- "давай працювати в r studio"
- "Статус набору даних: no. Формат: unknown. Продовжимо роботу в RStudio для Німеччини."

**Continuing the analysis and preparing visualisations:**

- "давай далі"
- "у мене після форекаст є три фото"
- "я завантажила три фото"

The project also involved follow-up questions and instructions about selecting variables, calculating indicators by birth cohort and survey wave, creating historical graphs, comparing forecasting models, calculating prediction intervals, performing back-casting and preparing the GitHub repository. The complete verbatim wording of all these earlier messages is not available in the retained conversation record, so they are not presented as exact quotations.

### 3. How AI output was used and why

**Data exploration and preparation**

ChatGPT assistance was used to understand the WVS Trend dataset, identify relevant variables and prepare the data for analysis in RStudio. The analysis focused on Germany, which had four available survey waves: 1997, 2006, 2013 and 2018.

The selected variables were:
- F034 — religious self-identification (Believing);
- F025 — religious denomination (Belonging);
- F028 — frequency of religious service attendance (Practice).

I used the suggested R code to filter the German data, handle missing values and group respondents by decade of birth.

**Historical analysis**

ChatGPT helped develop R code for calculating percentages and sample sizes for the three dimensions of religiosity by birth cohort and survey wave.

I ran the code in RStudio, examined the outputs and used the results to compare historical changes across the four survey waves.

**Forecasting and validation**

ChatGPT helped implement and compare linear and logit-transformed regression models, calculate model-based 95% prediction intervals and perform a back-casting exercise.

The 1997 wave was used as a holdout: the model was fitted using the later waves and its predictions were compared with the observed 1997 values.

The logit-transformed model was selected for the final forecasts because it constrains predicted percentages to the 0–100% range. The overall back-cast MAE was approximately 6.49 percentage points.

**Visualisation**

ChatGPT provided R code for producing three graphs showing historical trends and forecasts to 2036 for Believing, Belonging and Practice. I ran the code in RStudio and saved the resulting graphs as PNG files.

**Interpretation**

ChatGPT helped explain the differences between the three dimensions, interpret the forecasts and identify limitations, including wide prediction intervals, extrapolation beyond the last survey wave, cohort sample sizes and the limitations of repeated cross-sectional data.

**GitHub preparation**

ChatGPT provided guidance on saving the R script, uploading the graphs and project documents, and organising the public GitHub repository.

I uploaded the project materials and checked that the files were available in the repository.

### 4. Source verification

**Named source:** World Values Survey / European Values Study, *WVS/EVS Trend 1981–2022, Version 4.1*.

**Official website:** https://www.worldvaluessurvey.org/

The downloaded WVS/EVS Trend dataset was examined in RStudio. I checked the country identifier, survey wave variable (S020) and variable labels for F034, F025 and F028.

The German data contained four survey waves: 1997, 2006, 2013 and 2018. The variable labels and response categories in the dataset were used to determine the operational definitions of Believing, Belonging and Practice.

### 5. Human contribution and responsibility

I selected Germany as the country of analysis, worked with the dataset in RStudio, ran the code, examined the statistical outputs and made decisions about the indicators and forecasting approach.

I compared the forecasting models, selected the final approach, reviewed the graphs and prepared the final interpretation and scenario.

ChatGPT was used as an assistance tool for coding, statistical procedures and explanations. The final analysis, selection of indicators, interpretation and project decisions were reviewed by me.

The forecasts are estimates based on the available survey data and should not be interpreted as certain predictions of the future.
