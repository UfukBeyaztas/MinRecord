\name{mrt_bound_risks}
\alias{mrt_bound_risks}
\title{Simultaneous bounds from cross-fitted losses}
\description{
Computes upper bounds for all requested risk contrasts and a lower bound for the full-record gain from out-of-fold losses, and selects a duration for each request.
}
\usage{
mrt_bound_risks(losses, times, requests = mrt_requests(0.10), alpha = 0.05,
                scale_floor = 0.01, gain_stages = numeric(), draws = 4999)
}
\arguments{
\item{losses}{matrix of out-of-fold squared losses with one column per stage, as returned by \code{mrt_fit_prefixes}.}
\item{times}{reporting times used to compute the losses.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{alpha}{family error level in \eqn{(0,1/2)}.}
\item{scale_floor}{positive floor \eqn{s_0} for the score standard deviations, in squared-loss units.}
\item{gain_stages}{stages at which two-sided gain bands are also reported.}
\item{draws}{number of Gaussian draws used for the quantile.}
}
\details{
Each target is a linear combination of stagewise risks: \eqn{C_j(\delta)} uses the scores \eqn{\ell_j-(1-\delta)\ell_m-\delta\ell_0}, \eqn{A_j(\eta)} uses \eqn{\ell_j-\ell_m-\eta}, and \eqn{-G_*} uses \eqn{\ell_m-\ell_0}. With estimated score covariance \eqn{\widehat\Sigma} and scales \eqn{\widehat s_k=\max(s_0,\widehat\Sigma_{kk}^{1/2})}, the bound is \eqn{U_k=\widehat\theta_k+\widehat q\,\widehat s_k/\sqrt n}, where \eqn{\widehat q} is the \eqn{1-\alpha} quantile of \eqn{\max\{Z^*,\max_k(-B^*_k/\widehat s_k)\}} with \eqn{B^*\sim N(0,\widehat\Sigma)} and an independent \eqn{Z^*\sim N(0,1)}. The extra standard normal keeps the quantile valid when the score covariance is singular, as happens on blocks of exactly tied risks. The family coverage is asymptotically at least \eqn{1-\alpha}.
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
\item{quantile}{the critical value used for the bounds, when one is needed.}
}
\examples{
\dontrun{
set.seed(2024)
design <- mrt_design("matern_binary_late")
setup <- mrt_simulation_setup(design, "fixed")
training <- mrt_generate(2400, design)
fit <- mrt_fit_prefixes(training, setup$times, mrt_folds(2400, 5), "ridge")
bounds <- mrt_bound_risks(fit$losses, setup$times, setup$requests, alpha = 0.05)
bounds$decisions
bounds$gain_lower
truth <- mrt_population_durations(mrt_population(design, setup$times)$risks,
                                  setup$times, setup$requests)
truth$times
}
}
