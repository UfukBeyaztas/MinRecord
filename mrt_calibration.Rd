\name{mrt_calibration}
\alias{mrt_calibration}
\title{Known Gaussian calibration of a finite-rank recording}
\description{
Precomputes the calibrated scores and prefix projections for readings \eqn{W_l=f(g_l)^{T}\xi+\sigma\varepsilon_l} with known acquisition matrix and known measurement standard deviation.
}
\usage{
mrt_calibration(f, grid, sigma, times = grid)
}
\arguments{
\item{f}{either the acquisition matrix \eqn{F} with rows \eqn{f(g_l)^{T}}, or a function returning it on \code{grid}.}
\item{grid}{acquisition times.}
\item{sigma}{known positive measurement standard deviation.}
\item{times}{reporting times ending at the full record.}
}
\details{
With the thin singular value decomposition \eqn{F=L\Lambda R^{T}}, the complete-record score is \eqn{U=(\Lambda^2+\sigma^2I)^{-1/2}L^{T}W}, a standard normal vector. For each prefix, \eqn{Q_j} is the covariance of \eqn{E(U\mid H_j)}. It is updated by rank-one terms as readings arrive, \eqn{Q_j=E\mathcal G_j(I+\mathcal G_j)^{-1}E} with \eqn{\mathcal G_j=\sigma^{-2}\Lambda L_j^{T}L_j\Lambda} and \eqn{E=(\Lambda^2+\sigma^2I)^{1/2}\Lambda^{-1}}. These matrices do not depend on the response, so the uncertainty in the risk contrasts comes only from the response moments.
}
\value{
A list holding the acquisition matrix, grid, reporting times, the number of readings at each stage, \code{sigma}, the rank \code{d}, the singular vectors and values, and the matrices \code{Q} and \code{inverse} for stages \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
design <- mrt_design("finite_curvature")
calibration <- mrt_calibration(design$F, design$grid, design$sigma, seq(0, 1, by = 0.1))
round(sapply(calibration$Q, function(Q) sum(diag(Q))), 3)
}
}
