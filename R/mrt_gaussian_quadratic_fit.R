mrt_gaussian_quadratic_fit <- function(U, y, blocks, alpha, envelope) {
  amplitude <- envelope$amplitude
  noise_sd <- envelope$noise_sd
  if (!is.numeric(amplitude) || length(amplitude) != 1 || !is.finite(amplitude) ||
      amplitude <= 0 || !is.numeric(noise_sd) || length(noise_sd) != 1 ||
      !is.finite(noise_sd) || noise_sd < 0) {
    stop("Supply positive quadratic amplitude and nonnegative noise standard-deviation bounds.")
  }
  x <- log(2 * length(blocks) / alpha)
  intervals <- vapply(blocks, function(idx) {
    q <- length(idx)
    observations <- y * (rowSums(U[, idx, drop = FALSE]^2) - q) / 2
    variance <- amplitude^2 * (q + 13) + noise_sd^2 * q / 2
    mrt_bounded_mean_interval(observations, variance, x, amplitude)
  }, numeric(2))
  moment <- crossprod(U, U * (y - mean(y))) / (2 * nrow(U))
  direction <- eigen((moment + t(moment)) / 2, symmetric = TRUE)$vectors[, 1]
  score <- drop(U %*% direction)
  coefficient <- lm.fit(cbind(1, score^2 - 1), y)$coefficients
  strength <- pmax(0, pmin(amplitude, coefficient[2]))
  list(intervals = intervals, masses = c(0, cumsum(strength * direction^2)),
       beta = direction, strength = strength, intercept = coefficient[1])
}
