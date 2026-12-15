list.files()
# Завантаження датасету
raw_data <- readRDS("Trends_VS_1981_2022_Rds_v4_1.rds")

# Перевірка
cat("Датасет успішно завантажено!\n")
cat("Розмір датасету:", dim(raw_data), "\n")

# Перевірка змінних
names(raw_data)[1:20]
# Перевірка потрібних змінних
required_vars <- c(
  "S003", "S020", "X002",
  "F024", "F025", "F028", "F034", "S017"
)

missing_vars <- setdiff(required_vars, names(raw_data))

if (length(missing_vars) > 0) {
  stop(paste("Відсутні змінні:", paste(missing_vars, collapse = ", ")))
} else {
  cat("Усі необхідні змінні присутні.\n")
}

# Перевірка хвиль дослідження
table(haven::zap_labels(raw_data$S020), useNA = "ifany")

# Перевірка коду Німеччини
table(raw_data$S003, useNA = "ifany")[names(table(raw_data$S003)) == "276"]
# Відбір Німеччини
germany <- raw_data[raw_data$S003 == 276, ]

# Перевірка кількості респондентів за роками
table(germany$S020)

# Перевірка описів змінних
variables <- c("F024", "F025", "F028", "F034", "S017")

for (v in variables) {
  cat("\n-------------------------\n")
  cat("Змінна:", v, "\n")
  cat("Опис:", attr(germany[[v]], "label"), "\n")
  cat("Мітки відповідей:\n")
  print(attr(germany[[v]], "labels"))
  cat("Розподіл відповідей:\n")
  print(table(germany[[v]], useNA = "ifany"))
}
# Перевірка атрибутів змінних
for (v in c("F024", "F025", "F028", "F034", "S017")) {
  cat("\n", v, "\n")
  print(attributes(germany[[v]]))
}

# Розподіл відповідей за роками
for (v in c("F025", "F028", "F034")) {
  cat("\nЗмінна:", v, "\n")
  print(table(germany$S020, germany[[v]], useNA = "ifany"))
}

# Перевірка ваг
summary(germany$S017)
# Перевіряємо, чи встановлений пакет для читання Excel
requireNamespace("readxl", quietly = TRUE)
print(requireNamespace("readxl", quietly = TRUE))
library(readxl)

file <- "F00003844_WVS_Time_Series_List_of_Variables_and_equivalences_1981.xlsx"

excel_sheets(file)
codebook <- read_excel(file, sheet = "Hoja1")

# Розмір таблиці
dim(codebook)

# Назви перших колонок
names(codebook)

# Перші 10 рядків
head(codebook, 10)
# Знаходимо F025, F028 та F034 у кодовій книзі
codebook[codebook$Variable %in% c("F025", "F028", "F034"), ]
# Кількість валідних відповідей за роками
for (v in c("F025", "F028", "F034")) {
  cat("\nЗмінна:", v, "\n")
  
  valid <- !germany[[v]] %in% c(-5, -4, -3, -2, -1)
  
  print(
    aggregate(
      valid ~ S020,
      data = germany,
      FUN = sum
    )
  )
}
# Перевіряємо вагу за роками
aggregate(
  S017 ~ S020,
  data = germany,
  FUN = function(x) c(
    min = min(x, na.rm = TRUE),
    mean = mean(x, na.rm = TRUE),
    max = max(x, na.rm = TRUE),
    missing = sum(is.na(x))
  )
)
codebook[grepl("weight", codebook$Title, ignore.case = TRUE), ]
# Перевіряємо наявність альтернативних ваг
c(
  S017 = "S017" %in% names(germany),
  S018 = "S018" %in% names(germany),
  PWGHT = "PWGHT" %in% names(germany)
)

# Перевіряємо S018 за роками
aggregate(
  S018 ~ S020,
  data = germany,
  FUN = function(x) c(
    min = min(x, na.rm = TRUE),
    mean = mean(x, na.rm = TRUE),
    max = max(x, na.rm = TRUE),
    missing = sum(is.na(x))
  )
)
# Перевіряємо всі рядки, пов'язані з вагами
codebook[
  codebook$Variable %in% c("S017", "S018", "PWGHT"),
]
# Порівняння зваженої та незваженої частки релігійних людей

