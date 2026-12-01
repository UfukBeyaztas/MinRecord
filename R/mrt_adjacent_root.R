mrt_adjacent_root <- function(lambda, geometry, r) {
  k <- mrt_adjacent_constants(geometry, r)
  if (k[["A"]] <= 0 || k[["C"]] <= 0) stop("Theorem 2 requires nonzero coefficients in both directions.")
  G <- function(z) mrt_adjacent_profile(z, geometry, r) - lambda
  lower <- 1
  while (G(lower) > 0) lower <- lower / 2
  upper <- 1
  while (G(upper) < 0) upper <- upper * 2
  uniroot(G, c(lower, upper), tol = 1e-12)$root
}
