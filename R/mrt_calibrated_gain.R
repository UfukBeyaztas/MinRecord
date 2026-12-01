mrt_calibrated_gain <- function(c, B, Q) {
  Qc <- drop(Q %*% c)
  QBQ <- Q %*% B %*% Q
  sum(c * Qc) + 2 * sum(B * QBQ)
}
