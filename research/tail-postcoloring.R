# An AR(1) series with unit innovation variance and true long-run variance 16.
set.seed(42)
x <- stats::arima.sim(model = list(ar = 0.75), n = 400)

# Bartlett estimate with bandwidth 8. Lag 8 has zero weight.
bandwidth <- 8L
lags <- seq_len(bandwidth - 1L)
weights <- 1 - lags / bandwidth
covariances <- as.numeric(stats::acf(
  x, lag.max = bandwidth - 1L, type = "covariance", plot = FALSE
)$acf)
bartlett <- covariances[1] + 2 * sum(weights * covariances[-1])

# Fit an AR(1) coloring model using the sample lag-one autocorrelation.
phi_hat <- covariances[2] / covariances[1]
full_sum <- (1 + phi_hat) / (1 - phi_hat)
weighted_sum <- 1 + 2 * sum(weights * phi_hat^lags)
postcolored <- bartlett * full_sum / weighted_sum

print(round(c(Bartlett = bartlett, Postcolored = postcolored, Truth = 16), 2))
