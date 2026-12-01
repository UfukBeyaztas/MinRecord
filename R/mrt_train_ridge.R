mrt_train_ridge <- function(features, y, penalties) {
  if (any(!is.finite(penalties)) || !length(penalties) || any(penalties <= 0)) {
    stop("Ridge penalties must be positive.")
  }
  if (!ncol(features)) {
    intercept <- mean(y)
    return(function(new) rep(intercept, nrow(new)))
  }
  n <- length(y)
  if (n < 2) stop("Ridge fitting requires two training units.")
  center <- colMeans(features)
  scale <- apply(features, 2, sd)
  scale[scale <= sqrt(.Machine$double.eps)] <- 1
  X <- sweep(sweep(features, 2, center, "-"), 2, scale, "/")
  intercept <- mean(y)
  sv <- svd(X)
  uy <- drop(crossprod(sv$u, y - intercept))
  penalties <- sort(unique(penalties))
  cv <- vapply(penalties, function(lambda) {
    shrink <- sv$d^2 / (sv$d^2 + n * lambda)
    residual <- y - intercept - drop(sv$u %*% (shrink * uy))
    diagonal <- 1 / n + drop(sv$u^2 %*% shrink)
    mean((residual / (1 - diagonal))^2)
  }, numeric(1))
  lambda <- penalties[which.min(cv)]
  coefficient <- drop(sv$v %*% (sv$d * uy / (sv$d^2 + n * lambda)))
  function(new) {
    Xnew <- sweep(sweep(new, 2, center, "-"), 2, scale, "/")
    intercept + drop(Xnew %*% coefficient)
  }
}
