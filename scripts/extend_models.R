
# Run from the project root: Rscript scripts/extend_models.R
source("scripts/analyze.R")

serum <- paste0("S", 1:6)
base_formula <- score ~ bmi5 + age10 + sex + bp10
full_formula <- update(base_formula, paste(". ~ . +", paste(serum, collapse = " + ")))
curved_formula <- update(full_formula, . ~ . + I(bmi5^2))

design <- function(formula, train, test) {
  for (name in serum) {
    center <- mean(train[[name]])
    spread <- sd(train[[name]])
    stopifnot(is.finite(spread), spread > 0)
    train[[name]] <- (train[[name]] - center) / spread
    test[[name]] <- (test[[name]] - center) / spread
  }
  list(train = model.matrix(formula, train), test = model.matrix(formula, test))
}

variants <- list(
  "OLS core" = base_formula,
  "Bayes core" = base_formula,
  "OLS + serum" = full_formula,
  "Bayes + serum" = full_formula,
  "Bayes + serum + BMI squared" = curved_formula
)
predictions <- lapply(names(variants), function(name) {
  prediction <- matrix(NA_real_, nrow(d), 2)
  for (fold in 1:10) {
    test <- folds == fold
    x <- design(variants[[name]], d[!test, ], d[test, ])
    response <- y[!test]
    if (startsWith(name, "OLS")) {
      ols_fit <- lm.fit(x$train, response)
      m <- coef(ols_fit)
      V <- chol2inv(chol(crossprod(x$train)))
      df <- ols_fit$df.residual
      variance <- sum(residuals(ols_fit)^2) / df
    } else {
      fit <- bayes(x$train, response, 4)
      m <- fit$m
      V <- fit$V
      df <- 2 * fit$a
      variance <- fit$b / fit$a
    }
    leverage <- rowSums((x$test %*% V) * x$test)
    prediction[test, ] <- 100 * cbind(
      drop(x$test %*% m), qt(.975, df) * sqrt(variance * (1 + leverage))
    )
  }
  stopifnot(all(is.finite(prediction)), all(prediction[, 2] > 0))
  error <- prediction[, 1] - raw$Y
  c(RMSE = sqrt(mean(error^2)), MAE = mean(abs(error)),
    coverage_95 = mean(abs(error) <= prediction[, 2]),
    mean_width_95 = 2 * mean(prediction[, 2]))
})
comparison <- data.frame(model = names(variants), do.call(rbind, predictions))
stopifnot(isTRUE(all.equal(comparison$RMSE[1:2], metrics$RMSE[1:2])))
write.csv(comparison, "reports/generated/extended_cv_metrics.csv", row.names = FALSE)

# Compare expected scores for BMI 25 versus 30 with all other inputs fixed.
profiles <- d[rep(1, 2), ]
profiles$bmi5 <- c(0, 1)
bayes_variants <- variants[startsWith(names(variants), "Bayes")]
contrasts <- lapply(bayes_variants, function(formula) {
  x <- design(formula, d, profiles)
  fit <- bayes(x$train, y, 4)
  contrast <- x$test[2, ] - x$test[1, ]
  estimate <- sum(contrast * fit$m)
  scale <- sqrt(fit$b / fit$a * drop(crossprod(contrast, fit$V %*% contrast)))
  c(estimate = 100 * estimate,
    lower = 100 * (estimate + qt(.025, 2 * fit$a) * scale),
    upper = 100 * (estimate + qt(.975, 2 * fit$a) * scale))
})
bmi <- data.frame(model = names(bayes_variants), do.call(rbind, contrasts))
write.csv(bmi, "reports/generated/extended_bmi_contrasts.csv", row.names = FALSE)
print(comparison, row.names = FALSE)
print(bmi, row.names = FALSE)

