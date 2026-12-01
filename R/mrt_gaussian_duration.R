mrt_gaussian_duration <- function(data, geometry, requests = mrt_requests(0.10),
                                  link = c("linear", "quadratic", "probit"),
                                  alpha = 0.05, quadratic_envelope = NULL) {
  link <- match.arg(link)
  mrt_check_alpha(alpha)
  if (!identical(data$grid, geometry$grid) || ncol(data$z) != 0 ||
      data$binary != (link == "probit") || length(data$y) < 2) {
    stop("The Gaussian certificate uses a matching grid and a constant baseline.")
  }
  U <- mrt_gaussian_whiten(data$x, geometry)
  blocks <- mrt_gaussian_blocks(geometry)
  fit <- switch(link,
                linear = mrt_gaussian_linear_fit(U, data$y, blocks$indices, alpha),
                quadratic = mrt_gaussian_quadratic_fit(U, data$y, blocks$indices, alpha, quadratic_envelope),
                probit = mrt_gaussian_probit_fit(U, data$y, blocks$indices, alpha))
  gains <- mrt_gaussian_gain(fit$masses[geometry$ranks + 1], link)
  baseline <- if (link == "probit") 0.25 else max(var(data$y), tail(gains, 1))
  risks <- baseline - gains
  map <- mrt_score_map(geometry$times, requests)
  means <- drop(mrt_scores(risks, map))
  upper <- mrt_gaussian_score_bounds(map, blocks, fit$intervals, link)
  c(mrt_summarize_bounds(map, means, upper, risks),
    list(fit = fit, geometry = geometry, link = link))
}
