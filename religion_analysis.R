
# Check dataset dimensions
dim(Trends_VS_1981_2022_Rds_v4_1)

# Check variable names
names(Trends_VS_1981_2022_Rds_v4_1)

# Display first rows
head(Trends_VS_1981_2022_Rds_v4_1)

# Check dataset structure
str(Trends_VS_1981_2022_Rds_v4_1)
# 1. Check Germany's country code
unique(Trends_VS_1981_2022_Rds_v4_1$COUNTRY_ALPHA)

# 2. Check survey years
sort(unique(Trends_VS_1981_2022_Rds_v4_1$S020))

# 3. Inspect labels of potentially relevant variables
vars <- c("A006", "A060")

for (v in vars) {
  cat("\nVARIABLE:", v, "\n")
  print(attributes(Trends_VS_1981_2022_Rds_v4_1[[v]]))
}

# 4. Inspect variable labels for all columns
sapply(
  Trends_VS_1981_2022_Rds_v4_1,
  function(x) attr(x, "label")
)
data <- Trends_VS_1981_2022_Rds_v4_1

# Кількість рядків і стовпців
dim(data)

# Чи є Німеччина
"DEU" %in% data$COUNTRY_ALPHA

# Роки досліджень у Німеччині
sort(unique(data$S020[data$COUNTRY_ALPHA == "DEU"]))

# Назви змінних, які можуть стосуватися релігії
grep("A00|F034|F035", names(data), value = TRUE)
# Перегляд описів змінних
vars <- c("A006", "A007", "A008", "A009", "F034", "F035")

for (v in vars) {
  cat("\n--------------------\n")
  cat("VARIABLE:", v, "\n")
  cat("LABEL:", attr(data[[v]], "label"), "\n")
  cat("VALUES:\n")
  print(attr(data[[v]], "labels"))
}
# Пошук змінних про релігію, конфесію та відвідування церкви

religion_vars <- grep(
  "relig|church|service|denomination|attendance|worship|confession",
  sapply(data, function(x) attr(x, "label")),
  ignore.case = TRUE,
  value = FALSE
)

# Виведення назв та описів
for (i in religion_vars) {
  cat(names(data)[i], ":", attr(data[[i]], "label"), "\n")
}
# Відбираємо тільки Німеччину
germany <- data[data$COUNTRY_ALPHA == "DEU", ]

# Перевіряємо три основні змінні
vars <- c("F024", "F028", "F034")

for (v in vars) {
  cat("\n====================\n")
  cat("VARIABLE:", v, "\n")
  cat("LABEL:", attr(germany[[v]], "label"), "\n")
  cat("ANSWER OPTIONS:\n")
  print(attr(germany[[v]], "labels"))
  
  cat("DISTRIBUTION BY YEAR:\n")
  print(table(germany$S020, germany[[v]], useNA = "ifany"))
}
# Перевірка метаданих у вихідному датасеті
for (v in c("F024", "F025", "F025_WVS", "A065", "A098")) {
  cat("\n====================\n")
  cat("VARIABLE:", v, "\n")
  cat("LABEL:", attr(data[[v]], "label"), "\n")
  print(attr(data[[v]], "labels"))
  cat("VALUES:\n")
  print(table(germany$S020, germany[[v]], useNA = "ifany"))
}
# Опис відповідей F028
cat("F028:", attr(data$F028, "label"), "\n")
print(attr(data$F028, "labels"))

# Перевірка вагових змінних
grep(
  "weight",
  sapply(data, function(x) attr(x, "label")),
  ignore.case = TRUE,
  value = TRUE
)

# Кількість валідних відповідей за роками
for (year in c(1997, 2006, 2013, 2018)) {
  cat("\nYEAR:", year, "\n")
  print(table(
    germany$F028[germany$S020 == year],
    useNA = "ifany"
  ))
}
# 1. Знаходимо змінні віку та року народження
labels <- sapply(data, function(x) attr(x, "label"))

age_vars <- grep(
  "age|year of birth|birth",
  labels,
  ignore.case = TRUE,
  value = FALSE
)

data.frame(
  variable = names(data)[age_vars],
  description = labels[age_vars]
)

# 2. Перевіряємо ваги в Німеччині
summary(germany$pwgt)
summary(germany$S017)
summary(germany$S018)
summary(germany$S019)

# 3. Перевіряємо кількість відповідей F028
# за роками без пропущених значень
for (year in c(1997, 2006, 2013, 2018)) {
  x <- germany$F028[germany$S020 == year]
  cat(
    "\nРік:", year,
    "| Валідні:", sum(x %in% 1:8, na.rm = TRUE),
    "| Пропущені:", sum(!x %in% 1:8, na.rm = TRUE),
    "\n"
  )
}
# Перевірка року народження
cat("X002:", attr(data$X002, "label"), "\n")
summary(germany$X002)

