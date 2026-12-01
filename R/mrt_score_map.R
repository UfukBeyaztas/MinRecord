mrt_score_map <- function(times, requests, gain_stages = numeric()) {
  m <- length(times)
  if (any(!gain_stages %in% seq_len(m)) || anyDuplicated(gain_stages)) {
    stop("gain_stages must contain distinct reporting stages in 1,...,m.")
  }
  M <- (m - 1) * nrow(requests) + any(requests$kind == "relative") + 2 * length(gain_stages)
  weights <- matrix(0, m + 1, M)
  rows <- data.frame(kind = character(M), request = rep(NA_integer_, M),
                     stage = rep(NA_integer_, M), offset = numeric(M))
  col <- 0
  for (k in seq_len(nrow(requests))) {
    relative <- requests$kind[k] == "relative"
    tolerance <- requests$tolerance[k]
    for (j in seq_len(m - 1)) {
      col <- col + 1
      weights[j + 1, col] <- 1
      weights[m + 1, col] <- if (relative) -(1 - tolerance) else -1
      if (relative) weights[1, col] <- -tolerance
      rows[col, ] <- list(requests$kind[k], requests$request[k], j,
                          if (relative) 0 else -tolerance)
    }
  }
  if (any(requests$kind == "relative")) {
    col <- col + 1
    weights[c(1, m + 1), col] <- c(-1, 1)
    rows[col, "kind"] <- "minus_full_gain"
  }
  for (j in gain_stages) {
    indices <- col + 1:2
    weights[c(1, j + 1), indices] <- matrix(c(1, -1, -1, 1), 2)
    rows[indices, "kind"] <- c("gain", "minus_gain")
    rows[indices, "stage"] <- j
    col <- col + 2
  }
  list(weights = weights, rows = rows, times = times, requests = requests,
       gain_stages = gain_stages)
}
