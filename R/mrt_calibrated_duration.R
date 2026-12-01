mrt_calibrated_duration <- function(data, calibration, requests = mrt_requests(0.10),
                                    alpha = 0.05, coefficient_floor = 0.01, basis = NULL) {
  if (!identical(data$grid, calibration$grid) || data$binary || length(data$y) < 2 ||
      (ncol(data$z) && any(apply(data$z, 2, function(z) any(z != z[1]))))) {
    stop("Calibration requires matching complete records, a constant baseline, and a continuous response.")
  }
  U <- mrt_full_scores(data$x, calibration)
  mrt_calibrated_from_scores(U, data$y, calibration, requests, alpha, coefficient_floor, basis)
}
