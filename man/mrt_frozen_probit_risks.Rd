\name{mrt_frozen_probit_risks}
\alias{mrt_frozen_probit_risks}
\title{Exact Brier risks of fixed probit rules}
\description{
Computes the Brier risk of each fixed affine-probit prefix rule under a binary Matern design, given the training data.
}
\usage{
mrt_frozen_probit_risks(models, design)
}
\arguments{
\item{models}{prefix rules from \code{mrt_fit_prefix_models} with \code{learner = "fpcr"}, fitted to a binary design.}
\item{design}{the binary design that generated the training data.}
}
\details{
For a rule \eqn{\Phi(a_j+b_j^{T}W^{(j)})}, introduce independent standard normals for each probit probability. The second moment of the prediction and its product with \eqn{Y} are then bivariate normal probabilities, which gives the conditional risk \eqn{r_j} by one-dimensional quadrature. A constant rule \eqn{p} has risk \eqn{1/4+(p-1/2)^2}. These risks are the targets of the validation bounds.
}
\value{
A numeric vector of risks at stages \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
set.seed(17)
design <- mrt_design("matern_binary_late")
setup <- mrt_simulation_setup(design, "validation")
models <- mrt_fit_prefix_models(mrt_generate(1600, design), setup$times, "fpcr")
exact <- mrt_frozen_probit_risks(models, design)
mrt_population_durations(exact, setup$times, setup$requests)$times
}
}
