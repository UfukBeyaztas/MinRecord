mrt_add_squares <- function(x, cutoff) {
  k <- min(ncol(x), cutoff)
  if (!k) return(x)
  first <- x[, seq_len(k), drop = FALSE]
  pair <- which(upper.tri(matrix(FALSE, k, k), diag = TRUE), arr.ind = TRUE)
  cbind(x, first[, pair[, 1], drop = FALSE] * first[, pair[, 2], drop = FALSE])
}
