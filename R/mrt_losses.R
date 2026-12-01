mrt_losses <- function(y, predictions) {
  predictions <- as.matrix(predictions)
  if (length(y) != nrow(predictions) || any(!is.finite(predictions)) ||
      any(!is.finite(y))) stop("Invalid outcomes or predictions.")
  (y - predictions)^2
}
