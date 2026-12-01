mrt_gaussian_linear_fit <- function(U, y, blocks, alpha) {
  n <- nrow(U)
  X <- cbind(1, U)
  fitted <- lm.fit(X, y)
  df <- n - fitted$rank
  if (fitted$rank != ncol(X) || df < 1) {
    stop("The Gaussian linear certificate requires a full-rank model and residual degrees of freedom.")
  }
  inverse <- chol2inv(chol(crossprod(X)))[-1, -1, drop = FALSE]
  variance <- sum(fitted$residuals^2) / df
  beta <- fitted$coefficients[-1]
  level <- alpha / length(blocks)
  intervals <- vapply(blocks, function(idx) {
    q <- length(idx)
    largest <- eigen(inverse[idx, idx, drop = FALSE], symmetric = TRUE,
                     only.values = TRUE)$values[1]
    radius <- sqrt(q * variance * qf(1 - level, q, df) * largest)
    center <- sqrt(sum(beta[idx]^2))
    c(pmax(0, center - radius)^2, (center + radius)^2)
  }, numeric(2))
  list(intervals = intervals, masses = c(0, cumsum(beta^2)), beta = beta,
       intercept = fitted$coefficients[1])
}
