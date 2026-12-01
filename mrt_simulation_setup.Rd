\name{mrt_simulation_setup}
\alias{mrt_simulation_setup}
\title{Reporting times and requests of the three experiments}
\description{
Returns the reporting times and requests used for a design in the fixed-grid, acquisition or validation experiment.
}
\usage{
mrt_simulation_setup(design, experiment = c("fixed", "acquisition", "validation"))
}
\arguments{
\item{design}{design created by \code{mrt_design}.}
\item{experiment}{\code{"fixed"}, \code{"acquisition"} or \code{"validation"}.}
}
\details{
On the fixed grid the reporting times are \eqn{0,0.1,\ldots,1}, and each design has its relative tolerance and the absolute allowance \eqn{\eta=0.05R_0}. In the acquisition experiment every reading is a candidate and only the relative request is used. In the validation experiment the times are \eqn{0,0.05,\ldots,1}, with \eqn{\delta=0.25} and \eqn{\eta=0.01}.
}
\value{
A list with \code{times} and \code{requests}.
}
\examples{
\dontrun{
mrt_simulation_setup(mrt_design("ou_quadratic"), "fixed")
mrt_simulation_setup(mrt_design("matern_binary_null"), "validation")$requests
}
}
