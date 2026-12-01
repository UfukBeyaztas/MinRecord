\name{mrt_predict_calibrated}
\alias{mrt_predict_calibrated}
\title{Prefix predictions under known calibration}
\description{
Evaluates the fitted calibrated conditional means at chosen stages.
}
\usage{
mrt_predict_calibrated(fit, x, stages = 0:length(fit$calibration$times))
}
\arguments{
\item{fit}{object returned by \code{mrt_calibrated_duration} or \code{mrt_calibrated_from_scores}.}
\item{x}{matrix of readings covering at least the requested prefixes.}
\item{stages}{stages to evaluate, where 0 is the baseline.}
}
\details{
At stage \eqn{j} the prediction is \eqn{\widehat a+\widehat c^{T}M_j+M_j^{T}\widehat BM_j-\mathrm{tr}(\widehat BQ_j)}, with \eqn{M_j=E(U\mid H_j)} computed from the prefix readings.
}
\value{
A matrix with one column per requested stage.
}
\examples{
\dontrun{
set.seed(3)
design <- mrt_design("finite_curvature")
times <- seq(0, 1, by = 0.1)
training <- mrt_generate(900, design)
calibration <- mrt_calibration(design$F, design$grid, design$sigma, times)
fit <- mrt_calibrated_duration(training, calibration, mrt_requests(0.25))
test <- mrt_generate(3000, design)
round(colMeans((test$y - mrt_predict_calibrated(fit, test$x))^2), 4)
}
}
