mrt_generate_scores <- function(n, design, calibration) {
  if (is.null(design$F) || design$link == "probit") {
    stop("Calibrated scores are generated for the four polynomial designs.")
  }
  d <- calibration$d
  xi <- matrix(rnorm(n * d), n)
  noise <- matrix(rnorm(n * d), n)
  U <- sweep(xi %*% calibration$rotation, 2,
             calibration$singular_values / calibration$standard_deviation, "*") +
    sweep(noise, 2, design$sigma / calibration$standard_deviation, "*")
  index <- drop(xi %*% design$loading)
  mu <- if (design$link == "linear") index else (index^2 - design$strength) / sqrt(2)
  list(U = U, y = mu + rnorm(n, sd = design$gaussian_sd))
}
