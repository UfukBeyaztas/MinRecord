mrt_data <- function(x, y, grid, z = NULL, binary = FALSE) {
  x <- as.matrix(x)
  if (!is.numeric(x) || nrow(x) != length(y) || ncol(x) != length(grid) ||
      !length(y) || !is.numeric(y) || any(!is.finite(x)) || any(!is.finite(y))) {
    stop("x, y, and grid must describe the same complete, finite observations.")
  }
  if (!is.numeric(grid) || !length(grid) || any(!is.finite(grid)) ||
      grid[1] < 0 || tail(grid, 1) <= 0 || any(diff(grid) <= 0)) {
    stop("grid must contain strictly increasing acquisition times ending after zero.")
  }
  if (!is.logical(binary) || length(binary) != 1 || is.na(binary) ||
      (binary && any(!y %in% c(0, 1)))) {
    stop("binary must be TRUE or FALSE and binary outcomes must be zero or one.")
  }
  if (is.null(z)) z <- matrix(numeric(), nrow(x), 0)
  z <- as.matrix(z)
  if (!is.numeric(z) || nrow(z) != nrow(x) || any(!is.finite(z))) {
    stop("z must be a finite numeric baseline matrix with one row per unit.")
  }
  list(x = x, y = as.numeric(y), grid = as.numeric(grid), z = z, binary = binary)
}
