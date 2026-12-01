\name{mrt_decide}
\alias{mrt_decide}
\title{Selection rule for a recording duration}
\description{
Turns simultaneous upper bounds for the nonterminal contrasts into a reported duration for each request.
}
\usage{
mrt_decide(times, requests, contrast_upper, gain_lower = NA_real_)
}
\arguments{
\item{times}{reporting times \eqn{t_1<\cdots<t_m}.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{contrast_upper}{matrix with \eqn{m-1} rows and one column per request holding the upper bounds \eqn{U_j}.}
\item{gain_lower}{lower bound \eqn{L_G} for the full-record gain, required when a relative request is present.}
}
\details{
The rule returns \eqn{\widehat j=\min(\{j<m: U_j\le0\}\cup\{m\})}{min{j < m : U_j <= 0} or m}. A relative request also needs \eqn{L_G>0}; otherwise the full record is returned with status \code{"gain_unconfirmed"}. On the event that all bounds hold, every certified duration meets its tolerance.
}
\value{
The request data frame with added columns \code{stage}, \code{time}, \code{status} and \code{gain_pass}.
}
\examples{
\dontrun{
times <- seq(0.1, 1, by = 0.1)
requests <- mrt_requests(relative = 0.25)
upper <- matrix(c(0.30, 0.12, 0.05, -0.01, -0.03, -0.04, -0.05, -0.06, -0.07), ncol = 1)
mrt_decide(times, requests, upper, gain_lower = 0.40)
}
}
