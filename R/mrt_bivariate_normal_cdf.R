mrt_bivariate_normal_cdf <- function(a, b, correlation) {
  if (abs(correlation) < 1e-14) return(pnorm(a) * pnorm(b))
  if (correlation >= 1 - 1e-12) return(pnorm(min(a, b)))
  if (correlation <= -1 + 1e-12) return(max(0, pnorm(a) - pnorm(-b)))
  integrate(function(u) pnorm((b - correlation * u) / sqrt(1 - correlation^2)) * dnorm(u),
            lower = -Inf, upper = a, abs.tol = 1e-10, rel.tol = 1e-9)$value
}
