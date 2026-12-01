mrt_pca_map <- function(x, components, include_latest = FALSE, identity_for_small = FALSE) {
  p <- ncol(x)
  take <- min(components, nrow(x), p)
  center <- colMeans(x)
  rotation <- if (identity_for_small && p <= components) {
    diag(p)
  } else {
    svd(sweep(x, 2, center, "-"), nu = 0, nv = take)$v
  }
  include_latest <- include_latest && ncol(rotation) < p
  function(new) {
    X <- sweep(new, 2, center, "-")
    scores <- X %*% rotation
    if (include_latest) scores <- cbind(scores, X[, p])
    scores
  }
}
