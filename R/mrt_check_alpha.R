mrt_check_alpha <- function(alpha) {
  if (length(alpha) != 1 || !is.finite(alpha) || alpha <= 0 || alpha >= 0.5) {
    stop("alpha must lie in (0, 1/2).")
  }
}
