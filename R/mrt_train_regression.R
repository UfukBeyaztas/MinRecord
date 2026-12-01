mrt_train_regression <- function(features, y, binary) {
  X <- cbind(1, features)
  rank <- qr(X, tol = 1e-9)
  columns <- sort(rank$pivot[seq_len(rank$rank)])
  X <- X[, columns, drop = FALSE]
  n <- length(y)
  if (binary) {
    if (all(y == y[1])) return(NULL)
    fit <- suppressWarnings(glm.fit(X, y, family = binomial(link = "probit"),
                                    control = glm.control(maxit = 50)))
    coefficient <- fit$coefficients
    if (!fit$converged || any(!is.finite(coefficient)) || max(abs(coefficient)) > 1e5) return(NULL)
    criterion <- fit$deviance + rank$rank * log(n)
  } else {
    fit <- lm.fit(X, y)
    coefficient <- fit$coefficients
    if (any(!is.finite(coefficient))) return(NULL)
    criterion <- n * log(max(mean(fit$residuals^2), .Machine$double.eps)) + rank$rank * log(n)
  }
  link <- function(new) drop(cbind(1, new)[, columns, drop = FALSE] %*% coefficient)
  list(link = link, criterion = criterion)
}
