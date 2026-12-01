mrt_requests <- function(relative = numeric(), absolute = numeric()) {
  if (!is.numeric(relative) || !is.numeric(absolute) ||
      any(!is.finite(c(relative, absolute))) ||
      any(relative <= 0 | relative >= 1) || any(absolute < 0) ||
      anyDuplicated(relative) || anyDuplicated(absolute) ||
      !length(c(relative, absolute))) {
    stop("Use distinct relative tolerances in (0, 1) and absolute tolerances at least zero.")
  }
  kind <- rep(c("relative", "absolute"), c(length(relative), length(absolute)))
  data.frame(request = seq_along(kind), kind = kind,
             tolerance = c(relative, absolute), stringsAsFactors = FALSE)
}
