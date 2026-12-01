\name{mrt_data}
\alias{mrt_data}
\title{Complete functional records for duration selection}
\description{
Checks and stores complete records observed on a common acquisition grid, with optional baseline covariates available before recording starts.
}
\usage{
mrt_data(x, y, grid, z = NULL, binary = FALSE)
}
\arguments{
\item{x}{numeric matrix of readings, one row per unit and one column per acquisition time.}
\item{y}{numeric response vector. For a binary response it must contain only zeros and ones.}
\item{grid}{strictly increasing acquisition times; the last one is the full record length \eqn{T}.}
\item{z}{optional matrix of baseline covariates. \code{NULL} means a constant baseline.}
\item{binary}{logical; \code{TRUE} for a binary response, whose squared-error risk is the Brier risk.}
}
\details{
All risks in the package are squared-error risks of predictions built from the baseline and a prefix of the readings. A reading at time zero belongs to the first reporting time that includes it.
}
\value{
A list with components \code{x}, \code{y}, \code{grid}, \code{z} and \code{binary}.
}
\examples{
\dontrun{
design <- mrt_design("finite_slope")
sim <- mrt_generate(300, design)
records <- mrt_data(sim$x, sim$y, design$grid)
str(records)
}
}
