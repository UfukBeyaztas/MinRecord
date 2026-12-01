mrt_guard_quantile <- function(covariance, scales, alpha, draws = 4999) {
  M <- length(scales)
  if (!M) return(NA_real_)
  if (length(draws) != 1 || !is.finite(draws) || draws < 99 || draws != floor(draws)) {
    stop("Use at least 99 Gaussian draws.")
  }
  if (all(covariance == 0)) return(qnorm(1 - alpha))
  corr <- covariance / outer(scales, scales)
  eig <- eigen((corr + t(corr)) / 2, symmetric = TRUE)
  factor <- sweep(eig$vectors, 2, sqrt(pmax(0, eig$values)), "*")
  standardized <- matrix(rnorm(draws * M), draws, M) %*% t(factor)
  maximum <- rnorm(draws)
  for (j in seq_len(M)) maximum <- pmax(maximum, -standardized[, j])
  unname(quantile(maximum, 1 - alpha, type = 1))
}
