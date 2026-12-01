mrt_prefix_scores <- function(x, calibration, stage) {
  take <- seq_len(calibration$count[stage + 1])
  if (!length(take)) return(matrix(0, nrow(x), calibration$d))
  if (length(take) == length(calibration$grid) && ncol(x) == length(take)) {
    return(mrt_full_scores(x, calibration))
  }
  cumulative <- x[, take, drop = FALSE] %*% calibration$loading[take, , drop = FALSE]
  reduced <- (cumulative / calibration$sigma) %*% calibration$inverse[[stage + 1]]
  sweep(reduced, 2, calibration$E, "*")
}
