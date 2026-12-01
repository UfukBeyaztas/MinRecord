\name{mrt_gaussian_geometry}
\alias{mrt_gaussian_geometry}
\title{Innovation geometry of a Gaussian reporting grid}
\description{
Finds the readings that add new information and the number of Gaussian innovations available at each reporting time, for a known covariance of the complete record.
}
\usage{
mrt_gaussian_geometry(covariance, grid, times = grid)
}
\arguments{
\item{covariance}{known covariance matrix \eqn{\Sigma_W} of the complete record, possibly singular.}
\item{grid}{acquisition times.}
\item{times}{reporting times ending at the full record.}
}
\details{
Readings with zero conditional variance given the earlier readings are dropped. Centring the remaining readings by their conditional means and dividing by their conditional standard deviations gives independent standard normal innovations \eqn{U_1,\ldots,U_d}. If \eqn{p_j} innovations are available at \eqn{t_j}, the prefix generates the same sigma-field as \eqn{(U_1,\ldots,U_{p_j})}. Exactly singular designs are therefore handled without regularisation.
}
\value{
A list with the \code{grid}, reporting \code{times}, the rank \code{d}, the retained readings \code{take}, the Cholesky factor used for whitening, and the innovation counts \code{ranks} for stages \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
design <- mrt_design("fourier_linear")
geometry <- mrt_gaussian_geometry(design$covariance_W, design$grid, seq(0, 1, by = 0.1))
geometry$d
geometry$ranks
}
}