germany$religious_test <- ifelse(
  germany$F034 %in% 1:3,
  as.numeric(germany$F034 == 1),
  NA_real_
)

comparison <- do.call(rbind, lapply(
  sort(unique(germany$S020)),
  function(y) {
    d <- germany[germany$S020 == y & !is.na(germany$religious_test), ]
    
    data.frame(
      year = y,
      unweighted = mean(d$religious_test) * 100,
      weighted = weighted.mean(d$religious_test, d$S017) * 100
    )
  }
))

print(comparison, row.names = FALSE)
for (y in sort(unique(germany$S020))) {
  d <- germany[germany$S020 == y, ]
  
  cat("\nРік:", y, "\n")
  
  print(quantile(
    d$S017,
    probs = c(0, 0.25, 0.5, 0.75, 0.9, 0.95, 0.99, 1),
    na.rm = TRUE
  ))
  
  cat("Кількість ваг понад 2:",
      sum(d$S017 > 2, na.rm = TRUE), "\n")
}
for (y in sort(unique(germany$S020))) {
  d <- germany[germany$S020 == y, ]
  w <- d$S017
  
  effective_n <- sum(w)^2 / sum(w^2)
  
  cat(
    "\nРік:", y,
    "\nЗвичайний розмір вибірки:", nrow(d),
    "\nЕфективний розмір вибірки:", round(effective_n, 1),
    "\n"
  )
}
# Належність до релігійної конфесії
germany$belonging <- ifelse(
  germany$F025 %in% 0:9,
  as.numeric(germany$F025 > 0),
  NA_real_
)

# Самооцінка релігійності
germany$believing <- ifelse(
  germany$F034 %in% 1:3,
  as.numeric(germany$F034 == 1),
  NA_real_
)
table(germany$belonging, useNA = "ifany")
table(germany$believing, useNA = "ifany")
# Перевіряємо відповідність кодів F028 за роками
for (y in sort(unique(germany$S020))) {
  cat("\nРік:", y, "\n")
  print(table(germany$F028[germany$S020 == y]))
}
codebook[codebook$Variable == "F028", "Title"]
# Релігійна практика: відвідування служб щонайменше раз на місяць
germany$practice <- ifelse(
  germany$F028 %in% 1:8,
  as.numeric(germany$F028 %in% 1:3),
  NA_real_
)

# Перевіряємо розподіл
table(germany$practice, useNA = "ifany")
# Розрахунок зважених часток за роками
indicators <- c("belonging", "believing", "practice")

results <- do.call(rbind, lapply(indicators, function(v) {
  
  do.call(rbind, lapply(sort(unique(germany$S020)), function(y) {
    
    d <- germany[
      germany$S020 == y & !is.na(germany[[v]]),
    ]
    
    data.frame(
      indicator = v,
      year = y,
      N = nrow(d),
      unweighted = mean(d[[v]]) * 100,
      weighted = weighted.mean(d[[v]], d$S017) * 100
    )
  }))
}))

print(results, row.names = FALSE)
# Перевірка ваг S017 за роками
weight_check <- do.call(rbind, lapply(
  sort(unique(germany$S020)),
  function(y) {
    w <- germany$S017[germany$S020 == y]
    
    data.frame(
      year = y,
      N = length(w),
      min = min(w),
      median = median(w),
      mean = mean(w),
      q90 = quantile(w, 0.90),
      q95 = quantile(w, 0.95),
      q99 = quantile(w, 0.99),
      max = max(w)
    )
  }
))

print(weight_check, row.names = FALSE)
# Перевіряємо наявність S018
"S018" %in% names(germany)

# Порівнюємо зважені частки за S017 і S018
comparison <- do.call(rbind, lapply(
  c("belonging", "believing", "practice"),
  function(v) {
    do.call(rbind, lapply(sort(unique(germany$S020)), function(y) {
      
      d <- germany[
        germany$S020 == y & !is.na(germany[[v]]),
      ]
      
      data.frame(
        indicator = v,
        year = y,
        S017 = weighted.mean(d[[v]], d$S017) * 100,
        S018 = weighted.mean(d[[v]], d$S018) * 100
      )
    }))
  }
))

