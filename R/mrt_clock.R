mrt_clock <- function(grid, times = grid) {
  slack <- 32 * .Machine$double.eps * max(1, abs(grid))
  if (!is.numeric(times) || !length(times) || any(!is.finite(times)) ||
      any(diff(times) <= 0) || times[1] < grid[1] - slack ||
      abs(tail(times, 1) - tail(grid, 1)) > slack) {
    stop("times must be ordered reporting times ending at the full record.")
  }
  times[length(times)] <- tail(grid, 1)
  if (any(diff(times) <= 0)) stop("Reporting times coincide at the full record.")
  list(times = as.numeric(times), count = c(0, findInterval(times + slack, grid)))
}
