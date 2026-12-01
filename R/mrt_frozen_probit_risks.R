mrt_frozen_probit_risks <- function(models, design) {
  if (design$link != "probit" || !models$binary || models$baseline_columns ||
      !identical(models$grid, design$grid)) stop("This evaluator requires the Gaussian probit design.")
  vapply(seq_along(models$rules), function(column) {
    model <- models$rules[[column]]
    if (!is.null(model$constant)) return(0.25 + (model$constant - 0.5)^2)
    if (is.null(model$link)) stop("Exact frozen risks require affine-probit rules.")
    p <- models$count[column]
    z <- matrix(numeric(), p + 1, 0)
    coefficient <- model$link(rbind(rep(0, p), diag(p)), z)
    a <- coefficient[1]
    b <- coefficient[-1] - a
    take <- seq_len(p)
    variance <- sum(b * drop(design$covariance_W[take, take, drop = FALSE] %*% b))
    scale <- sqrt(1 + variance)
    cov_index <- sum(b * design$covariance_with_index[take])
    second_moment <- mrt_bivariate_normal_cdf(a / scale, a / scale, variance / (1 + variance))
    cross_moment <- mrt_bivariate_normal_cdf(a / scale, 0, design$gamma * cov_index /
                                               (scale * sqrt(1 + design$gamma^2 * design$strength)))
    0.5 + second_moment - 2 * cross_moment
  }, numeric(1))
}
