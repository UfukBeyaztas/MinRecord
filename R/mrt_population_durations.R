mrt_population_durations <- function(risks, times, requests, equality_tolerance = 1e-12) {
  gain <- risks[1] - tail(risks, 1)
  contrasts <- vapply(seq_len(nrow(requests)), function(k) {
    allowance <- if (requests$kind[k] == "relative") requests$tolerance[k] * gain else requests$tolerance[k]
    risks[-1] - tail(risks, 1) - allowance
  }, numeric(length(times)))
  contrasts <- matrix(contrasts, length(times), nrow(requests))
  numerical_zero <- equality_tolerance * max(1, abs(risks))
  stages <- vapply(seq_len(nrow(requests)), function(k) {
    if (requests$kind[k] == "relative" && gain <= numerical_zero) return(NA_real_)
    min(c(which(contrasts[, k] <= numerical_zero), length(times)))
  }, numeric(1))
  list(risks = risks, gain = gain, contrasts = contrasts, stages = stages,
       times = times[stages], numerical_zero = numerical_zero)
}
