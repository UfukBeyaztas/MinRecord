\name{mrt_gaussian_duration}
\alias{mrt_gaussian_duration}
\title{Finite-sample Gaussian certificate for the recording duration}
\description{
Selects durations on a Gaussian reporting grid with known covariance, for a linear, probit, or centred quadratic response, with simultaneous coverage at every sample size.
}
\usage{
mrt_gaussian_duration(data, geometry, requests = mrt_requests(0.10),
                      link = c("linear", "quadratic", "probit"),
                      alpha = 0.05, quadratic_envelope = NULL)
}
\arguments{
\item{data}{complete training records with a constant baseline.}
\item{geometry}{object returned by \code{mrt_gaussian_geometry} for the same grid.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{link}{response model. \code{"linear"}: \eqn{Y=\beta_0+\beta^{T}U+\epsilon} with Gaussian error. \code{"probit"}: \eqn{P(Y=1\mid U)=\Phi(\gamma S)}{P(Y = 1 | U) = Phi(gamma S)} for a standard normal index \eqn{S}. \code{"quadratic"}: \eqn{E(Y\mid U)=c(S^2-1)} with \eqn{0\le c\le C}.}
\item{alpha}{family error level in \eqn{(0,1/2)}.}
\item{quadratic_envelope}{for the quadratic model, a list with \code{amplitude} (the bound \eqn{C}) and \code{noise_sd} (a bound on the error standard deviation).}
}
\details{
In each model the gain at stage \eqn{j} is \eqn{V_j=h(s_j)}, where \eqn{s_j} is the signal carried by the first \eqn{p_j} innovations and \eqn{h(x)=x}, \eqn{\arcsin(x)/(2\pi)} or \eqn{2x^2}. Simultaneous intervals are built for the prefix and suffix blocks of innovations: an \eqn{F} pivot in the linear model, a sub-Gaussian bound for \eqn{(2Y-1)U} in the probit model, and a Catoni-type interval in the quadratic model. Because the prefix gain and the full-record gain share the same \eqn{s_j}, the two blocks are bounded jointly, and each contrast bound maximises over the full-record signal compatible with all intervals. With probability at least \eqn{1-\alpha}, every certified duration meets its tolerance and every certified relative duration has a positive full-record gain.
}
\value{
A list with components
\item{risks}{risk estimates at stages \eqn{0,\ldots,m}, where stage 0 uses only the baseline covariates.}
\item{gains}{estimated gains \eqn{R_0-R_j}.}
\item{gain}{estimated full-record gain.}
\item{gain_lower}{lower confidence bound for the full-record gain, or \code{NA} when no relative request is made.}
\item{scores}{data frame with one row per bounded contrast: its kind, request, stage, offset, estimate, upper bound and scale.}
\item{gain_band}{two-sided bounds for the gains at the stages in \code{gain_stages}, when requested.}
\item{decisions}{data frame with one row per request giving the selected stage, the selected time and its status.}
\item{quantile}{\code{NA}.}
\item{fit}{block intervals and the point fit used for prediction.}
\item{geometry}{the innovation geometry.}
\item{link}{the response model.}
}
\examples{
\dontrun{
set.seed(13)
design <- mrt_design("finite_curvature")
setup <- mrt_simulation_setup(design, "fixed")
geometry <- mrt_gaussian_geometry(design$covariance_W, design$grid, setup$times)
training <- mrt_generate(2400, design)
certificate <- mrt_gaussian_duration(training, geometry, setup$requests, "quadratic",
                                     quadratic_envelope = list(amplitude = 1, noise_sd = 1))
certificate$decisions

design <- mrt_design("matern_binary_early")
setup <- mrt_simulation_setup(design, "fixed")
geometry <- mrt_gaussian_geometry(design$covariance_W, design$grid, setup$times)
training <- mrt_generate(2400, design)
certificate <- mrt_gaussian_duration(training, geometry, setup$requests, "probit")
certificate$decisions
mrt_population_durations(mrt_population(design, setup$times)$risks,
                         setup$times, setup$requests)$times
}
}