print(comparison, row.names = FALSE)
aggregate(
  S018 ~ S020,
  data = germany,
  FUN = function(x) {
    c(
      min = min(x),
      median = median(x),
      max = max(x),
      unique = length(unique(x))
    )
  }
)
# Кількість респондентів у кожному поколінні за роками

germany$cohort <- paste0(
  floor(germany$X002 / 10) * 10,
  "-",
  floor(germany$X002 / 10) * 10 + 9
)

cohort_check <- as.data.frame(
  table(germany$S020, germany$cohort)
)

names(cohort_check) <- c("year", "cohort", "N")

cohort_check <- cohort_check[cohort_check$N > 0, ]

print(cohort_check, row.names = FALSE)
# Залишаємо лише реальні роки народження
germany$cohort <- ifelse(
  !is.na(germany$X002) &
    germany$X002 >= 1900 &
    germany$X002 <= 2018,
  paste0(
    floor(germany$X002 / 10) * 10,
    "-",
    floor(germany$X002 / 10) * 10 + 9
  ),
  NA
)

# Перевіряємо кількість респондентів у когортах
cohort_check <- as.data.frame(
  table(germany$S020, germany$cohort)
)

names(cohort_check) <- c("year", "cohort", "N")
cohort_check <- cohort_check[
  cohort_check$N > 0 & !is.na(cohort_check$cohort),
]

print(cohort_check, row.names = FALSE)
cohort_indicators <- do.call(rbind, lapply(
  c("belonging", "believing", "practice"),
  function(v) {
    aggregate(
      germany[[v]],
      by = list(
        year = germany$S020,
        cohort = germany$cohort
      ),
      FUN = function(x) sum(!is.na(x))
    ) |>
      transform(indicator = v)
  }
))

names(cohort_indicators)[3] <- "N_valid"

cohort_indicators <- cohort_indicators[
  !is.na(cohort_indicators$cohort) &
    cohort_indicators$N_valid > 0,
]

print(cohort_indicators, row.names = FALSE)
cohort_results <- do.call(rbind, lapply(
  c("belonging", "believing", "practice"),
  function(v) {
    aggregate(
      germany[[v]],
      by = list(
        year = germany$S020,
        cohort = germany$cohort
      ),
      FUN = function(x) {
        mean(x, na.rm = TRUE) * 100
      }
    ) |>
      transform(indicator = v)
  }
))

names(cohort_results)[3] <- "percentage"

cohort_results <- cohort_results[
  !is.na(cohort_results$cohort) &
    cohort_results$cohort %in% c(
      "1930-1939", "1940-1949", "1950-1959",
      "1960-1969", "1970-1979", "1980-1989",
      "1990-1999"
    ),
]

print(cohort_results, row.names = FALSE)
cohort_weighted <- do.call(rbind, lapply(
  c("belonging", "believing", "practice"),
  function(v) {
    do.call(rbind, lapply(
      sort(unique(germany$S020)),
      function(y) {
        do.call(rbind, lapply(
          sort(unique(na.omit(germany$cohort))),
          function(c) {
            
            d <- germany[
              germany$S020 == y &
                germany$cohort == c &
                !is.na(germany[[v]]) &
                !is.na(germany$S017) &
                germany$S017 > 0,
            ]
            
            if (nrow(d) == 0) return(NULL)
            
            data.frame(
              indicator = v,
              year = y,
              cohort = c,
              N = nrow(d),
              unweighted = mean(d[[v]]) * 100,
              weighted = weighted.mean(
                d[[v]], d$S017
              ) * 100,
              effective_N = sum(d$S017)^2 /
                sum(d$S017^2)
            )
          }
        ))
      }
    ))
  }
))

cohort_weighted <- cohort_weighted[
  cohort_weighted$cohort %in% c(
    "1930-1939", "1940-1949", "1950-1959",
    "1960-1969", "1970-1979", "1980-1989",
    "1990-1999"
  ),
]

