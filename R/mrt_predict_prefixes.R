mrt_predict_prefixes <- function(models, x, z = NULL, stages = 0:length(models$times)) {
  x <- as.matrix(x)
  if (!length(stages) || any(!stages %in% (0:length(models$times))) ||
      ncol(x) > length(models$grid) || ncol(x) < max(models$count[stages + 1])) {
    stop("x must contain the requested prefix readings.")
  }
  if (is.null(z)) z <- matrix(numeric(), nrow(x), 0)
  z <- as.matrix(z)
  if (nrow(z) != nrow(x) || ncol(z) != models$baseline_columns || any(!is.finite(z)) ||
      any(!is.finite(x[, seq_len(max(models$count[stages + 1])), drop = FALSE]))) {
    stop("The requested readings and baseline must be complete.")
  }
  n <- nrow(x)
  out <- vapply(stages, function(j) {
    take <- seq_len(models$count[j + 1])
    prediction <- models$rules[[j + 1]]$predict(x[, take, drop = FALSE], z)
    if (models$binary) prediction <- mrt_clip(prediction)
    prediction
  }, numeric(n))
  matrix(out, n, length(stages), dimnames = list(NULL, paste0("stage_", stages)))
}
