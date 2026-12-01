mrt_bounded_mean_interval <- function(observations, variance, log_level, upper) {
  n <- length(observations)
  lambda <- sqrt(2 * log_level / (n * variance))
  score <- function(u) {
    z <- lambda * (observations - u)
    sum(sign(z) * log1p(abs(z) + z^2 / 2))
  }
  left <- score(0)
  right <- score(upper)
  cutoff <- 2 * log_level
  if (left < -cutoff || right > cutoff) return(c(0, upper))
  tol <- upper * 1e-9
  lower <- if (left <= cutoff) 0 else uniroot(function(u) score(u) - cutoff,
                                              c(0, upper), tol = tol)$root
  high <- if (right >= -cutoff) upper else uniroot(function(u) score(u) + cutoff,
                                                   c(0, upper), tol = tol)$root
  c(max(0, lower - tol), min(upper, high + tol))
}
