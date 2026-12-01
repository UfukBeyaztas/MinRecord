mrt_hermite_features <- function(U) {
  d <- ncol(U)
  off <- which(upper.tri(matrix(FALSE, d, d)), arr.ind = TRUE)
  cbind(U, (U^2 - 1) / sqrt(2), U[, off[, 1], drop = FALSE] * U[, off[, 2], drop = FALSE])
}
