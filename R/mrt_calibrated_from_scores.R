mrt_calibrated_from_scores <- function(U, y, calibration, requests = mrt_requests(0.10),
                                       alpha = 0.05, coefficient_floor = 0.01, basis = NULL) {
  mrt_check_alpha(alpha)
  if (length(coefficient_floor) != 1 || !is.finite(coefficient_floor) || coefficient_floor <= 0) {
    stop("coefficient_floor must be positive.")
  }
  moment <- y * mrt_hermite_features(U)
  w <- colMeans(moment)
  D <- length(w)
  centered <- sweep(moment, 2, w, "-")
  if (!is.null(basis)) {
    basis <- as.matrix(basis)
    if (!all(dim(basis) == c(D, D)) || any(!is.finite(basis)) ||
        max(abs(crossprod(basis) - diag(D))) > 1e-9) stop("basis must be orthonormal.")
    centered <- centered %*% basis
  }
  v <- colMeans(centered^2)
  n <- nrow(moment)
  radius <- qnorm(1 - alpha / (2 * D)) * sqrt(sum(pmax(coefficient_floor^2, v)) / n)
  coef <- mrt_unpack_coefficients(w, calibration$d)
  coef$a <- mean(y)
  ans <- mrt_calibrated_bounds(coef, calibration, requests, radius)
  c(ans, list(coefficients = coef, coordinates = w, radius = radius,
              coordinate_variances = v, calibration = calibration))
}
