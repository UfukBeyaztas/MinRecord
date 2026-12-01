mrt_gaussian_geometry <- function(covariance, grid, times = grid) {
  clock <- mrt_clock(grid, times)
  p <- length(grid)
  covariance <- as.matrix(covariance)
  if (!all(dim(covariance) == c(p, p)) || any(!is.finite(covariance)) ||
      !isSymmetric(covariance, tol = 1e-12)) {
    stop("Supply the calibrated covariance of the complete Gaussian record.")
  }
  spectrum <- eigen(covariance, symmetric = TRUE)
  tolerance <- p * max(abs(spectrum$values)) * 8 * .Machine$double.eps
  if (any(spectrum$values < -tolerance)) stop("The covariance must be positive semidefinite.")
  active <- which(spectrum$values > tolerance)
  d <- length(active)
  if (!d) stop("The Gaussian record has no nonconstant readings.")
  take <- seq_len(p)
  if (d < p) {
    root <- sweep(spectrum$vectors[, active, drop = FALSE], 2,
                  sqrt(spectrum$values[active]), "*")
    residual <- root
    basis <- matrix(0, d, d)
    take <- numeric(d)
    used <- 0
    for (j in seq_len(p)) {
      length2 <- sum(residual[j, ]^2)
      if (length2 <= tolerance) next
      used <- used + 1
      basis[, used] <- residual[j, ] / sqrt(length2)
      take[used] <- j
      if (used == d) break
      residual <- root - (root %*% basis[, seq_len(used), drop = FALSE]) %*%
        t(basis[, seq_len(used), drop = FALSE])
    }
    if (used != d) stop("Could not resolve the ranks of the calibrated prefixes.")
  }
  list(grid = grid, times = clock$times, d = d, take = take,
       factor = chol(covariance[take, take, drop = FALSE]),
       ranks = findInterval(clock$count, take))
}
