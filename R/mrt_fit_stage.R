mrt_fit_stage <- function(x, z, y, grid, binary, stage, learner = "ridge",
                          components = 8, quadratic_cutoff = 4,
                          penalties = 10^seq(-6, 2, length.out = 25)) {
  if (is.function(learner)) return(learner(x, z, y, grid, binary, stage))
  if (!learner %in% c("ridge", "ridge_quadratic", "fpcr")) stop("Unknown prefix learner.")
  if ((!ncol(x) && (!ncol(z) || !any(apply(z, 2, function(v) any(v != v[1]))))) ||
      (binary && all(y == y[1]))) return(mrt_constant_rule(y))
  if (learner %in% c("ridge", "ridge_quadratic") || !ncol(x)) {
    map <- if (ncol(x)) mrt_pca_map(x, components, TRUE, TRUE) else identity
    features <- function(newx, newz) {
      u <- cbind(map(newx), newz)
      if (learner == "ridge_quadratic" && ncol(x)) mrt_add_squares(u, quadratic_cutoff) else u
    }
    fit <- mrt_train_ridge(features(x, z), y, penalties)
    return(list(predict = function(newx, newz) fit(features(newx, newz))))
  }
  n <- length(y)
  cap <- min(ncol(x), components, max(1, n - ncol(z) - 3))
  sizes <- unique(pmin(cap, c(1, 2, 3, 5, 8)))
  pca <- mrt_pca_map(x, cap)
  maps <- lapply(sizes, function(k) {
    force(k)
    function(newx, newz) cbind(pca(newx)[, seq_len(k), drop = FALSE], newz)
  })
  estimates <- lapply(maps, function(map) mrt_train_regression(map(x, z), y, binary))
  criterion <- vapply(estimates, function(fit) if (is.null(fit)) Inf else fit$criterion, numeric(1))
  if (all(!is.finite(criterion))) {
    if (!binary) return(mrt_constant_rule(y))
    chosen <- 1
    fit <- mrt_probit_rule(maps[[chosen]](x, z), y)
    if (is.null(fit)) return(mrt_constant_rule(y))
  } else {
    chosen <- which.min(criterion)
    fit <- estimates[[chosen]]
  }
  map <- maps[[chosen]]
  link <- function(newx, newz) fit$link(map(newx, newz))
  list(predict = if (binary) function(newx, newz) pnorm(link(newx, newz)) else link,
       link = if (binary) link else NULL, complexity = sizes[chosen])
}
