mrt_design <- function(scenario = "finite_slope", N = NULL, sigma = NULL, strength = NULL,
                       keep_covariance = TRUE) {
  settings <- data.frame(
    scenario = c("finite_slope", "finite_curvature", "adjacent_plus", "adjacent_minus",
                 "fourier_linear", "ou_quadratic", "matern_binary_early", "matern_binary_late",
                 "matern_binary_null", "matern_weak", "flat_boundary"),
    intervals = c(60, 60, 60, 60, 40, 40, 60, 60, 60, 40, 40),
    sigma = c(0.35, 0.35, 1, 1, 0, 0.15, 0.12, 0.12, 0.12, 0.15, 0.15),
    strength = c(rep(1, 8), 0, 0.045, 1),
    link = c("linear", "quadratic", "linear", "linear", "linear", "quadratic",
             "probit", "probit", "probit", "linear", "linear"),
    relative = c(0.25, 0.25, 0.5, 0.5, 0.20, 0.25, 0.25, 0.25, 0.25, 0.25, 0.5),
    stringsAsFactors = FALSE
  )
  index <- match(scenario, settings$scenario)
  if (length(index) != 1 || is.na(index)) stop("Unknown simulation scenario.")
  row <- settings[index, ]
  if (is.null(N)) N <- row$intervals
  if (is.null(sigma)) sigma <- row$sigma
  if (is.null(strength)) strength <- row$strength
  if (length(N) != 1 || !is.finite(N) || N < 10 || N != floor(N) ||
      length(sigma) != 1 || !is.finite(sigma) || sigma < 0 ||
      length(strength) != 1 || !is.finite(strength) || strength < 0) {
    stop("Invalid grid size, noise, or index variance.")
  }
  grid <- seq(0, 1, length.out = N + 1)
  F <- NULL
  taylor <- NULL
  if (scenario %in% settings$scenario[1:4]) {
    F <- cbind(1, grid)
    taylor <- diag(2)
    loading <- switch(scenario, finite_slope = c(0, 1),
                      adjacent_plus = c(1, 1) / sqrt(2),
                      adjacent_minus = c(1, -1) / sqrt(2),
                      finite_curvature = c(0.2, 0.3, sqrt(0.87)))
    if (scenario == "finite_curvature") {
      F <- cbind(F, 1.25 * grid^2)
      taylor <- diag(c(1, 1, 1.25))
    }
    covariance <- if (keep_covariance) tcrossprod(F) else NULL
    loading <- sqrt(strength) * loading
    covariance_with_index <- drop(F %*% loading)
    root <- F
  } else {
    distance <- abs(outer(grid, grid, "-")) / 0.20
    if (scenario == "fourier_linear") {
      root <- cbind(1, sin(2 * pi * grid), cos(2 * pi * grid),
                    sin(4 * pi * grid), cos(4 * pi * grid),
                    sin(6 * pi * grid), cos(6 * pi * grid))
      root <- sweep(root, 2, sqrt(c(1, 1, 1, 0.8, 0.8, 0.5, 0.5) / 3.3), "*")
      covariance <- tcrossprod(root)
    } else if (scenario == "flat_boundary") {
      covariance <- root <- diag(length(grid))
    } else {
      covariance <- if (scenario == "ou_quadratic") exp(-distance) else {
        (1 + sqrt(3) * distance) * exp(-sqrt(3) * distance)
      }
      root <- t(chol(covariance))
    }
    if (scenario == "flat_boundary") {
      weight <- numeric(length(grid))
      weight[1 + round(N * c(0.2, 0.8))] <- 1
    } else {
      support <- if (scenario == "matern_binary_early") c(0.10, 0.45) else c(0.60, 0.90)
      position <- (grid - support[1]) / diff(support)
      weight <- ifelse(position > 0 & position < 1, sin(pi * position)^2, 0) * mrt_trapezoids(grid)
    }
    weight <- weight * sqrt(strength / sum(weight * drop(covariance %*% weight)))
    covariance_with_index <- drop(covariance %*% weight)
    loading <- drop(crossprod(root, weight))
  }
  list(scenario = scenario, N = N, grid = grid, sigma = sigma, root = root, F = F,
       taylor = taylor, loading = loading, strength = strength, link = row$link,
       gamma = 1.5, gaussian_sd = 0.55, relative = row$relative,
       covariance_W = if (is.null(covariance)) NULL else covariance + diag(sigma^2, nrow(covariance)),
       covariance_with_index = covariance_with_index)
}
