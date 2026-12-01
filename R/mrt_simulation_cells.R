mrt_simulation_cells <- function() {
  scenarios <- c("finite_slope", "finite_curvature", "adjacent_plus", "adjacent_minus",
                 "fourier_linear", "ou_quadratic", "matern_binary_early", "matern_binary_late",
                 "matern_binary_null", "matern_weak", "flat_boundary")
  fixed <- expand.grid(scenario = scenarios, n = c(300, 900, 2400), stringsAsFactors = FALSE)
  fixed$N <- NA
  fixed$validation_n <- NA
  fixed$experiment <- "fixed"
  acquisition <- expand.grid(scenario = scenarios[1:4], N = c(64, 256, 1024, 4096),
                             stringsAsFactors = FALSE)
  adjacent <- grepl("^adjacent", acquisition$scenario)
  acquisition$n <- ifelse(adjacent, pmax(80, acquisition$N), 1200)
  larger <- acquisition[adjacent, ]
  larger$n <- 8 * larger$N
  acquisition <- rbind(acquisition, larger)
  acquisition$validation_n <- NA
  acquisition$experiment <- "acquisition"
  validation <- expand.grid(scenario = scenarios[7:9], validation_n = c(600, 4000, 16000, 40000),
                            stringsAsFactors = FALSE)
  validation$n <- 1600
  validation$N <- NA
  validation$experiment <- "validation"
  columns <- c("experiment", "scenario", "n", "N", "validation_n")
  cells <- rbind(fixed[, columns], acquisition[, columns], validation[, columns])
  rownames(cells) <- NULL
  cells
}