print(cohort_weighted, row.names = FALSE)
cohort_weighted <- do.call(rbind, lapply(
  c("belonging", "believing", "practice"),
  function(v) {
    do.call(rbind, lapply(
      sort(unique(germany$S020)),
      function(y) {
        do.call(rbind, lapply(
          sort(unique(na.omit(germany$cohort))),
          function(c) {
            
            idx <- which(
              germany$S020 == y &
                germany$cohort == c &
                !is.na(germany[[v]]) &
                !is.na(germany$S017) &
                is.finite(germany$S017) &
                germany$S017 > 0
            )
            
            d <- germany[idx, ]
            
            if (nrow(d) == 0) return(NULL)
            
            data.frame(
              indicator = v,
              year = y,
              cohort = c,
              N = nrow(d),
              unweighted = mean(d[[v]]) * 100,
              weighted = weighted.mean(
                d[[v]], d$S017
              ) * 100,
              effective_N = sum(d$S017)^2 /
                sum(d$S017^2)
            )
          }
        ))
      }
    ))
  }
))

cohort_weighted <- cohort_weighted[
  cohort_weighted$cohort %in% c(
    "1930-1939", "1940-1949", "1950-1959",
    "1960-1969", "1970-1979", "1980-1989",
    "1990-1999"
  ),
]

print(cohort_weighted, row.names = FALSE)
cohort_weighted$difference <- round(
  cohort_weighted$weighted -
    cohort_weighted$unweighted,
  2
)

cohort_weighted <- cohort_weighted[
  order(-abs(cohort_weighted$difference)),
]

print(
  cohort_weighted[
    , c("indicator", "year", "cohort",
        "unweighted", "weighted", "difference",
        "effective_N")
  ],
  row.names = FALSE
)
weight_check_2013 <- do.call(rbind, lapply(
  sort(unique(na.omit(germany$cohort))),
  function(cohort_name) {
    
    d <- germany[
      which(
        !is.na(germany$S020) &
          germany$S020 == 2013 &
          !is.na(germany$cohort) &
          germany$cohort == cohort_name &
          !is.na(germany$S017) &
          is.finite(germany$S017) &
          germany$S017 > 0
      ),
    ]
    
    if (nrow(d) == 0) return(NULL)
    
    data.frame(
      cohort = cohort_name,
      N = nrow(d),
      min_weight = min(d$S017),
      median_weight = median(d$S017),
      mean_weight = mean(d$S017),
      max_weight = max(d$S017),
      effective_N = sum(d$S017)^2 / sum(d$S017^2)
    )
  }
))

print(weight_check_2013, row.names = FALSE)
weight_summary <- do.call(rbind, lapply(
  sort(unique(germany$S020)),
  function(y) {
    
    d <- germany[
      which(
        !is.na(germany$S020) &
          germany$S020 == y &
          !is.na(germany$S017) &
          is.finite(germany$S017) &
          germany$S017 > 0
      ),
    ]
    
    data.frame(
      year = y,
      N = nrow(d),
      min_weight = min(d$S017),
      median_weight = median(d$S017),
      mean_weight = mean(d$S017),
      max_weight = max(d$S017),
      effective_N = sum(d$S017)^2 / sum(d$S017^2)
    )
  }
))

print(weight_summary, row.names = FALSE)
subset(
  cohort_weighted,
  year == 2013,
  select = c(
    indicator, cohort, N,
    unweighted, weighted, effective_N
  )
)
# Перевіряємо, скільки різних значень мають ваги
# та дослідження у кожному році

weight_diagnostic <- do.call(rbind, lapply(
  sort(unique(germany$S020)),
  function(y) {
    
    d <- germany[
      which(!is.na(germany$S020) & germany$S020 == y),
    ]
    
    data.frame(
      year = y,
      S017_unique = length(unique(d$S017)),
      S018_unique = length(unique(d$S018)),
      S017_S018_correlation = cor(
        d$S017, d$S018,
        use = "complete.obs"
      ),
      studies = length(unique(d$studyno))
    )
  }
))

print(weight_diagnostic, row.names = FALSE)

# Окремо дивимося дослідження за 2013 рік
table(
  germany$studyno[germany$S020 == 2013],
  useNA = "ifany"
)
str(germany$S017)

