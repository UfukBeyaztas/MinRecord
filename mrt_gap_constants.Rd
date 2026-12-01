\name{mrt_gap_constants}
\alias{mrt_gap_constants}
\title{Prediction loss from a short interior gap in a Matern process}
\description{
Computes the constants in the small-gap expansion of the loss caused by deleting a short interval from an otherwise exactly observed Matern process.
}
\usage{
mrt_gap_constants(s, kappa = 0, derivatives = c(1, 0, 0), h = NULL, a = 1)
}
\arguments{
\item{s}{spectral exponent \eqn{s=\nu+1/2}, with Matern smoothness \eqn{\nu>0}.}
\item{kappa}{inverse-range parameter \eqn{\kappa}.}
\item{derivatives}{values \eqn{\beta(t_*)}, \eqn{\beta'(t_*)}, \eqn{\beta''(t_*)} of the coefficient function at the gap centre.}
\item{h}{optional gap lengths at which the two-term approximation of the loss is evaluated.}
\item{a}{spectral scale \eqn{a}.}
}
\details{
The process has covariance \eqn{k(u)=\int e^{i\omega u}a(\kappa^2+\omega^2)^{-s}\,d\omega/(2\pi)} and the response mean is \eqn{L=\int\beta(t)X(t)\,dt}. Deleting the interval of length \eqn{h} centred at \eqn{t_*} increases the risk by \eqn{D(h)=a\beta(t_*)^2c_sh^{2s+1}+o(h^{2s+1})}, with
\deqn{c_s=\frac{\pi}{2^{4s+1}\Gamma(s+1/2)\Gamma(s+3/2)}.}{c_s = pi / (2^(4s + 1) Gamma(s + 1/2) Gamma(s + 3/2)).}
For \eqn{\nu=1/2} and \eqn{\nu=3/2} this gives \eqn{1/12} and \eqn{1/720}. When \eqn{\beta(t_*)=0} and \eqn{\beta'(t_*)\ne0}, the constant is \eqn{c_{s,1}=c_s/\{4(2s+1)(2s+3)\}} and the order is \eqn{h^{2s+3}}. For twice continuously differentiable \eqn{\beta}, with \eqn{b_j=\beta^{(j)}(t_*)},
\deqn{\frac{D(h)}{ac_sh^{2s+1}}=b_0^2+h^2\left\{\frac{b_1^2}{4(2s+1)(2s+3)}+\frac{b_0b_2}{4(2s+3)}-\frac{\kappa^2b_0^2s}{8(s-1/2)(s+3/2)}\right\}+o(h^2).}{D(h) / (a c_s h^(2s + 1)) = b0^2 + h^2 {b1^2 / (4 (2s + 1)(2s + 3)) + b0 b2 / (4 (2s + 3)) - kappa^2 b0^2 s / (8 (s - 1/2)(s + 3/2))} + o(h^2).}
}
\value{
A list with \code{c_s}, \code{c_s1}, the \code{second_order} coefficient and, when \code{h} is given, the approximate \code{loss}.
}
\examples{
\dontrun{
1 / c(mrt_gap_constants(1)$c_s, mrt_gap_constants(2)$c_s)
kappa <- sqrt(3) / 0.20
mrt_gap_constants(2, kappa = kappa, derivatives = c(1, 0.5, -2), h = c(0.01, 0.02, 0.04))
}
}
