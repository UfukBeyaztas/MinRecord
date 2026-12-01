\name{mrt_generate_scores}
\alias{mrt_generate_scores}
\title{Complete-record scores for the acquisition experiment}
\description{
Draws complete-record calibrated scores and responses directly from their joint law, for the four polynomial designs on fine acquisition grids.
}
\usage{
mrt_generate_scores(n, design, calibration)
}
\arguments{
\item{n}{number of units.}
\item{design}{one of the slope, curvature or adjacent designs, usually with a large \code{N}.}
\item{calibration}{object returned by \code{mrt_calibration} for the same design.}
}
\details{
The calibrated procedure uses the readings only through \eqn{U=(\Lambda^2+\sigma^2I)^{-1/2}L^{T}W}. Writing \eqn{W=F\xi+\sigma\varepsilon} gives \eqn{U=(\Lambda^2+\sigma^2I)^{-1/2}(\Lambda R^{T}\xi+\sigma\varepsilon')} with \eqn{\varepsilon'} standard normal in \eqn{d} dimensions. Generating this vector avoids storing \eqn{N+1} readings per unit when \eqn{N} is in the thousands.
}
\value{
A list with the score matrix \code{U} and the response vector \code{y}.
}
\examples{
\dontrun{
set.seed(21)
for (N in c(64, 256, 1024, 4096)) {
  design <- mrt_design("finite_slope", N = N, keep_covariance = FALSE)
  setup <- mrt_simulation_setup(design, "acquisition")
  calibration <- mrt_calibration(design$F, design$grid, design$sigma, setup$times)
  scores <- mrt_generate_scores(1200, design, calibration)
  fit <- mrt_calibrated_from_scores(scores$U, scores$y, calibration, setup$requests)
  truth <- mrt_calibrated_truth(design, calibration)
  exact <- mrt_population_durations(truth$risks, setup$times, setup$requests)$times
  limit <- mrt_design_limit(design)
  cat(N, exact / prod(limit), fit$decisions$time / limit["scale"], "\n")
}
}
}
