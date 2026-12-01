mrt_decide <- function(times, requests, contrast_upper, gain_lower = NA_real_) {
  m <- length(times)
  if (!all(dim(contrast_upper) == c(m - 1, nrow(requests))) ||
      any(!is.finite(contrast_upper))) stop("Invalid nonterminal contrast matrix.")
  needs_gain <- requests$kind == "relative"
  if (any(needs_gain) && !is.finite(gain_lower)) stop("A relative request needs a gain bound.")
  gain_pass <- rep(NA, nrow(requests))
  gain_pass[needs_gain] <- gain_lower > 0
  stage <- vapply(seq_len(nrow(requests)), function(k) {
    if (needs_gain[k] && !gain_pass[k]) return(m)
    min(c(which(contrast_upper[, k] <= 0), m))
  }, numeric(1))
  status <- rep("certified", nrow(requests))
  status[needs_gain & !gain_pass] <- "gain_unconfirmed"
  cbind(requests, stage = stage, time = times[stage], status = status, gain_pass = gain_pass)
}
