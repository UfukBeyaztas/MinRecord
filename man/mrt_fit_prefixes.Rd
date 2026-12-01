\name{mrt_fit_prefixes}
\alias{mrt_fit_prefixes}
\title{Cross-fitted prefix regressions}
\description{
Fits one regression for every reporting time on the complement of each fold and evaluates it on the held-out fold, giving out-of-fold squared losses at all stages.
}
\usage{
mrt_fit_prefixes(data, times, folds = mrt_folds(length(data$y)),
                 learner = "ridge", keep_models = FALSE, ...)
}
\arguments{
\item{data}{records created by \code{mrt_data} or \code{mrt_generate}.}
\item{times}{reporting times ending at the full record.}
\item{folds}{fold labels, shared by all stages.}
\item{learner}{\code{"ridge"}, \code{"ridge_quadratic"}, \code{"fpcr"}, or a function with arguments \code{(x, z, y, grid, binary, stage)} that returns a list with a \code{predict(newx, newz)} function.}
\item{keep_models}{logical; keep the fitted models of each fold.}
\item{...}{further arguments passed to \code{mrt_fit_prefix_models}.}
}
\details{
With \eqn{\widehat\mu_{ij}} the held-out prediction for unit \eqn{i} at stage \eqn{j}, the losses are \eqn{\widehat\ell_{ij}=(Y_i-\widehat\mu_{ij})^2}. For two stages \eqn{a<b},
\deqn{\widehat\ell_{ia}-\widehat\ell_{ib}=(\widehat\mu_{ib}-\widehat\mu_{ia})^2+2(Y_i-\widehat\mu_{ib})(\widehat\mu_{ib}-\widehat\mu_{ia}),}{l_ia - l_ib = (mu_ib - mu_ia)^2 + 2 (Y_i - mu_ib)(mu_ib - mu_ia),}
and the cross term has mean zero for the true conditional means. Prediction error enters the contrasts as a signed combination of excess risks, so coverage relies on prefix regressions whose \eqn{L^2} error is \eqn{o_P(n^{-1/4})}.
}
\value{
A list with the held-out \code{predictions} and \code{losses} (one column per stage, starting at stage 0), the cross-fitted \code{risks} and \code{gains}, \code{stages}, \code{times}, \code{folds}, and \code{models} when requested.
}
\examples{
\dontrun{
set.seed(2024)
design <- mrt_design("ou_quadratic")
setup <- mrt_simulation_setup(design, "fixed")
training <- mrt_generate(2400, design)
fit <- mrt_fit_prefixes(training, setup$times, mrt_folds(2400, 5), "ridge_quadratic")
round(fit$risks, 4)
bounds <- mrt_bound_risks(fit$losses, setup$times, setup$requests)
bounds$decisions
}
}
