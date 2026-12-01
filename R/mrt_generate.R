mrt_generate <- function(n, design) {
  if (length(n) != 1 || !is.finite(n) || n < 1 || n != floor(n)) stop("Invalid sample size.")
  factor <- matrix(rnorm(n * ncol(design$root)), n)
  x <- factor %*% t(design$root)
  if (design$sigma > 0) x <- x + matrix(rnorm(length(x), sd = design$sigma), n, ncol(x))
  index <- drop(factor %*% design$loading)
  y <- switch(design$link,
              linear = index + rnorm(n, sd = design$gaussian_sd),
              quadratic = (index^2 - design$strength) / sqrt(2) + rnorm(n, sd = design$gaussian_sd),
              probit = rbinom(n, 1, pnorm(design$gamma * index)))
  mrt_data(x, y, design$grid, binary = design$link == "probit")
}
