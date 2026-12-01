mrt_duration_limit <- function(taylor, b, delta, link = c("linear", "quadratic"),
                               hermite = NULL, sigma = NULL, tol = 1e-9) {
  geometry <- mrt_taylor_geometry(taylor, b)
  if (is.null(hermite)) {
    link <- match.arg(link)
    hermite <- if (link == "linear") 1 else c(0, 1)
  }
  if (length(delta) != 1 || !is.finite(delta) || delta <= 0 || delta >= 1 ||
      !is.numeric(hermite) || !any(hermite != 0)) {
    stop("Use a tolerance in (0, 1) and a nonzero vector of Hermite coefficients a_1, a_2, ...")
  }
  psi <- function(x) sum(hermite^2 * x^seq_along(hermite))
  target <- (1 - delta) * psi(1)
  x_delta <- uniroot(function(x) psi(x) - target, c(0, 1), tol = 1e-14)$root
  B <- geometry$B
  d <- length(B)
  boundary <- which(abs(B[-d] - x_delta) <= tol)
  if (length(boundary)) {
    r <- boundary[1] - 1
    limit <- mrt_adjacent_root(0, geometry, r)
    return(list(regime = "adjacent", r = r, exponent = 1 / (2 * r + 2),
                limit = limit, x_delta = x_delta, geometry = geometry))
  }
  if (x_delta < B[1]) {
    readings <- NA_real_
    if (!is.null(sigma)) {
      k <- 1
      while (B[1] * k * geometry$d[1]^2 / (sigma^2 + k * geometry$d[1]^2) < x_delta) k <- k + 1
      readings <- k
    }
    return(list(regime = "initial readings", r = 0, exponent = 0, limit = NA_real_,
                readings = readings, x_delta = x_delta, geometry = geometry))
  }
  r <- which(B[-d] < x_delta & x_delta < B[-1])[1]
  limit <- ((x_delta - B[r]) / (geometry$K[r + 1] * (B[r + 1] - x_delta)))^(1 / (2 * r + 1))
  list(regime = "strict", r = r, exponent = 1 / (2 * r + 1), limit = limit,
       x_delta = x_delta, geometry = geometry)
}
