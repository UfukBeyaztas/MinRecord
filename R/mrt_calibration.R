mrt_calibration <- function(f, grid, sigma, times = grid) {
  clock <- mrt_clock(grid, times)
  F <- if (is.function(f)) as.matrix(f(grid)) else as.matrix(f)
  d <- ncol(F)
  if (!is.numeric(F) || nrow(F) != length(grid) || nrow(F) < d || d < 2 ||
      any(!is.finite(F)) || length(sigma) != 1 || !is.finite(sigma) || sigma <= 0) {
    stop("Use a full-rank acquisition matrix and a positive known measurement standard deviation.")
  }
  s <- svd(F, nu = d, nv = d)
  if (min(s$d) <= max(dim(F)) * .Machine$double.eps * max(s$d)) {
    stop("The full acquisition matrix does not have numerical column rank d.")
  }
  signs <- sign(s$v[cbind(max.col(t(abs(s$v)), ties.method = "first"), seq_len(d))])
  L <- sweep(s$u, 2, signs, "*")
  rotation <- sweep(s$v, 2, signs, "*")
  standard_deviation <- sqrt(s$d^2 + sigma^2)
  E <- standard_deviation / s$d
  loading <- sweep(L, 2, s$d / sigma, "*")
  I <- diag(d)
  Q <- inverse <- vector("list", length(clock$count))
  Q[[1]] <- matrix(0, d, d)
  inverse[[1]] <- I
  G <- matrix(0, d, d)
  for (j in seq_along(clock$times)) {
    before <- clock$count[j]
    after <- clock$count[j + 1]
    if (after > before) G <- G + crossprod(loading[seq.int(before + 1, after), , drop = FALSE])
    P <- chol2inv(chol(I + G))
    q <- outer(E, E) * (G %*% P)
    inverse[[j + 1]] <- P
    Q[[j + 1]] <- if (after == nrow(F)) I else (q + t(q)) / 2
  }
  list(F = F, grid = as.numeric(grid), times = clock$times, count = clock$count,
       sigma = sigma, d = d, L = L, rotation = rotation, singular_values = s$d,
       standard_deviation = standard_deviation, E = E,
       loading = loading, inverse = inverse, Q = Q)
}
