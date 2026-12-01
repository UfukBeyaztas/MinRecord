mrt_gaussian_probit_fit <- function(U, y, blocks, alpha) {
  n <- nrow(U)
  mean_score <- colMeans(U * (2 * y - 1))
  x <- log(3 * length(blocks) / alpha)
  a <- sqrt(2 * x / n)
  intervals <- vapply(blocks, function(idx) {
    q <- length(idx)
    observed <- sum(mean_score[idx]^2)
    norm_bound <- (q + 2 * sqrt(q * x) + 2 * x) / n
    lo <- max(0, sqrt(max(0, observed + a^2 - norm_bound)) - a)
    hi <- sqrt(observed) + a
    pmin(1, pi / 2 * c(lo, hi)^2)
  }, numeric(2))
  beta <- sqrt(pi / 2) * mean_score
  length2 <- sum(beta^2)
  if (length2 >= 1 - 1e-8) beta <- beta * sqrt((1 - 1e-8) / length2)
  list(intervals = intervals, masses = c(0, cumsum(beta^2)), beta = beta, intercept = 0)
}
