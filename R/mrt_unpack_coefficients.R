mrt_unpack_coefficients <- function(coordinates, d) {
  c <- coordinates[seq_len(d)]
  B <- diag(coordinates[d + seq_len(d)] / sqrt(2), nrow = d)
  B[upper.tri(B)] <- coordinates[-seq_len(2 * d)] / 2
  B <- B + t(B) - diag(diag(B), nrow = d)
  list(c = c, B = B)
}
