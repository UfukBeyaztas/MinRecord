\name{mrt_duration_limit}
\alias{mrt_duration_limit}
\title{Short-time limit of the minimum recording duration}
\description{
Returns the acquisition-scale exponent and the leading constant of the relative duration for a noisy finite-rank Gaussian recording as the sampling interval tends to zero.
}
\usage{
mrt_duration_limit(taylor, b, delta, link = c("linear", "quadratic"),
                   hermite = NULL, sigma = NULL, tol = 1e-9)
}
\arguments{
\item{taylor}{matrix of Taylor vectors, as in \code{mrt_taylor_geometry}.}
\item{b}{unit index vector.}
\item{delta}{relative tolerance in \eqn{(0,1)}.}
\item{link}{\code{"linear"} for \eqn{g(S)=S} or \code{"quadratic"} for \eqn{g(S)=(S^2-1)/\sqrt2}.}
\item{hermite}{optional coefficients \eqn{a_1,a_2,\ldots} of \eqn{g} in the normalised Hermite basis; when given, \code{link} is ignored.}
\item{sigma}{measurement standard deviation, used only when the threshold is reached within the first few readings.}
\item{tol}{tolerance for deciding that the threshold lies on a boundary \eqn{B_r}.}
}
\details{
With \eqn{\Psi(x)=\sum_k a_k^2x^k}, the threshold is \eqn{x_\delta=\Psi^{-1}\{(1-\delta)\Psi(1)\}}. If \eqn{B_{r-1}<x_\delta<B_r} for some \eqn{r\ge1}, then \eqn{\tau_\delta\sim h_r z_\delta} with \eqn{h_r=(\sigma^2\Delta)^{1/(2r+1)}} and
\deqn{z_\delta=\left\{\frac{x_\delta-B_{r-1}}{K_r(B_r-x_\delta)}\right\}^{1/(2r+1)}.}{z = ((x - B_{r-1}) / (K_r (B_r - x)))^(1 / (2r + 1)).}
If \eqn{x_\delta=B_r} and \eqn{\gamma_r\gamma_{r+1}\ne0}, the scale is \eqn{(\sigma^2\Delta)^{1/(2r+2)}} and the constant \eqn{\{(\sqrt{D_r^2+A_rC_r}-D_r)/C_r\}^{1/(2r+2)}} is the root of the adjacent profile computed by \code{mrt_adjacent_profile}. Through \eqn{D_r} it depends on the sign of \eqn{\gamma_r\gamma_{r+1}}. If \eqn{x_\delta<B_0}, the duration stays at a fixed number of initial readings, which is returned when \code{sigma} is given.
}
\value{
A list with the \code{regime} (\code{"strict"}, \code{"adjacent"} or \code{"initial readings"}), the order \code{r}, the scale \code{exponent}, the constant \code{limit}, the threshold \code{x_delta} and the Taylor \code{geometry}.
}
\examples{
\dontrun{
mrt_duration_limit(diag(2), c(0, 1), 0.25, "linear")$limit
mrt_duration_limit(diag(c(1, 1, 1.25)), c(0.2, 0.3, sqrt(0.87)), 0.25, "quadratic")$limit
mrt_duration_limit(diag(2), c(1, 1) / sqrt(2), 0.5)$limit
mrt_duration_limit(diag(2), c(1, -1) / sqrt(2), 0.5)$limit
}
}
