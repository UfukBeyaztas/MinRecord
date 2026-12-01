mrt_bound_risks <- function(losses, times, requests = mrt_requests(0.10), alpha = 0.05,
                            scale_floor = 0.01, gain_stages = numeric(), draws = 4999) {
  mrt_check_alpha(alpha)
  losses <- as.matrix(losses)
  n <- nrow(losses)
  if (n < 2 || any(!is.finite(losses)) || any(losses < 0)) stop("Invalid squared losses.")
  if (length(scale_floor) != 1 || !is.finite(scale_floor) || scale_floor <= 0) {
    stop("scale_floor must be positive and fixed in squared-loss units.")
  }
  map <- mrt_score_map(times, requests, gain_stages)
  score <- mrt_scores(losses, map)
  means <- colMeans(score)
  centered <- sweep(score, 2, means, "-")
  covariance <- crossprod(centered) / n
  scales <- pmax(scale_floor, sqrt(diag(covariance)))
  q_hat <- if (length(means)) mrt_guard_quantile(covariance, scales, alpha, draws) else 0
  upper <- means + q_hat * scales / sqrt(n)
  mrt_summarize_bounds(map, means, upper, colMeans(losses), q_hat, scales)
}
