\name{mrt_calibrated_truth}
\alias{mrt_calibrated_truth}
\title{Population risks under known calibration}
\description{
Computes the exact response coefficients and Bayes risks of a polynomial design in the calibrated score coordinates.
}
\usage{
mrt_calibrated_truth(design, calibration)
}
\arguments{
\item{design}{one of the slope, curvature or adjacent designs.}
\item{calibration}{object returned by \code{mrt_calibration} for the design.}
}
\details{
The conditional mean of the index given the complete record is linear in \eqn{U}, with coefficient \eqn{u=\Lambda(\Lambda^2+\sigma^2I)^{-1/2}R^{T}b}. The linear response has \eqn{w=(u,0)} and the quadratic response has \eqn{w=(0,uu^{T}/\sqrt2)}, and \eqn{V_j=\langle w,\mathcal P_{Q_j}w\rangle} at each stage.
}
\value{
A list with the true \code{coefficient} (\code{a}, \code{c}, \code{B}) and the population \code{risks} and \code{gains} at stages \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
design <- mrt_design("adjacent_plus", N = 4096, keep_covariance = FALSE)
calibration <- mrt_calibration(design$F, design$grid, design$sigma)
truth <- mrt_calibrated_truth(design, calibration)
exact <- mrt_population_durations(truth$risks, design$grid, mrt_requests(0.5))$times
exact / mrt_design_limit(design)["scale"]
}
}
