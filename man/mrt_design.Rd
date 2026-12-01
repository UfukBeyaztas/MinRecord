\name{mrt_design}
\alias{mrt_design}
\title{Simulation designs of the paper}
\description{
Sets up one of the eleven Gaussian recording designs used in the simulations, together with the covariance quantities needed for exact population risks.
}
\usage{
mrt_design(scenario = "finite_slope", N = NULL, sigma = NULL, strength = NULL,
           keep_covariance = TRUE)
}
\arguments{
\item{scenario}{one of \code{"finite_slope"}, \code{"finite_curvature"}, \code{"adjacent_plus"}, \code{"adjacent_minus"}, \code{"fourier_linear"}, \code{"ou_quadratic"}, \code{"matern_binary_early"}, \code{"matern_binary_late"}, \code{"matern_binary_null"}, \code{"matern_weak"} and \code{"flat_boundary"}.}
\item{N}{number of acquisition intervals; readings are taken at \eqn{l/N}, \eqn{l=0,\ldots,N}. The default is the value used on the fixed grid.}
\item{sigma}{measurement standard deviation; the default is the design value.}
\item{strength}{index variance \eqn{\mathrm{Var}(L)}; the default is the design value.}
\item{keep_covariance}{logical; for the polynomial designs, \code{FALSE} skips the covariance of the readings, which is not needed when only calibrated scores are generated on a very fine grid.}
}
\details{
Readings are \eqn{W_l=X(l/N)+\sigma\varepsilon_l} on \eqn{[0,1]} with a constant baseline. The response is \eqn{Y=L+\epsilon}, \eqn{Y=(L^2-\mathrm{Var}(L))/\sqrt2+\epsilon} with \eqn{\epsilon\sim N(0,0.55^2)}, or binary with \eqn{P(Y=1\mid L)=\Phi(1.5L)}.

The slope and curvature designs use \eqn{f(t)=(1,t)} and \eqn{(1,t,1.25t^2)} with indices \eqn{b=(0,1)} and \eqn{(0.2,0.3,\sqrt{0.87})}, \eqn{N=60}, \eqn{\sigma=0.35} and \eqn{\delta=0.25}. The two adjacent designs use \eqn{f(t)=(1,t)}, \eqn{b=(1,\pm1)/\sqrt2}, \eqn{\sigma=1} and \eqn{\delta=1/2}. The Fourier design has seven trigonometric terms and no measurement error, so its covariance is singular. The Ornstein--Uhlenbeck and Matern designs use the covariances \eqn{e^{-u}} and \eqn{(1+\sqrt3u)e^{-\sqrt3u}} with \eqn{u=|s-t|/0.2}, and an index built from smooth weights supported on \eqn{(0.10,0.45)} for the early design and on \eqn{(0.60,0.90)} otherwise. The null design has no signal and the weak design has \eqn{\mathrm{Var}(L)=0.045}. In the flat-boundary design the latent readings are independent and \eqn{L=\{X(0.2)+X(0.8)\}/\sqrt2}, so the relative contrasts at \eqn{0.2,\ldots,0.7} are exactly zero. The late Matern design with \eqn{N=60} is the first recording example of the paper, and the two adjacent designs form the second.
}
\value{
A list describing the design: \code{scenario}, \code{N}, \code{grid}, \code{sigma}, the factor matrix \code{root} with \eqn{X=\mathrm{root}\,\xi}, the acquisition matrix \code{F} and Taylor matrix \code{taylor} for the polynomial designs, the index \code{loading}, \code{strength}, \code{link}, the probit slope \code{gamma}, the error standard deviation \code{gaussian_sd}, the relative tolerance \code{relative}, the reading covariance \code{covariance_W} and the covariance of the readings with the index.
}
\examples{
\dontrun{
scenarios <- c("finite_slope", "finite_curvature", "adjacent_plus", "adjacent_minus",
               "fourier_linear", "ou_quadratic", "matern_binary_early",
               "matern_binary_late", "matern_binary_null", "matern_weak", "flat_boundary")
for (scenario in scenarios) {
  design <- mrt_design(scenario)
  setup <- mrt_simulation_setup(design, "fixed")
  risks <- mrt_population(design, setup$times)$risks
  cat(scenario, mrt_population_durations(risks, setup$times, setup$requests)$times, "\n")
}
}
}
