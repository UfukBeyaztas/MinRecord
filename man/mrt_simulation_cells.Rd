\name{mrt_simulation_cells}
\alias{mrt_simulation_cells}
\title{Design cells of the simulation study}
\description{
Lists the 69 cells of the three experiments in the paper.
}
\usage{
mrt_simulation_cells()
}
\details{
The fixed-grid experiment crosses the eleven designs with training sizes 300, 900 and 2400. The acquisition experiment runs the four polynomial designs at \eqn{N=64,256,1024,4096}, with \eqn{n=1200} for slope and curvature, and with \eqn{n=\max(80,N)} and \eqn{n=8N} for the adjacent designs. The validation experiment crosses the three binary Matern designs with validation sizes 600, 4000, 16000 and 40000 and 1600 training units. Each cell was replicated 400 times in the paper.
}
\value{
A data frame with columns \code{experiment}, \code{scenario}, \code{n}, \code{N} and \code{validation_n}.
}
\examples{
\dontrun{
cells <- mrt_simulation_cells()
table(cells$experiment)
set.seed(31)
cell <- cells[cells$experiment == "validation" & cells$scenario == "matern_binary_late" &
              cells$validation_n == 16000, ]
design <- mrt_design(cell$scenario)
setup <- mrt_simulation_setup(design, "validation")
models <- mrt_fit_prefix_models(mrt_generate(cell$n, design), setup$times, "fpcr")
fit <- mrt_validate_duration(mrt_generate(cell$validation_n, design), models, setup$requests)
fit$decisions
}
}
