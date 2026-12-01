\name{mrt_adjacent_profile}
\alias{mrt_adjacent_profile}
\title{Rescaled gain profile at an adjacent boundary}
\description{
Evaluates the limiting profile \eqn{G_r(z)} of the rescaled gain near a boundary between two Taylor directions.
}
\usage{
mrt_adjacent_profile(z, geometry, r)
}
\arguments{
\item{z}{positive values of the rescaled time \eqn{t/(\sigma^2\Delta)^{1/(2r+2)}}.}
\item{geometry}{object returned by \code{mrt_taylor_geometry}.}
\item{r}{order of the earlier direction.}
}
\details{
With \eqn{\bar h_r=(\sigma^2\Delta)^{1/(2r+2)}}, the variance of the conditional mean of the index satisfies \eqn{\{q_\Delta(z\bar h_r)-B_r\}/\bar h_r\to G_r(z)}, where
\deqn{G_r(z)=C_rz^{2r+3}+2D_rz-A_rz^{-(2r+1)}.}{G(z) = C z^(2r + 3) + 2 D z - A z^(-(2r + 1)).}
The derivative of \eqn{G_r} is a perfect square, so \eqn{G_r} increases strictly from \eqn{-\infty} to \eqn{\infty}. A tolerance drifting with the grid so that the threshold sits \eqn{\lambda\bar h_r} above \eqn{B_r} gives the limiting duration \eqn{G_r^{-1}(\lambda)} on this scale.
}
\value{
A numeric vector of profile values.
}
\examples{
\dontrun{
z <- seq(0.25, 5, by = 0.25)
plus <- mrt_taylor_geometry(diag(2), c(1, 1) / sqrt(2))
minus <- mrt_taylor_geometry(diag(2), c(1, -1) / sqrt(2))
round(cbind(z, plus = mrt_adjacent_profile(z, plus, 0),
            minus = mrt_adjacent_profile(z, minus, 0)), 3)
}
}
