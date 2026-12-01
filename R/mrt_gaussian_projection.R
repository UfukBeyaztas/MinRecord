mrt_gaussian_projection <- function(design, count) {
  if (!count) return(list(weights = numeric(), explained = 0))
  k <- seq_len(count)
  if (design$sigma == 0) {
    root <- design$root[k, , drop = FALSE]
    sv <- svd(root)
    keep <- sv$d > max(sv$d) * max(dim(root)) * 8 * .Machine$double.eps
    loading <- drop(crossprod(sv$v[, keep, drop = FALSE], design$loading))
    weights <- drop(sv$u[, keep, drop = FALSE] %*% (loading / sv$d[keep]))
    explained <- if (sum(keep) == ncol(root)) design$strength else {
      min(design$strength, sum(loading^2))
    }
    return(list(weights = weights, explained = explained))
  }
  covariance <- design$covariance_W[k, k, drop = FALSE]
  rhs <- design$covariance_with_index[k]
  spectrum <- eigen(covariance, symmetric = TRUE)
  keep <- spectrum$values > max(spectrum$values) * count * 8 * .Machine$double.eps
  vectors <- spectrum$vectors[, keep, drop = FALSE]
  weights <- drop(vectors %*% (drop(crossprod(vectors, rhs)) / spectrum$values[keep]))
  explained <- min(design$strength, max(0, sum(weights * rhs)))
  list(weights = weights, explained = explained)
}
