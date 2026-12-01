mrt_clip <- function(prediction) pmin(pmax(prediction, 0), 1)
