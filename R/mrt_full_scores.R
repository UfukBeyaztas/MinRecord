mrt_full_scores <- function(x, calibration) {
  sweep(as.matrix(x) %*% calibration$L, 2, calibration$standard_deviation, "/")
}
