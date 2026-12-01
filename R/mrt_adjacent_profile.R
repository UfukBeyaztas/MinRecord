mrt_adjacent_profile <- function(z, geometry, r) {
  k <- mrt_adjacent_constants(geometry, r)
  k[["C"]] * z^(2 * r + 3) + 2 * k[["D"]] * z - k[["A"]] * z^(-(2 * r + 1))
}
