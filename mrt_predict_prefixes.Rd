\name{mrt_predict_prefixes}
\alias{mrt_predict_prefixes}
\title{Predictions from prefix rules}
\description{
Evaluates fitted prefix rules on new records.
}
\usage{
mrt_predict_prefixes(models, x, z = NULL, stages = 0:length(models$times))
}
\arguments{
\item{models}{rules returned by \code{mrt_fit_prefix_models}.}
\item{x}{matrix of readings. Only the readings needed by the requested stages are used, so a matrix that stops at the selected time is enough.}
\item{z}{baseline covariates, or \code{NULL} for a constant baseline.}
\item{stages}{stages to evaluate, where 0 is the baseline rule.}
}
\value{
A matrix with one column per requested stage, named \code{stage_0}, \code{stage_1}, and so on.
}
\examples{
\dontrun{
set.seed(7)
design <- mrt_design("matern_binary_late")
training <- mrt_generate(1600, design)
models <- mrt_fit_prefix_models(training, seq(0, 1, by = 0.05), "fpcr")
new <- mrt_generate(5, design)
round(mrt_predict_prefixes(models, new$x[, 1:43], stages = c(0, 15)), 3)
}
}
