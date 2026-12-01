mrt_folds <- function(n, k = 5) {
  if (length(k) != 1 || !is.finite(k) || k != floor(k) || k < 2 || k > n) {
    stop("There must be between two and n nonempty folds.")
  }
  sample(rep(seq_len(k), length.out = n))
}
