\name{mrt_adjacent_root}
\alias{mrt_adjacent_root}
\title{Inverse of the adjacent gain profile}
\description{
Solves \eqn{G_r(z)=\lambda} for the rescaled duration at an adjacent boundary.
}
\usage{
mrt_adjacent_root(lambda, geometry, r)
}
\arguments{
\item{lambda}{limit of the rescaled threshold drift; zero for a fixed tolerance at the boundary.}
\item{geometry}{object returned by \code{mrt_taylor_geometry}.}
\item{r}{order of the earlier direction.}
}
\details{
At \eqn{\lambda=0}, multiplying \eqn{G_r(z)=0} by \eqn{z^{2r+1}} gives a quadratic equation in \eqn{z^{2r+2}}, and the root is \eqn{\{(\sqrt{D_r^2+A_rC_r}-D_r)/C_r\}^{1/(2r+2)}}. For the curve \eqn{X(t)=\xi_1+t\xi_2} and the indices \eqn{(\xi_1\pm\xi_2)/\sqrt2} at \eqn{\delta=1/2}, the two roots are \eqn{(4\sqrt3\mp6)^{1/2}}, about 0.963 and 3.596, although the two indices have the same squared level and slope coefficients. Shifted values of \eqn{\lambda} give the medians of the limiting law of the certified duration.
}
\value{
The positive root.
}
\examples{
\dontrun{
plus <- mrt_taylor_geometry(diag(2), c(1, 1) / sqrt(2))
minus <- mrt_taylor_geometry(diag(2), c(1, -1) / sqrt(2))
c(plus = mrt_adjacent_root(0, plus, 0), minus = mrt_adjacent_root(0, minus, 0))
sqrt(4 * sqrt(3) + c(-6, 6))
}
}
