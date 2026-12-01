mrt_constant_rule <- function(y) {
  value <- mean(y)
  list(predict = function(x, z) rep(value, nrow(x)), constant = value)
}
