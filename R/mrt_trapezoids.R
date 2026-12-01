mrt_trapezoids <- function(g) {
  if (length(g) == 1) return(1)
  c(diff(g), 0) / 2 + c(0, diff(g)) / 2
}