summary(germany$S017)

# Перевіряємо кількість значень ваг понад 2
table(
  germany$S020,
  germany$S017 > 2,
  useNA = "ifany"
)
# Перевіряємо підписи змінних
attr(germany$S017, "label")
attr(germany$S018, "label")
attr(germany$S021, "label")

# Перевіряємо значення S018 у 2013 році
summary(germany$S018[germany$S020 == 2013])

# Перевіряємо ідентифікатор вибірки
table(
  germany$S021[germany$S020 == 2013],
  useNA = "ifany"
)
main_cohort_results <- subset(
  cohort_weighted,
  cohort %in% c(
    "1930-1939", "1940-1949", "1950-1959",
    "1960-1969", "1970-1979", "1980-1989"
  )
)

main_cohort_results <- main_cohort_results[
  order(
    match(
      main_cohort_results$indicator,
      c("belonging", "believing", "practice")
    ),
    main_cohort_results$cohort,
    main_cohort_results$year
  ),
]

print(
  main_cohort_results[
    , c("indicator", "year", "cohort", "N",
        "weighted", "effective_N")
  ],
  row.names = FALSE
)
trend_changes <- main_cohort_results[
  order(
    main_cohort_results$indicator,
    main_cohort_results$cohort,
    main_cohort_results$year
  ),
]

trend_changes$change <- ave(
  trend_changes$weighted,
  trend_changes$indicator,
  trend_changes$cohort,
  FUN = function(x) c(NA, diff(x))
)

print(
  trend_changes[
    , c("indicator", "cohort", "year", "weighted", "change")
  ],
  row.names = FALSE
)
sensitivity_check <- main_cohort_results[
  ,
  c("indicator", "year", "cohort", "N",
    "unweighted", "weighted", "effective_N")
]

sensitivity_check$difference <- round(
  sensitivity_check$weighted -
    sensitivity_check$unweighted,
  2
)

sensitivity_check <- sensitivity_check[
  order(-abs(sensitivity_check$difference)),
]

print(
  sensitivity_check[
    , c("indicator", "year", "cohort", "N",
        "unweighted", "weighted", "difference",
        "effective_N")
  ],
  row.names = FALSE
)
indicators <- c("belonging", "believing", "practice")

selected_cohorts <- c(
  "1930-1939", "1940-1949", "1950-1959",
  "1960-1969", "1970-1979", "1980-1989"
)

model_data <- do.call(rbind, lapply(indicators, function(v) {
  
  d <- germany[
    germany$cohort %in% selected_cohorts &
      !is.na(germany[[v]]) &
      !is.na(germany$S017) &
      is.finite(germany$S017) &
      germany$S017 > 0,
  ]
  
  data.frame(
    indicator = v,
    year = as.numeric(d$S020),
    cohort = d$cohort,
    outcome = as.numeric(d[[v]]),
    weight = d$S017
  )
}))

model_data$cohort <- factor(
  model_data$cohort,
  levels = selected_cohorts
)

# Перевіряємо кількість спостережень
with(model_data, table(indicator, year))

# Перевіряємо розподіл за когортами
with(model_data, table(cohort, year))

# Перевіряємо структуру
str(model_data)
belonging_data <- subset(
  model_data,
  indicator == "belonging"
)

belonging_model <- glm(
  outcome ~ year + cohort,
  data = belonging_data,
  family = quasibinomial(link = "logit"),
  weights = weight
)

summary(belonging_model)
belonging_data$year_factor <- factor(
  belonging_data$year
)

belonging_model_factor <- glm(
  outcome ~ year_factor + cohort,
  data = belonging_data,
  family = quasibinomial(link = "logit"),
  weights = weight
)

summary(belonging_model_factor)
belonging_model_interaction <- glm(
  outcome ~ year_factor * cohort,
  data = belonging_data,
  family = quasibinomial(link = "logit"),
  weights = weight
)

summary(belonging_model_interaction)

# Порівнюємо залишкові девіанси
c(
  additive = deviance(belonging_model_factor),
  interaction = deviance(belonging_model_interaction)
)
anova(
  belonging_model_factor,
  belonging_model_interaction,
  test = "F"
)
belonging_train <- subset(
  belonging_data,
  year < 2018
)

