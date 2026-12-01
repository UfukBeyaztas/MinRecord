mrt_probit_rule <- function(features, y) {
  fit <- mrt_train_regression(features, y, TRUE)
  if (!is.null(fit)) return(fit)
  X <- cbind(1, features)
  sign_y <- 2 * y - 1
  objective <- function(beta) {
    z <- sign_y * drop(X %*% beta)
    -sum(pnorm(z, log.p = TRUE)) + 0.5e-4 * sum(beta^2)
  }
  gradient <- function(beta) {
    z <- sign_y * drop(X %*% beta)
    mills <- exp(dnorm(z, log = TRUE) - pnorm(z, log.p = TRUE))
    -drop(crossprod(X, sign_y * mills)) + 1e-4 * beta
  }
  fit <- optim(rep(0, ncol(X)), objective, gradient, method = "BFGS",
               control = list(maxit = 200))
  coef <- fit$par
  if (fit$convergence != 0 || any(!is.finite(coef))) return(NULL)
  list(link = function(new) drop(cbind(1, new) %*% coef),
       criterion = 2 * fit$value + ncol(X) * log(length(y)))
}
