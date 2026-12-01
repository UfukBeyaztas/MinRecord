mrt_scores <- function(loss_or_risk, map) {
  as_matrix <- if (is.null(dim(loss_or_risk))) matrix(loss_or_risk, nrow = 1) else loss_or_risk
  if (ncol(as_matrix) != nrow(map$weights)) stop("Scores need one column per stage including zero.")
  if (!ncol(map$weights)) return(matrix(numeric(), nrow(as_matrix), 0))
  sweep(as_matrix %*% map$weights, 2, map$rows$offset, "+")
}
