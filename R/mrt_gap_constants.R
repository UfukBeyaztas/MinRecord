mrt_gap_constants <- function(s, kappa = 0, derivatives = c(1, 0, 0), h = NULL, a = 1) {
  if (length(s) != 1 || !is.finite(s) || s <= 1 / 2) {
    stop("The Matern exponent s = nu + 1/2 must exceed 1/2.")
  }
  c_s <- pi / (2^(4 * s + 1) * gamma(s + 1 / 2) * gamma(s + 3 / 2))
  c_s1 <- c_s / (4 * (2 * s + 1) * (2 * s + 3))
  b0 <- derivatives[1]
  b1 <- derivatives[2]
  b2 <- derivatives[3]
  second <- b1^2 / (4 * (2 * s + 1) * (2 * s + 3)) + b0 * b2 / (4 * (2 * s + 3)) -
    kappa^2 * b0^2 * s / (8 * (s - 1 / 2) * (s + 3 / 2))
  ans <- list(c_s = c_s, c_s1 = c_s1, second_order = second)
  if (!is.null(h)) {
    ans$loss <- a * c_s * h^(2 * s + 1) * (b0^2 + h^2 * second)
  }
  ans
}
