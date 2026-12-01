mrt_gaussian_blocks <- function(geometry) {
  d <- geometry$d
  ranks <- sort(unique(geometry$ranks))
  prefix <- ranks[ranks > 0]
  splits <- ranks[ranks > 0 & ranks < d]
  indices <- c(lapply(prefix, seq_len), lapply(splits, function(k) seq.int(k + 1, d)))
  list(indices = indices, prefix = match(geometry$ranks, prefix),
       suffix = ifelse(geometry$ranks == 0, match(d, prefix),
                       length(prefix) + match(geometry$ranks, splits)),
       full = match(d, prefix))
}
