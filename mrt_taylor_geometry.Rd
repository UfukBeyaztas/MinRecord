\name{mrt_taylor_geometry}
\alias{mrt_taylor_geometry}
\title{Taylor directions of a finite-rank recording at its onset}
\description{
Orthonormalises the Taylor coefficients of the curve basis at time zero and computes the quantities that govern the short-time limits.
}
\usage{
mrt_taylor_geometry(taylor, b, tol = 1e-10)
}
\arguments{
\item{taylor}{square matrix whose columns are \eqn{v_j=f^{(j)}(0)/j!}, \eqn{j=0,\ldots,d-1}, for \eqn{X(t)=f(t)^{T}\xi} with \eqn{\xi\sim N_d(0,I)}.}
\item{b}{unit vector defining the index \eqn{S=b^{T}\xi}.}
\item{tol}{tolerance for detecting linear dependence.}
}
\details{
Gram--Schmidt applied to \eqn{v_0,\ldots,v_{d-1}} gives orthonormal \eqn{u_j} and norms \eqn{d_j}. The index variance introduced at order \eqn{j} is \eqn{\gamma_j^2=(u_j^{T}b)^2}, and \eqn{B_j=\sum_{i\le j}\gamma_i^2}. The constant
\deqn{K_j=\frac{d_j^2}{(2j+1)\binom{2j}{j}^2}}{K_j = d_j^2 / ((2j + 1) choose(2j, j)^2)}
is the squared \eqn{L^2[0,1]} norm of the residual of \eqn{d_jx^j} after projection on polynomials of lower degree.
}
\value{
A list with the orders, the orthonormal directions \code{u}, the norms \code{d}, the coefficients \code{gamma}, the cumulative variances \code{B} and the constants \code{K}.
}
\examples{
\dontrun{
mrt_taylor_geometry(diag(c(1, 1, 1.25)), c(0.2, 0.3, sqrt(0.87)))
}
}
