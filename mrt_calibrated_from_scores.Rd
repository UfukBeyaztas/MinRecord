\name{mrt_calibrated_from_scores}
\alias{mrt_calibrated_from_scores}
\title{Calibrated duration from complete-record scores}
\description{
The calibrated procedure applied directly to complete-record scores \eqn{U} and responses. This is convenient on very fine acquisition grids, where the readings themselves need not be stored.
}
\usage{
mrt_calibrated_from_scores(U, y, calibration, requests = mrt_requests(0.10),
                           alpha = 0.05, coefficient_floor = 0.01, basis = NULL)
}
\arguments{
\item{U}{matrix of complete-record scores, one row per unit.}
\item{y}{continuous responses.}
\item{calibration}{object returned by \code{mrt_calibration}.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{alpha}{family error level in \eqn{(0,1/2)}.}
\item{coefficient_floor}{positive floor for the coordinate standard deviations.}
\item{basis}{optional orthonormal rotation of the coordinate basis.}
}
\details{
The estimator and bounds are those of \code{mrt_calibrated_duration}. As the sampling interval \eqn{\Delta} tends to zero, a duration fixed inside the variance of direction \eqn{r} scales as \eqn{(\sigma^2\Delta)^{1/(2r+1)}}, and a tolerance at the boundary between directions \eqn{r} and \eqn{r+1} scales as \eqn{(\sigma^2\Delta)^{1/(2r+2)}}. When \eqn{\sqrt n} times this scale has a finite positive limit, the selected duration has a nondegenerate limit law on the same scale.
}
\value{
As for \code{mrt_calibrated_duration}.
}
\examples{
\dontrun{
set.seed(5)
design <- mrt_design("adjacent_minus", N = 1024)
setup <- mrt_simulation_setup(design, "acquisition")
calibration <- mrt_calibration(design$F, design$grid, design$sigma, setup$times)
scores <- mrt_generate_scores(8 * 1024, design, calibration)
fit <- mrt_calibrated_from_scores(scores$U, scores$y, calibration, setup$requests)
limit <- mrt_design_limit(design)
fit$decisions$time / limit["scale"]
truth <- mrt_calibrated_truth(design, calibration)
mrt_population_durations(truth$risks, setup$times, setup$requests)$times / limit["scale"]
limit["limit"]
}
}
