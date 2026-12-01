\name{mrt_gaussian_predict}
\alias{mrt_gaussian_predict}
\title{Prefix predictions from the Gaussian certificate fit}
\description{
Evaluates the point predictor that accompanies \code{mrt_gaussian_duration} at every stage.
}
\usage{
mrt_gaussian_predict(object, x)
}
\arguments{
\item{object}{object returned by \code{mrt_gaussian_duration}.}
\item{x}{matrix of complete readings on the calibrated grid.}
}
\details{
The predictor uses the fitted innovation coefficients restricted to the innovations available at each stage. In the probit model the fitted direction is rescaled so that its squared norm stays below one.
}
\value{
A matrix with one column for each stage \eqn{0,\ldots,m}.
}
\examples{
\dontrun{
set.seed(13)
design <- mrt_design("finite_slope")
times <- seq(0, 1, by = 0.1)
geometry <- mrt_gaussian_geometry(design$covariance_W, design$grid, times)
certificate <- mrt_gaussian_duration(mrt_generate(900, design), geometry,
                                     mrt_requests(0.25), "linear")
test <- mrt_generate(3000, design)
round(colMeans((test$y - mrt_gaussian_predict(certificate, test$x))^2), 4)
}
}