# Перевірка віку
cat("\nX003:", attr(data$X003, "label"), "\n")
summary(germany$X003)

# Роки народження за хвилями
for (year in c(1997, 2006, 2013, 2018)) {
  x <- germany$X002[germany$S020 == year]
  
  cat("\nОпитування:", year, "\n")
  print(summary(x))
}

# Перевірка ваги
cat("\nS017:", attr(data$S017, "label"), "\n")
# Залишаємо лише чотири хвилі та коректні роки народження
analysis_data <- germany[
  germany$S020 %in% c(1997, 2006, 2013, 2018) &
    germany$X002 >= 1900 &
    germany$X002 <= 2000,
]

# Поділ на покоління за десятиліттями народження
analysis_data$cohort <- paste0(
  floor(analysis_data$X002 / 10) * 10,
  "-",
  floor(analysis_data$X002 / 10) * 10 + 9
)

# Believing: 1 = релігійна людина
analysis_data$believing <- ifelse(
  analysis_data$F034 %in% 1:3,
  as.numeric(analysis_data$F034 == 1),
  NA
)

# Belonging: 0 = не належить до конфесії, 1–9 = належить
analysis_data$belonging <- ifelse(
  analysis_data$F025 %in% 0:9,
  as.numeric(analysis_data$F025 > 0),
  NA
)

# Practice: відвідує служби щонайменше раз на місяць
analysis_data$practice <- ifelse(
  analysis_data$F028 %in% 1:8,
  as.numeric(analysis_data$F028 %in% 1:3),
  NA
)

# Відсотки за поколіннями та роками опитування
results <- aggregate(
  analysis_data[c("believing", "belonging", "practice")],
  by = list(
    year = analysis_data$S020,
    cohort = analysis_data$cohort
  ),
  FUN = function(x) round(mean(x, na.rm = TRUE) * 100, 1)
)

# Кількість дійсних відповідей для кожного показника
sample_sizes <- aggregate(
  analysis_data[c("believing", "belonging", "practice")],
  by = list(
    year = analysis_data$S020,
    cohort = analysis_data$cohort
  ),
  FUN = function(x) sum(!is.na(x))
)

names(sample_sizes)[3:5] <- c("N_believing", "N_belonging", "N_practice")

# Об'єднуємо результати
results <- merge(results, sample_sizes, by = c("year", "cohort"))
results <- results[order(results$year, results$cohort), ]

print(results, row.names = FALSE)
# 1. Створюємо набір даних для аналізу
analysis_data <- germany[
  germany$S020 %in% c(1997, 2006, 2013, 2018) &
    germany$X002 >= 1900 &
    germany$X002 <= 2000, ]

# 2. Створюємо покоління
analysis_data$cohort <- paste0(
  floor(analysis_data$X002 / 10) * 10,
  "-",
  floor(analysis_data$X002 / 10) * 10 + 9
)

# 3. Розраховуємо три показники
analysis_data$believing <- ifelse(
  analysis_data$F034 %in% 1:3,
  as.numeric(analysis_data$F034 == 1), NA
)

analysis_data$belonging <- ifelse(
  analysis_data$F025 %in% 0:9,
  as.numeric(analysis_data$F025 > 0), NA
)

analysis_data$practice <- ifelse(
  analysis_data$F028 %in% 1:8,
  as.numeric(analysis_data$F028 %in% 1:3), NA
)

# 4. Розраховуємо відсотки
results <- aggregate(
  analysis_data[c("believing", "belonging", "practice")],
  by = list(year = analysis_data$S020,
            cohort = analysis_data$cohort),
  FUN = function(x) round(mean(x, na.rm = TRUE) * 100, 1)
)

# 5. Розраховуємо кількість відповідей
sample_sizes <- aggregate(
  analysis_data[c("believing", "belonging", "practice")],
  by = list(year = analysis_data$S020,
            cohort = analysis_data$cohort),
  FUN = function(x) sum(!is.na(x))
)

# 6. Об'єднуємо таблиці
names(sample_sizes)[3:5] <- c(
  "N_believing", "N_belonging", "N_practice"
)

results <- merge(
  results, sample_sizes,
  by = c("year", "cohort")
)

results <- results[order(results$year, results$cohort), ]

# 7. Виводимо результат
print(results, row.names = FALSE)
# Основні покоління для порівняння
main_cohorts <- results[
  results$cohort %in% c(
    "1930-1939", "1940-1949",
    "1950-1959", "1960-1969", "1970-1979"
  ), ]

# Перевіряємо таблицю
print(main_cohorts, row.names = FALSE)

