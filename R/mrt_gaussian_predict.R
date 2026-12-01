mrt_gaussian_predict <- function(object, x) {
  U <- mrt_gaussian_whiten(x, object$geometry)
  fit <- object$fit
  prediction <- vapply(object$geometry$ranks, function(k) {
    idx <- seq_len(k)
    score <- if (k) drop(U[, idx, drop = FALSE] %*% fit$beta[idx]) else numeric(nrow(U))
    switch(object$link,
           linear = fit$intercept + score,
           quadratic = fit$intercept + fit$strength * (score^2 - sum(fit$beta[idx]^2)),
           probit = pnorm(score / sqrt(1 - fit$masses[k + 1])))
  }, numeric(nrow(U)))
  matrix(prediction, nrow(U), length(object$geometry$ranks))
}
