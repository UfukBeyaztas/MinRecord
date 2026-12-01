mrt_fit_prefixes <- function(data, times, folds = mrt_folds(length(data$y)),
                             learner = "ridge", keep_models = FALSE, ...) {
  n <- length(data$y)
  if (length(folds) != n || anyNA(folds) || length(unique(folds)) < 2 ||
      any(n - as.vector(table(folds)) < 2)) stop("Invalid fold partition.")
  times <- mrt_clock(data$grid, times)$times
  prediction <- matrix(NA_real_, n, length(times) + 1)
  labels <- unique(folds)
  models <- if (keep_models) vector("list", length(labels)) else NULL
  for (f in seq_along(labels)) {
    test <- which(folds == labels[f])
    fit <- mrt_fit_prefix_models(mrt_subset(data, which(folds != labels[f])),
                                 times, learner, ...)
    prediction[test, ] <- mrt_predict_prefixes(fit, data$x[test, , drop = FALSE],
                                               data$z[test, , drop = FALSE])
    if (keep_models) models[[f]] <- fit
  }
  losses <- mrt_losses(data$y, prediction)
  risk <- colMeans(losses)
  list(predictions = prediction, losses = losses, risks = risk, gains = risk[1] - risk,
       stages = 0:length(times), times = times, folds = folds, models = models)
}