belonging_test <- subset(
  belonging_data,
  year == 2018
)

belonging_backcast_model <- glm(
  outcome ~ year + cohort,
  data = belonging_train,
  family = quasibinomial(link = "logit"),
  weights = weight
)

belonging_test$predicted <- predict(
  belonging_backcast_model,
  newdata = belonging_test,
  type = "response"
)

backcast_results <- do.call(
  rbind,
  lapply(
    levels(belonging_test$cohort),
    function(c) {
      d <- subset(belonging_test, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

print(backcast_results, row.names = FALSE)
believing_data <- subset(
  model_data,
  indicator == "believing"
)

believing_train <- subset(
  believing_data,
  year < 2018
)

believing_test <- subset(
  believing_data,
  year == 2018
)

believing_backcast_model <- glm(
  outcome ~ year + cohort,
  data = believing_train,
  family = quasibinomial(link = "logit"),
  weights = weight
)

believing_test$predicted <- predict(
  believing_backcast_model,
  newdata = believing_test,
  type = "response"
)
believing_backcast_results <- do.call(
  rbind,
  lapply(
    levels(believing_test$cohort),
    function(c) {
      d <- subset(believing_test, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

print(believing_backcast_results, row.names = FALSE)
practice_data <- subset(
  model_data,
  indicator == "practice"
)

practice_train <- subset(
  practice_data,
  year < 2018
)

practice_test <- subset(
  practice_data,
  year == 2018
)

practice_backcast_model <- glm(
  outcome ~ year + cohort,
  data = practice_train,
  family = quasibinomial(link = "logit"),
  weights = weight
)

practice_test$predicted <- predict(
  practice_backcast_model,
  newdata = practice_test,
  type = "response"
)
practice_backcast_results <- do.call(
  rbind,
  lapply(
    levels(practice_test$cohort),
    function(c) {
      d <- subset(practice_test, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

print(practice_backcast_results, row.names = FALSE)
all_backcast_results <- rbind(
  transform(backcast_results, indicator = "belonging"),
  transform(believing_backcast_results, indicator = "believing"),
  transform(practice_backcast_results, indicator = "practice")
)

all_backcast_results$error <- (
  all_backcast_results$predicted -
    all_backcast_results$actual
) * 100

print(all_backcast_results, row.names = FALSE)
backcast_summary <- aggregate(
  abs(error) ~ indicator,
  data = all_backcast_results,
  FUN = mean
)

names(backcast_summary)[2] <- "MAE"

print(backcast_summary, row.names = FALSE)
belonging_train_2013 <- subset(
  belonging_data,
  year < 2013
)

belonging_test_2013 <- subset(
  belonging_data,
  year == 2013
)

belonging_model_2013 <- glm(
  outcome ~ year + cohort,
  data = belonging_train_2013,
  family = quasibinomial(link = "logit"),
  weights = weight
)

belonging_test_2013$predicted <- predict(
  belonging_model_2013,
  newdata = belonging_test_2013,
  type = "response"
)
belonging_results_2013 <- do.call(
  rbind,
  lapply(
    levels(belonging_test_2013$cohort),
    function(c) {
      d <- subset(belonging_test_2013, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

belonging_results_2013$error <- (
  belonging_results_2013$predicted -
    belonging_results_2013$actual
) * 100

print(belonging_results_2013, row.names = FALSE)
believing_train_2013 <- subset(
  believing_data,
  year < 2013
)

believing_test_2013 <- subset(
  believing_data,
  year == 2013
)

believing_model_2013 <- glm(
  outcome ~ year + cohort,
  data = believing_train_2013,
  family = quasibinomial(link = "logit"),
  weights = weight
)

believing_test_2013$predicted <- predict(
  believing_model_2013,
  newdata = believing_test_2013,
  type = "response"
)
believing_results_2013 <- do.call(
  rbind,
  lapply(
    levels(believing_test_2013$cohort),
    function(c) {
      d <- subset(believing_test_2013, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

believing_results_2013$error <- (
  believing_results_2013$predicted -
    believing_results_2013$actual
) * 100

print(believing_results_2013, row.names = FALSE)
practice_train_2013 <- subset(
  practice_data,
  year < 2013
)

practice_test_2013 <- subset(
  practice_data,
  year == 2013
)

practice_model_2013 <- glm(
  outcome ~ year + cohort,
  data = practice_train_2013,
  family = quasibinomial(link = "logit"),
  weights = weight
)

practice_test_2013$predicted <- predict(
  practice_model_2013,
  newdata = practice_test_2013,
  type = "response"
)
practice_results_2013 <- do.call(
  rbind,
  lapply(
    levels(practice_test_2013$cohort),
    function(c) {
      d <- subset(practice_test_2013, cohort == c)
      
      if (nrow(d) == 0) return(NULL)
      
      data.frame(
        cohort = c,
        actual = weighted.mean(d$outcome, d$weight),
        predicted = weighted.mean(d$predicted, d$weight)
      )
    }
  )
)

practice_results_2013$error <- (
  practice_results_2013$predicted -
    practice_results_2013$actual
) * 100

print(practice_results_2013, row.names = FALSE)
all_backcast_2013 <- rbind(
  transform(belonging_results_2013, indicator = "belonging"),
  transform(believing_results_2013, indicator = "believing"),
  transform(practice_results_2013, indicator = "practice")
)

all_backcast_2018 <- all_backcast_results

all_backcast_2013$validation_year <- 2013
all_backcast_2018$validation_year <- 2018

all_validation_results <- rbind(
  all_backcast_2013,
  all_backcast_2018
)

validation_summary <- aggregate(
  abs(error) ~ indicator + validation_year,
  data = all_validation_results,
  FUN = mean
)

names(validation_summary)[3] <- "MAE"

print(validation_summary, row.names = FALSE)
believing_model_linear <- glm(
  outcome ~ year + cohort,
  data = believing_train,
  family = quasibinomial(link = "logit"),
  weights = weight
)

believing_model_quadratic <- glm(
  outcome ~ year + I(year^2) + cohort,
  data = believing_train,
  family = quasibinomial(link = "logit"),
  weights = weight
)

summary(believing_model_quadratic)

  # Фінальні моделі для прогнозу на 2036 рік
  
  final_models <- lapply(indicators, function(v) {
    
    d <- subset(model_data, indicator == v)
    
    glm(
      outcome ~ year + cohort,
      data = d,
      family = quasibinomial(link = "logit"),
      weights = weight
    )
  })
  
  names(final_models) <- indicators
  # Дані для прогнозу на 2036 рік
  
  forecast_data <- expand.grid(
    year = 2036,
    cohort = selected_cohorts
  )
  
  forecast_data$cohort <- factor(
    forecast_data$cohort,
    levels = selected_cohorts
  )
  
  # Розрахунок прогнозів для трьох показників
  
  forecast_results <- do.call(rbind, lapply(indicators, function(v) {
    
    predicted <- predict(
      final_models[[v]],
      newdata = forecast_data,
      type = "response"
    )
    
    data.frame(
      indicator = v,
      year = 2036,
      cohort = forecast_data$cohort,
      predicted_percent = predicted * 100
    )
  }))
  
  # Виведення результатів
  
  print(forecast_results, row.names = FALSE)
  
  # Фактичні показники за 2018 рік
  
  actual_2018 <- do.call(rbind, lapply(indicators, function(v) {
    
    d <- subset(model_data, indicator == v & year == 2018)
    
    actual <- aggregate(
      outcome ~ cohort,
      data = d,
      FUN = weighted.mean,
      w = d$weight
    )
    
    data.frame(
      indicator = v,
      cohort = actual$cohort,
      actual_2018 = actual$outcome * 100
    )
  }))
  
  # Порівняння фактичних значень і прогнозу
  
  comparison_2018_2036 <- merge(
    actual_2018,
    forecast_results,
    by = c("indicator", "cohort")
  )
  
  comparison_2018_2036$difference <- 
    comparison_2018_2036$predicted_percent -
    comparison_2018_2036$actual_2018
  
  print(comparison_2018_2036, row.names = FALSE)
  # Фактичні показники за 2018 рік
  
  actual_2018 <- do.call(rbind, lapply(indicators, function(v) {
    
    d <- subset(model_data, indicator == v & year == 2018)
    
    actual <- do.call(rbind, lapply(
      split(d, d$cohort),
      function(g) {
        data.frame(
          cohort = as.character(g$cohort[1]),
          actual_2018 = weighted.mean(g$outcome, g$weight) * 100
        )
      }
    ))
    
    data.frame(
      indicator = v,
      actual
    )
  }))
  
  # Порівняння фактичних значень і прогнозу
  
  comparison_2018_2036 <- merge(
    actual_2018,
    forecast_results,
    by = c("indicator", "cohort")
  )
  
  comparison_2018_2036$difference <-
    comparison_2018_2036$predicted_percent -
    comparison_2018_2036$actual_2018
  
  print(comparison_2018_2036, row.names = FALSE)
  # Перевірка кодів відповідей F028 у Німеччині
  table(germany$F028, useNA = "ifany")
  attr(raw_data$F028, "labels")
  ls()
  str(cohort_weighted)
  str(all_validation_results)
  str(forecast_results)
  table(cohort_weighted$year)
  table(cohort_weighted$cohort)
  # 95% довірчі інтервали для зважених часток
  
  cohort_weighted$proportion <- cohort_weighted$weighted / 100
  
  p <- cohort_weighted$proportion
  n <- cohort_weighted$effective_N
  
  z <- 1.96
  
  cohort_weighted$CI_lower <- 100 * (
    (p + z^2 / (2 * n) -
       z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2))) /
      (1 + z^2 / n)
  )
  
  cohort_weighted$CI_upper <- 100 * (
    (p + z^2 / (2 * n) +
       z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2))) /
      (1 + z^2 / n)
  )
  
  # Збереження таблиці
  
  write.csv(
    cohort_weighted,
    "cohort_results_with_CI.csv",
    row.names = FALSE
  )
  head(cohort_weighted)
  summary(final_models$belonging)
  # Прогноз на 2036 рік з 95% довірчими інтервалами
  
  forecast_CI <- do.call(rbind, lapply(indicators, function(v) {
    
    model <- final_models[[v]]
    
    pred <- predict(
      model,
      newdata = forecast_data,
      type = "link",
      se.fit = TRUE
    )
    
    lower <- pred$fit - 1.96 * pred$se.fit
    upper <- pred$fit + 1.96 * pred$se.fit
    
    data.frame(
      indicator = v,
      year = 2036,
      cohort = as.character(forecast_data$cohort),
      predicted = plogis(pred$fit) * 100,
      CI_lower = plogis(lower) * 100,
      CI_upper = plogis(upper) * 100
    )
  }))
  
  print(forecast_CI, row.names = FALSE)
  
  write.csv(
    forecast_CI,
    "forecast_2036_with_CI.csv",
    row.names = FALSE
  )
  
  # Побудова оновлених графіків прогнозу на 2036 рік
  
  library(ggplot2)
  
  for (v in indicators) {
    
    plot_data <- subset(forecast_CI, indicator == v)
    
    p <- ggplot(plot_data, aes(x = cohort, y = predicted)) +
      geom_errorbar(
        aes(ymin = CI_lower, ymax = CI_upper),
        width = 0.18,
        linewidth = 0.8
      ) +
      geom_point(size = 3) +
      geom_line(aes(group = 1), linewidth = 0.6) +
      scale_y_continuous(
        limits = c(0, 100),
        breaks = seq(0, 100, 10)
      ) +
      labs(
        title = paste("Forecast of", v, "in Germany, 2036"),
        subtitle = "Points show predicted percentages; bars show approximate 95% confidence intervals",
        x = "Birth cohort",
        y = "Predicted percentage (%)"
      ) +
      theme_minimal(base_size = 12) +
      theme(
        axis.text.x = element_text(angle = 35, hjust = 1),
        plot.title = element_text(face = "bold"),
        panel.grid.minor = element_blank()
      )
    
    ggsave(
      filename = paste0(v, "_forecast.png"),
      plot = p,
      width = 9,
      height = 6,
      dpi = 300
    )
  }
  
  