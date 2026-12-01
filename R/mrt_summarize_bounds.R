mrt_summarize_bounds <- function(map, means, upper, risks, quantile = NA_real_,
                                 scales = rep(NA_real_, length(means))) {
  rows <- map$rows
  m <- length(map$times)
  k <- nrow(map$requests)
  contrast_upper <- matrix(upper[seq_len((m - 1) * k)], m - 1, k)
  negative <- which(rows$kind == "minus_full_gain")
  gain_lower <- if (length(negative)) -upper[negative] else NA_real_
  decisions <- mrt_decide(map$times, map$requests, contrast_upper, gain_lower)
  gain_band <- data.frame(stage = map$gain_stages, lower = -upper[rows$kind == "minus_gain"],
                          upper = upper[rows$kind == "gain"])
  list(risks = risks, gains = risks[1] - risks, gain = risks[1] - tail(risks, 1),
       gain_lower = gain_lower,
       scores = cbind(rows, estimate = means, upper = upper, scale = scales),
       gain_band = gain_band, decisions = decisions, quantile = quantile)
}