# Підготовка даних для графіків
believing_matrix <- xtabs(
  believing ~ year + cohort, data = main_cohorts
)

belonging_matrix <- xtabs(
  belonging ~ year + cohort, data = main_cohorts
)

practice_matrix <- xtabs(
  practice ~ year + cohort, data = main_cohorts
)

# Графік 1: Believing
matplot(
  as.numeric(rownames(believing_matrix)),
  believing_matrix,
  type = "b", pch = 1:5, lty = 1,
  xlab = "Рік опитування",
  ylab = "Релігійні люди, %",
  main = "Believing: релігійна самоідентифікація",
  ylim = c(0, 100)
)
legend("topright", colnames(believing_matrix),
       col = 1:5, pch = 1:5, lty = 1, cex = 0.7)

# Графік 2: Belonging
matplot(
  as.numeric(rownames(belonging_matrix)),
  belonging_matrix,
  type = "b", pch = 1:5, lty = 1,
  xlab = "Рік опитування",
  ylab = "Належність до конфесії, %",
  main = "Belonging: релігійна належність",
  ylim = c(0, 100)
)
legend("topright", colnames(belonging_matrix),
       col = 1:5, pch = 1:5, lty = 1, cex = 0.7)

# Графік 3: Practice
matplot(
  as.numeric(rownames(practice_matrix)),
  practice_matrix,
  type = "b", pch = 1:5, lty = 1,
  xlab = "Рік опитування",
  ylab = "Відвідують служби щомісяця або частіше, %",
  main = "Practice: релігійна практика",
  ylim = c(0, 100)
)
legend("topright", colnames(practice_matrix),
       col = 1:5, pch = 1:5, lty = 1, cex = 0.7)
# Показники для перевірки
indicators <- c("believing", "belonging", "practice")

# Покоління
cohorts <- c(
  "1930-1939", "1940-1949", "1950-1959",
  "1960-1969", "1970-1979"
)

validation_list <- list()
k <- 1

for (indicator in indicators) {
  for (cohort_name in cohorts) {
    
    train <- main_cohorts[
      main_cohorts$cohort == cohort_name &
        main_cohorts$year %in% c(2006, 2013, 2018), ]
    
    test <- main_cohorts[
      main_cohorts$cohort == cohort_name &
        main_cohorts$year == 1997, ]
    
    model <- lm(
      as.formula(paste(indicator, "~ year")),
      data = train
    )
    
    prediction <- predict(
      model,
      newdata = data.frame(year = 1997),
      interval = "prediction",
      level = 0.95
    )
    
    validation_list[[k]] <- data.frame(
      indicator = indicator,
      cohort = cohort_name,
      actual_1997 = test[[indicator]],
      predicted_1997 = round(prediction[1, "fit"], 1),
      lower_95 = round(prediction[1, "lwr"], 1),
      upper_95 = round(prediction[1, "upr"], 1)
    )
    
    k <- k + 1
  }
}

validation_results <- do.call(rbind, validation_list)

print(validation_results, row.names = FALSE)
# Абсолютна помилка для кожного прогнозу
validation_results$error <- abs(
  validation_results$actual_1997 -
    validation_results$predicted_1997
)

# Середня абсолютна помилка за показниками
validation_summary <- aggregate(
  error ~ indicator,
  data = validation_results,
  FUN = function(x) round(mean(x), 2)
)

print(validation_summary, row.names = FALSE)

# Загальна середня помилка
cat(
  "\nЗагальна MAE:",
  round(mean(validation_results$error), 2),
  "відсоткових пунктів\n"
)
# Перевірка логістичної моделі на 1997 році

validation_logit_list <- list()
k <- 1

for (indicator in indicators) {
  for (cohort_name in cohorts) {
    
    train <- main_cohorts[
      main_cohorts$cohort == cohort_name &
        main_cohorts$year %in% c(2006, 2013, 2018), ]
    
    test <- main_cohorts[
      main_cohorts$cohort == cohort_name &
        main_cohorts$year == 1997, ]
    
    # Перетворюємо відсотки на частки
    train$logit_value <- qlogis(
      train[[indicator]] / 100
    )
    
    # Лінійна модель на логіт-шкалі
    model <- lm(logit_value ~ year, data = train)
    
    prediction <- predict(
      model,
      newdata = data.frame(year = 1997),
      interval = "prediction",
      level = 0.95
    )
    
    # Повертаємо результати до відсотків
    prediction_percent <- plogis(prediction) * 100
    
    validation_logit_list[[k]] <- data.frame(
      indicator = indicator,
      cohort = cohort_name,
      actual_1997 = test[[indicator]],
      predicted_1997 = round(prediction_percent[1, "fit"], 1),
      lower_95 = round(prediction_percent[1, "lwr"], 1),
      upper_95 = round(prediction_percent[1, "upr"], 1)
    )
    
    k <- k + 1
  }
}

