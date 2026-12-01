mrt_fit_prefix_models <- function(data, times, learner = "ridge", components = 8,
                                  quadratic_cutoff = 4,
                                  penalties = 10^seq(-6, 2, length.out = 25)) {
  if (length(components) != 1 || !is.finite(components) || components < 1 ||
      components != floor(components) || length(quadratic_cutoff) != 1 ||
      !is.finite(quadratic_cutoff) || quadratic_cutoff < 0 ||
      quadratic_cutoff != floor(quadratic_cutoff)) stop("Invalid feature dimensions.")
  clock <- mrt_clock(data$grid, times)
  rules <- lapply(seq_along(clock$count), function(column) {
    read <- seq_len(clock$count[column])
    model <- mrt_fit_stage(data$x[, read, drop = FALSE], data$z, data$y, data$grid[read],
                           data$binary, column - 1, learner, components,
                           quadratic_cutoff, penalties)
    if (!is.function(model$predict)) stop("A learner must return a list with a predict function.")
    model
  })
  list(times = clock$times, count = clock$count, grid = data$grid,
       rules = rules, baseline_columns = ncol(data$z), binary = data$binary)
}
