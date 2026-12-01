mrt_design_limit <- function(design) {
  if (is.null(design$taylor) || design$link == "probit" || design$strength <= 0) {
    return(c(scale = NA_real_, limit = NA_real_))
  }
  b <- design$loading / sqrt(design$strength)
  limit <- mrt_duration_limit(design$taylor, b, design$relative, design$link)
  c(scale = (design$sigma^2 / design$N)^limit$exponent, limit = limit$limit)
}
