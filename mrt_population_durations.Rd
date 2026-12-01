\name{mrt_population_durations}
\alias{mrt_population_durations}
\title{Population durations from a risk profile}
\description{
Finds the target duration of each request from a vector of population risks.
}
\usage{
mrt_population_durations(risks, times, requests, equality_tolerance = 1e-12)
}
\arguments{
\item{risks}{risks at stages \eqn{0,\ldots,m}.}
\item{times}{reporting times.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{equality_tolerance}{relative tolerance used to treat a contrast as exactly zero.}
}
\details{
For a relative request the target is the first \eqn{t_j} with \eqn{R_j-R_m\le\delta(R_0-R_m)}, and it is undefined when the full-record gain is zero. For an absolute request it is the first \eqn{t_j} with \eqn{R_j-R_m\le\eta}. These targets are used to classify a reported duration as valid or as an unsafe shortening.
}
\value{
A list with the \code{risks}, the full-record \code{gain}, the matrix of \code{contrasts}, the target \code{stages} and \code{times}, and the numerical zero used.
}
\examples{
\dontrun{
design <- mrt_design("flat_boundary")
setup <- mrt_simulation_setup(design, "fixed")
risks <- mrt_population(design, setup$times)$risks
truth <- mrt_population_durations(risks, setup$times, setup$requests)
truth$times
round(truth$contrasts, 6)
}
}
