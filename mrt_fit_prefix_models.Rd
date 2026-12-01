\name{mrt_fit_prefix_models}
\alias{mrt_fit_prefix_models}
\title{Prediction rules for every recording prefix}
\description{
Fits one prediction rule for each reporting time using the baseline covariates and the readings recorded so far.
}
\usage{
mrt_fit_prefix_models(data, times, learner = "ridge", components = 8,
                      quadratic_cutoff = 4,
                      penalties = 10^seq(-6, 2, length.out = 25))
}
\arguments{
\item{data}{records created by \code{mrt_data} or \code{mrt_generate}.}
\item{times}{reporting times ending at the full record.}
\item{learner}{\code{"ridge"}, \code{"ridge_quadratic"}, \code{"fpcr"}, or a function as described for \code{mrt_fit_prefixes}.}
\item{components}{maximum number of principal components of the prefix readings.}
\item{quadratic_cutoff}{number of leading features whose pairwise products and squares enter \code{"ridge_quadratic"}.}
\item{penalties}{ridge penalties searched by leave-one-out error.}
}
\details{
The ridge learners use the leading principal component scores of the centered prefix readings (the readings themselves when there are few), append the most recent reading and the baseline covariates, and choose the penalty by the exact leave-one-out criterion. The \code{"fpcr"} learner is functional principal component regression with the number of components chosen by the Bayesian information criterion and a probit link for binary responses; it produces the fixed binary rules used in the validation experiment. Stage 0 uses only the baseline covariates, and a constant baseline gives the training mean. Binary predictions are clipped to \eqn{[0,1]}.
}
\value{
A list with the reporting \code{times}, the number of readings at each stage (\code{count}), the acquisition \code{grid}, the fitted \code{rules}, the number of baseline columns and the response type.
}
\examples{
\dontrun{
set.seed(7)
design <- mrt_design("matern_binary_early")
setup <- mrt_simulation_setup(design, "validation")
training <- mrt_generate(1600, design)
models <- mrt_fit_prefix_models(training, setup$times, "fpcr")
test <- mrt_generate(3000, design)
brier <- colMeans((test$y - mrt_predict_prefixes(models, test$x))^2)
round(brier, 4)
}
}
