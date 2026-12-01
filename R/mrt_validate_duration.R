mrt_validate_duration <- function(validation, models, requests = mrt_requests(0.10),
                                  alpha = 0.05, bound = c("empirical_bernstein", "hoeffding"),
                                  predictions = NULL) {
  bound <- match.arg(bound)
  mrt_check_alpha(alpha)
  if (!validation$binary) stop("Independent bounded-loss validation requires binary outcomes.")
  if (!identical(validation$grid, models$grid)) stop("Validation must use the fitted acquisition grid.")
  if (is.null(predictions)) predictions <- mrt_predict_prefixes(models, validation$x, validation$z)
  predictions <- mrt_clip(as.matrix(predictions))
  losses <- mrt_losses(validation$y, predictions)
  map <- mrt_score_map(models$times, requests)
  score <- mrt_scores(losses, map)
  n <- nrow(score)
  M <- ncol(score)
  if (n < 2) stop("Use at least two independent validation units.")
  means <- colMeans(score)
  if (bound == "hoeffding") {
    radius <- rep(sqrt(2 * log(max(M, 1) / alpha) / n), M)
  } else {
    variance <- colSums(sweep(score, 2, means, "-")^2) / (n - 1)
    log_factor <- log(2 * M / alpha)
    radius <- sqrt(2 * variance * log_factor / n) + 14 * log_factor / (3 * (n - 1))
  }
  mrt_summarize_bounds(map, means, means + radius, colMeans(losses))
}
