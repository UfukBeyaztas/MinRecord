\name{mrt_adjacent_constants}
\alias{mrt_adjacent_constants}
\title{Constants at a boundary between two Taylor directions}
\description{
Computes the three constants that describe the recording profile when the tolerance lies on the boundary between directions \eqn{r} and \eqn{r+1}.
}
\usage{
mrt_adjacent_constants(geometry, r)
}
\arguments{
\item{geometry}{object returned by \code{mrt_taylor_geometry}.}
\item{r}{order of the earlier direction, \eqn{0\le r\le d-2}.}
}
\details{
\deqn{A_r=\gamma_r^2/K_r,\qquad C_r=K_{r+1}\gamma_{r+1}^2,\qquad D_r=\frac{(r+1)d_{r+1}}{2d_r}\gamma_r\gamma_{r+1}.}{A = gamma_r^2 / K_r, C = K_{r+1} gamma_{r+1}^2, D = (r + 1) d_{r+1} / (2 d_r) gamma_r gamma_{r+1}.}
\eqn{A_r} describes the unresolved variance of direction \eqn{r}, \eqn{C_r} the gain from direction \eqn{r+1}, and \eqn{D_r} their posterior covariance. On the scale \eqn{(\sigma^2\Delta)^{1/(2r+2)}} the three enter at the same order, and \eqn{D_r^2=(2r+1)(2r+3)A_rC_r}.
}
\value{
A named numeric vector with elements \code{A}, \code{C} and \code{D}.
}
\examples{
\dontrun{
plus <- mrt_taylor_geometry(diag(2), c(1, 1) / sqrt(2))
minus <- mrt_taylor_geometry(diag(2), c(1, -1) / sqrt(2))
rbind(plus = mrt_adjacent_constants(plus, 0), minus = mrt_adjacent_constants(minus, 0))
}
}
