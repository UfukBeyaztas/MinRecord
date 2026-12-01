\name{mrt_population}
\alias{mrt_population}
\title{Exact population risks of a simulation design}
\description{
Computes the Bayes risks at every reporting time by Gaussian projection.
}
\usage{
mrt_population(design, times)
}
\arguments{
\item{design}{design created by \code{mrt_design}.}
\item{times}{reporting times ending at one.}
}
\details{
With \eqn{v_j=\mathrm{Var}\{E(L\mid H_j)\}}, obtained from the covariance of the prefix readings, the gains are \eqn{v_j} for the linear response, \eqn{v_j^2} for the quadratic response, and \eqn{\arcsin\{1.5^2v_j/(1+1.5^2\mathrm{Var}(L))\}/(2\pi)} for the binary response. The baseline risk is \eqn{\mathrm{Var}(Y)}. Singular designs without measurement error are handled through the singular value decomposition of the latent factor.
}
\value{
A list with the prefix projections, the number of readings at each stage, and the population \code{gains} and \code{risks} for stages \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
design <- mrt_design("matern_binary_late")
population <- mrt_population(design, seq(0, 1, by = 0.05))
round(population$risks, 5)
}
}
