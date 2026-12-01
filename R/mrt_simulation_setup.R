mrt_simulation_setup <- function(design, experiment = c("fixed", "acquisition", "validation")) {
  experiment <- match.arg(experiment)
  if (experiment == "fixed") {
    times <- seq(0, 1, by = 0.1)
    population <- mrt_population(design, times)
    requests <- mrt_requests(design$relative, 0.05 * population$risks[1])
  } else if (experiment == "acquisition") {
    if (is.null(design$F)) stop("The acquisition experiment uses the four polynomial designs.")
    times <- design$grid
    requests <- mrt_requests(design$relative)
  } else {
    if (design$link != "probit") stop("The validation experiment uses the three binary Matern designs.")
    times <- seq(0, 1, by = 0.05)
    requests <- mrt_requests(design$relative, 0.01)
  }
  list(times = times, requests = requests)
}
