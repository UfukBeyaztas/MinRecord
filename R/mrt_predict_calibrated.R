mrt_predict_calibrated <- function(fit, x, stages = 0:length(fit$calibration$times)) {
  calibration <- fit$calibration
  x <- as.matrix(x)
  if (!length(stages) || any(!stages %in% (0:length(calibration$times))) ||
      ncol(x) < max(calibration$count[stages + 1]) ||
      ncol(x) > length(calibration$grid)) stop("x must contain the requested prefix readings.")
  if (any(!is.finite(x[, seq_len(max(calibration$count[stages + 1])), drop = FALSE]))) {
    stop("The requested prefix readings must be finite.")
  }
  coef <- fit$coefficients
  ans <- vapply(stages, function(j) {
    M <- mrt_prefix_scores(x, calibration, j)
    Q <- calibration$Q[[j + 1]]
    coef$a + drop(M %*% coef$c) + rowSums((M %*% coef$B) * M) - sum(coef$B * Q)
  }, numeric(nrow(x)))
  matrix(ans, nrow(x), length(stages), dimnames = list(NULL, paste0("stage_", stages)))
}
