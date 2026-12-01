mrt_gaussian_score_bounds <- function(map, blocks, intervals, link) {
  read <- function(k, row) {
    ans <- numeric(length(k))
    ans[!is.na(k)] <- intervals[row, k[!is.na(k)]]
    ans
  }
  low_prefix <- read(blocks$prefix, 1)
  high_prefix <- read(blocks$prefix, 2)
  low_suffix <- read(blocks$suffix, 1)
  high_suffix <- read(blocks$suffix, 2)
  low_full <- max(low_prefix + low_suffix)
  high_full <- min(high_prefix + high_suffix)
  if (low_full > high_full) {
    low_full <- 0
    high_full <- intervals[2, blocks$full]
    low_prefix[] <- 0
    high_suffix[] <- high_full
  }
  gain <- function(x) mrt_gaussian_gain(x, link)
  rows <- map$rows
  vapply(seq_len(nrow(rows)), function(k) {
    if (rows$kind[k] == "minus_full_gain") return(-gain(low_full))
    j <- rows$stage[k] + 1
    prefix_min <- function(x) pmax(low_prefix[j], x - high_suffix[j])
    if (rows$kind[k] == "absolute") {
      return(gain(high_full) - gain(prefix_min(high_full)) + rows$offset[k])
    }
    delta <- map$requests$tolerance[match(rows$request[k], map$requests$request)]
    candidates <- c(low_full, high_full, low_prefix[j] + high_suffix[j])
    if (link == "quadratic") candidates <- c(candidates, high_suffix[j] / delta)
    x <- pmax(low_full, pmin(high_full, candidates))
    max((1 - delta) * gain(x) - gain(prefix_min(x)))
  }, numeric(1))
}
