\name{mrt_validate_duration}
\alias{mrt_validate_duration}
\title{Recording duration for fixed binary prediction rules}
\description{
Bounds the Brier-risk contrasts of prediction rules that were fixed before validation, using an independent validation sample, and selects a duration for each request.
}
\usage{
mrt_validate_duration(validation, models, requests = mrt_requests(0.10),
                      alpha = 0.05, bound = c("empirical_bernstein", "hoeffding"),
                      predictions = NULL)
}
\arguments{
\item{validation}{independent binary records on the acquisition grid of the rules.}
\item{models}{rules returned by \code{mrt_fit_prefix_models}. When \code{predictions} is supplied, a list with the components \code{grid} and \code{times} is enough.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{alpha}{family error level in \eqn{(0,1/2)}.}
\item{bound}{\code{"empirical_bernstein"} or \code{"hoeffding"}.}
\item{predictions}{optional matrix of validation predictions with one column per stage, starting at stage 0.}
}
\details{
Here the target is the risk \eqn{r_j=E\{(Y-f_j)^2\mid\mathcal T\}} of each fixed rule given the training data, not the Bayes risk. Each validation score lies in an interval of length two. With \eqn{M_v} requested scores and \eqn{n_v} validation units, the Hoeffding bound adds \eqn{\{2\log(M_v/\alpha)/n_v\}^{1/2}} to the score mean, and the empirical Bernstein bound adds
\deqn{\{2\widehat v_k\log(2M_v/\alpha)/n_v\}^{1/2}+14\log(2M_v/\alpha)/\{3(n_v-1)\},}{sqrt(2 v_k log(2 M_v / alpha) / n_v) + 14 log(2 M_v / alpha) / (3 (n_v - 1)),}
where \eqn{\widehat v_k} is the sample variance of the score. Both bounds hold with probability at least \eqn{1-\alpha} jointly, for every validation size, conditionally on the training data. The empirical Bernstein bound is much tighter when the score variances are small.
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
\item{quantile}{\code{NA}; no quantile is needed.}
}
\examples{
\dontrun{
set.seed(11)
design <- mrt_design("matern_binary_early")
setup <- mrt_simulation_setup(design, "validation")
training <- mrt_generate(1600, design)
models <- mrt_fit_prefix_models(training, setup$times, "fpcr")
validation <- mrt_generate(4000, design)
bernstein <- mrt_validate_duration(validation, models, setup$requests)
hoeffding <- mrt_validate_duration(validation, models, setup$requests, bound = "hoeffding")
rbind(bernstein$decisions, hoeffding$decisions)
exact <- mrt_frozen_probit_risks(models, design)
mrt_population_durations(exact, setup$times, setup$requests)$times
}
}
