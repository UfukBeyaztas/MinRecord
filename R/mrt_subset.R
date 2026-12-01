mrt_subset <- function(data, rows) {
  data$x <- data$x[rows, , drop = FALSE]
  data$z <- data$z[rows, , drop = FALSE]
  data$y <- data$y[rows]
  data
}
