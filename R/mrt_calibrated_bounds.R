mrt_calibrated_bounds <- function(coefficients, calibration, requests, radius) {
  c <- coefficients$c
  B <- coefficients$B
  G <- sum(c^2) + 2 * sum(B^2)
  m <- length(calibration$times)
  gains <- vapply(calibration$Q, function(Q) mrt_calibrated_gain(c, B, Q), numeric(1))
  upper <- point <- matrix(NA_real_, m - 1, nrow(requests))
  for (j in seq_len(m - 1)) {
    Q <- calibration$Q[[j + 1]]
    Qc <- drop(Q %*% c)
    QBQ <- Q %*% B %*% Q
    for (k in seq_len(nrow(requests))) {
      relative <- requests$kind[k] == "relative"
      factor <- if (relative) 1 - requests$tolerance[k] else 1
      point[j, k] <- factor * G - gains[j + 1] - if (relative) 0 else requests$tolerance[k]
      Lw <- mrt_hilbert_norm(factor * c - Qc, factor * B - QBQ)
      upper[j, k] <- point[j, k] + 2 * radius * Lw + radius^2
    }
  }
  gain_lower <- max(0, sqrt(G) - radius)^2
  list(gains = gains, gain = G, gain_lower = gain_lower, upper = upper, estimate = point,
       decisions = mrt_decide(calibration$times, requests, upper, gain_lower))
}
