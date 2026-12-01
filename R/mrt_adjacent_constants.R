mrt_adjacent_constants <- function(geometry, r) {
  i <- r + 1
  if (r < 0 || i + 1 > length(geometry$order)) stop("r must satisfy 0 <= r <= d - 2.")
  A <- geometry$gamma[i]^2 / geometry$K[i]
  C <- geometry$K[i + 1] * geometry$gamma[i + 1]^2
  D <- (r + 1) * geometry$d[i + 1] / (2 * geometry$d[i]) * geometry$gamma[i] * geometry$gamma[i + 1]
  c(A = A, C = C, D = D)
}
