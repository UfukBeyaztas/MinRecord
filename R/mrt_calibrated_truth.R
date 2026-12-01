mrt_calibrated_truth <- function(design, calibration) {
  u <- drop(crossprod(calibration$rotation, design$loading)) *
    calibration$singular_values / calibration$standard_deviation
  coefficient <- if (design$link == "linear") {
    list(a = 0, c = u, B = matrix(0, length(u), length(u)))
  } else {
    list(a = 0, c = numeric(length(u)), B = tcrossprod(u) / sqrt(2))
  }
  gains <- vapply(calibration$Q, function(Q) {
    mrt_calibrated_gain(coefficient$c, coefficient$B, Q)
  }, numeric(1))
  variance <- if (design$link == "linear") design$strength else design$strength^2
  list(coefficient = coefficient, risks = variance + design$gaussian_sd^2 - gains, gains = gains)
}
