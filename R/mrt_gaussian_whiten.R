mrt_gaussian_whiten <- function(x, geometry) {
  x <- as.matrix(x)
  if (ncol(x) != length(geometry$grid) || any(!is.finite(x))) {
    stop("Complete readings must match the calibrated grid.")
  }
  t(backsolve(geometry$factor, t(x[, geometry$take, drop = FALSE]), transpose = TRUE))
}
