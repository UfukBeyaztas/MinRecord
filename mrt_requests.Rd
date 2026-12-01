\name{mrt_requests}
\alias{mrt_requests}
\title{Duration requests}
\description{
Collects the relative and absolute tolerances for which recording durations are to be selected.
}
\usage{
mrt_requests(relative = numeric(), absolute = numeric())
}
\arguments{
\item{relative}{distinct values of \eqn{\delta} in \eqn{(0,1)}. The relative duration is the first time at which \eqn{R_j-R_m\le\delta(R_0-R_m)}.}
\item{absolute}{distinct allowances \eqn{\eta\ge0}. The absolute duration is the first time at which \eqn{R_j-R_m\le\eta}.}
}
\details{
All requests in one call are bounded jointly, so the family error level applies to every reported duration together.
}
\value{
A data frame with columns \code{request}, \code{kind} and \code{tolerance}.
}
\examples{
\dontrun{
design <- mrt_design("matern_binary_late")
population <- mrt_population(design, seq(0, 1, by = 0.1))
mrt_requests(relative = 0.25, absolute = 0.05 * population$risks[1])
}
}
