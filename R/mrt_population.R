mrt_population <- function(design, times) {
  clock <- mrt_clock(design$grid, times)
  projection <- lapply(clock$count, function(k) mrt_gaussian_projection(design, k))
  v <- vapply(projection, function(p) p$explained, numeric(1))
  a2 <- design$gamma^2
  gains <- switch(design$link, linear = v, quadratic = v^2,
                  probit = asin(a2 * v / (1 + a2 * design$strength)) / (2 * pi))
  baseline <- switch(design$link, linear = design$strength + design$gaussian_sd^2,
                     quadratic = design$strength^2 + design$gaussian_sd^2, probit = 0.25)
  list(projection = projection, count = clock$count, gains = gains, risks = baseline - gains)
}
