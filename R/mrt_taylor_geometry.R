mrt_taylor_geometry <- function(taylor, b, tol = 1e-10) {
  taylor <- as.matrix(taylor)
  d <- ncol(taylor)
  if (nrow(taylor) != d || length(b) != d || d < 2 || abs(sum(b^2) - 1) > 1e-8) {
    stop("taylor must be a square matrix of Taylor vectors and b a unit vector of the same length.")
  }
  u <- matrix(0, d, d)
  norms <- numeric(d)
  for (j in seq_len(d)) {
    w <- taylor[, j]
    if (j > 1) {
      previous <- u[, seq_len(j - 1), drop = FALSE]
      w <- w - drop(previous %*% crossprod(previous, taylor[, j]))
    }
    norms[j] <- sqrt(sum(w^2))
    if (norms[j] <= tol * max(1, sqrt(sum(taylor[, j]^2)))) {
      stop("The Taylor vectors f^(j)(0)/j! must be linearly independent.")
    }
    u[, j] <- w / norms[j]
  }
  order <- seq_len(d) - 1
  gamma <- drop(crossprod(u, b))
  list(order = order, u = u, d = norms, gamma = gamma, B = cumsum(gamma^2),
       K = norms^2 / ((2 * order + 1) * choose(2 * order, order)^2))
}