validation_logit <- do.call(rbind, validation_logit_list)

# Розрахунок помилки
validation_logit$error <- abs(
  validation_logit$actual_1997 -
    validation_logit$predicted_1997
)

# Середня помилка за показниками
logit_summary <- aggregate(
  error ~ indicator,
  data = validation_logit,
  FUN = function(x) round(mean(x), 2)
)

print(validation_logit, row.names = FALSE)
print(logit_summary, row.names = FALSE)

cat(
  "\nЗагальна MAE логістичної моделі:",
  round(mean(validation_logit$error), 2),
  "відсоткових пунктів\n"
)
# Прогноз на 2036 рік
forecast_list <- list()
k <- 1

for (indicator in indicators) {
  for (cohort_name in cohorts) {
    
    train <- main_cohorts[
      main_cohorts$cohort == cohort_name, ]
    
    # Логіт-перетворення
    train$logit_value <- qlogis(
      train[[indicator]] / 100
    )
    
    # Модель
    model <- lm(logit_value ~ year, data = train)
    
    # Прогноз на 2036 рік з 95% інтервалом
    prediction <- predict(
      model,
      newdata = data.frame(year = 2036),
      interval = "prediction",
      level = 0.95
    )
    
    # Повернення до відсотків
    prediction_percent <- plogis(prediction) * 100
    
    forecast_list[[k]] <- data.frame(
      indicator = indicator,
      cohort = cohort_name,
      forecast_2036 = round(prediction_percent[1, "fit"], 1),
      lower_95 = round(prediction_percent[1, "lwr"], 1),
      upper_95 = round(prediction_percent[1, "upr"], 1)
    )
    
    k <- k + 1
  }
}

forecast_2036 <- do.call(rbind, forecast_list)

print(forecast_2036, row.names = FALSE)
# Підготовка трьох графіків
par(mfrow = c(1, 1))

plot_forecast <- function(indicator, title, y_label) {
  
  historical <- xtabs(
    as.formula(paste(indicator, "~ year + cohort")),
    data = main_cohorts
  )
  
  plot(
    as.numeric(rownames(historical)),
    historical[, 1],
    type = "n",
    xlim = c(1997, 2036),
    ylim = c(0, 100),
    xlab = "Рік",
    ylab = y_label,
    main = title
  )
  
  # Історичні значення
  matplot(
    as.numeric(rownames(historical)),
    historical,
    type = "b",
    pch = 1:5,
    lty = 1,
    add = TRUE
  )
  
  # Прогноз і 95% інтервали
  for (j in seq_along(cohorts)) {
    
    f <- forecast_2036[
      forecast_2036$indicator == indicator &
        forecast_2036$cohort == cohorts[j], ]
    
    last_value <- historical[
      "2018", cohorts[j]
    ]
    
    segments(
      2018, last_value,
      2036, f$forecast_2036,
      lty = 2,
      col = j
    )
    
    segments(
      2036, f$lower_95,
      2036, f$upper_95,
      col = j,
      lwd = 2
    )
    
    points(
      2036, f$forecast_2036,
      pch = 19,
      col = j
    )
  }
  
  legend(
    "topright",
    legend = cohorts,
    col = 1:5,
    pch = 1:5,
    lty = 1,
    cex = 0.7
  )
}

# Графік 1
plot_forecast(
  "believing",
  "Believing: прогноз до 2036 року",
  "Релігійна самоідентифікація, %"
)

# Графік 2
plot_forecast(
  "belonging",
  "Belonging: прогноз до 2036 року",
  "Належність до конфесії, %"
)

# Графік 3
plot_forecast(
  "practice",
  "Practice: прогноз до 2036 року",
  "Релігійна практика, %"
)
# Створюємо папку для графіків
dir.create("figures", showWarnings = FALSE)

# Believing
png("figures/believing_forecast.png",
    width = 1200, height = 800, res = 120)
plot_forecast("believing",
              "Believing: forecast to 2036",
              "Religious self-identification, %")
dev.off()

# Belonging
png("figures/belonging_forecast.png",
    width = 1200, height = 800, res = 120)
plot_forecast("belonging",
              "Belonging: forecast to 2036",
              "Religious affiliation, %")
dev.off()

# Practice
png("figures/practice_forecast.png",
    width = 1200, height = 800, res = 120)
plot_forecast("practice",
              "Practice: forecast to 2036",
              "Monthly or more frequent attendance, %")
dev.off()
list.files("figures")
getwd()
