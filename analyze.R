
# Run from the project root: Rscript scripts/analyze.R
options(stringsAsFactors = FALSE)
data_file <- "data/diabetes.tsv"
if (!file.exists(data_file)) {
  download.file("https://www4.stat.ncsu.edu/~boos/var.select/diabetes.tab.txt",
                data_file, mode = "wb")
}
raw <- read.delim(data_file)
stopifnot(nrow(raw) == 442L, !anyNA(raw), setequal(raw$SEX, c(1, 2)))
d <- transform(raw, score = Y / 100, bmi5 = (BMI - 25) / 5,
               age10 = (AGE - 50) / 10, bp10 = (BP - 90) / 10,
               sex = factor(SEX))
formula <- score ~ bmi5 + age10 + sex + bp10
X <- model.matrix(formula, d)
y <- d$score

# beta | variance ~ N(m0, variance * V0); variance ~ InvGamma(a0,b0).
# InvGamma uses density proportional to v^(-a0-1) exp(-b0/v).
m0 <- c(1.5, rep(0, ncol(X) - 1))
a0 <- 3
b0 <- 1.28
bayes <- function(X, y, slope_variance) {
  prior_precision <- diag(1 / c(4, rep(slope_variance, ncol(X) - 1)))
  V <- chol2inv(chol(prior_precision + crossprod(X)))
  m <- drop(V %*% (prior_precision %*% m0 + crossprod(X, y)))
  a <- a0 + length(y) / 2
  delta <- m - m0
  b <- b0 + (sum((y - X %*% m)^2) +
    drop(crossprod(delta, prior_precision %*% delta))) / 2
  list(m = m, V = V, a = a, b = b)
}

ols <- lm(formula, d)
weak <- bayes(X, y, 4)
narrow <- bayes(X, y, 0.0625)
coefficient_row <- function(fit, name) {
  se <- sqrt(fit$b / fit$a * fit$V[2, 2])
  limits <- fit$m[2] + qt(c(.025, .975), 2 * fit$a) * se
  data.frame(model = name, estimate = 100 * fit$m[2],
             lower = 100 * limits[1], upper = 100 * limits[2],
             probability_positive = pt(fit$m[2] / se, 2 * fit$a))
}
ci <- confint(ols)["bmi5", ] * 100
results <- rbind(
  data.frame(model = "OLS", estimate = unname(coef(ols)["bmi5"]) * 100,
             lower = ci[1], upper = ci[2], probability_positive = NA),
  coefficient_row(weak, "Bayes wide"), coefficient_row(narrow, "Bayes narrow")
)

# Identical folds. Fit transformations are fixed in advance.
set.seed(5123)
folds <- sample(rep(1:10, length.out = nrow(d)))
pred <- matrix(NA_real_, nrow(d), 3, dimnames = list(NULL, results$model))
prediction_half_width <- pred
for (fold in 1:10) {
  test <- folds == fold
  x_train <- X[!test, , drop = FALSE]
  x_test <- X[test, , drop = FALSE]
  y_train <- y[!test]
  classical <- lm.fit(x_train, y_train)
  bayes_wide <- bayes(x_train, y_train, 4)
  bayes_narrow <- bayes(x_train, y_train, 0.0625)
  pred[test, ] <- 100 * x_test %*% cbind(classical$coefficients,
                                        bayes_wide$m, bayes_narrow$m)
  leverage <- function(V) rowSums((x_test %*% V) * x_test)
  classical_variance <- sum(classical$residuals^2) / classical$df.residual
  classical_width <- qt(.975, classical$df.residual) *
    sqrt(classical_variance * (1 + leverage(chol2inv(chol(crossprod(x_train))))))
  bayes_width <- function(fit) {
    qt(.975, 2 * fit$a) * sqrt(fit$b / fit$a * (1 + leverage(fit$V)))
  }
  prediction_half_width[test, ] <- 100 * cbind(
    classical_width, bayes_width(bayes_wide), bayes_width(bayes_narrow)
  )
}
errors <- pred - raw$Y
metrics <- data.frame(model = colnames(pred), RMSE = sqrt(colMeans(errors^2)),
                      MAE = colMeans(abs(errors)),
                      coverage_95 = colMeans(abs(errors) <= prediction_half_width),
                      mean_width_95 = 2 * colMeans(prediction_half_width))
stopifnot(all(is.finite(pred)), all(results$lower < results$upper))
dir.create("reports/generated", recursive = TRUE, showWarnings = FALSE)
write.csv(results, "reports/generated/bmi_coefficients.csv", row.names = FALSE)
write.csv(metrics, "reports/generated/cv_metrics.csv", row.names = FALSE)

png("reports/generated/bmi_posterior.png", width = 1260, height = 720, res = 135)
par(mar = c(5, 4.5, 3, 1), las = 1)
grid <- seq(-65, 100, length.out = 800)
density_t <- function(mean, scale, df) dt((grid - mean) / scale, df) / scale
prior <- density_t(0, 100 * sqrt(b0 / a0 * 4), 2 * a0)
post <- density_t(100 * weak$m[2], 100 * sqrt(weak$b / weak$a * weak$V[2, 2]), 2 * weak$a)
post_narrow <- density_t(100 * narrow$m[2], 100 * sqrt(narrow$b / narrow$a * narrow$V[2, 2]), 2 * narrow$a)
matplot(grid, cbind(prior, post, post_narrow), type = "l", lty = c(2, 1, 3),
        lwd = 3, col = c("#687786", "#087C78", "#A94A15"),
        xlab = "Score difference per 5 BMI units", ylab = "Density",
        main = "Prior and posterior for the BMI coefficient")
abline(v = 0, col = "gray55")
legend("topleft", c("Wide prior", "Posterior: wide prior", "Posterior: narrow prior"),
       lty = c(2, 1, 3), lwd = 3, col = c("#687786", "#087C78", "#A94A15"), bty = "n")
invisible(dev.off())

png("reports/generated/ols_diagnostics.png", width = 1260, height = 930, res = 135)
par(mfrow = c(2, 2))
plot(ols, which = 1:4, id.n = 0)
invisible(dev.off())

# Posterior predictive checks for spread, tails, and asymmetry.
set.seed(5124)
replications <- replicate(2000, {
  variance <- 1 / rgamma(1, shape = weak$a, rate = weak$b)
  beta <- weak$m + sqrt(variance) * drop(t(chol(weak$V)) %*% rnorm(ncol(X)))
  rnorm(nrow(X), mean = drop(X %*% beta), sd = sqrt(variance))
})
statistics <- function(z) c(sd = sd(z), q05 = unname(quantile(z, .05)),
                            q95 = unname(quantile(z, .95)),
                            skew = mean((z - mean(z))^3) / sd(z)^3)
observed <- statistics(y)
checks <- t(apply(apply(replications, 2, statistics), 1, quantile, c(.025, .975)))
write.csv(cbind(observed, checks), "reports/generated/predictive_checks.csv")
cat("R2:", summary(ols)$r.squared, "\n")
print(results, digits = 8, row.names = FALSE)
print(metrics, row.names = FALSE)
print(cbind(observed, checks))


