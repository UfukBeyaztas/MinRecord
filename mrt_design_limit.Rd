\name{mrt_design_limit}
\alias{mrt_design_limit}
\title{Acquisition scale and limiting constant of a polynomial design}
\description{
Returns the predicted acquisition scale \eqn{h_N} and the limit of \eqn{\tau^\star/h_N} for the slope, curvature and adjacent designs.
}
\usage{
mrt_design_limit(design)
}
\arguments{
\item{design}{design created by \code{mrt_design}.}
}
\details{
The scale is \eqn{(\sigma^2/N)^{1/3}} for slope, \eqn{(\sigma^2/N)^{1/5}} for curvature and \eqn{(\sigma^2/N)^{1/2}} for the two adjacent designs, and the constant is the one given by \code{mrt_duration_limit}. Other designs return missing values.
}
\value{
A named vector with elements \code{scale} and \code{limit}.
}
\examples{
\dontrun{
sapply(c("finite_slope", "finite_curvature", "adjacent_plus", "adjacent_minus"),
       function(s) mrt_design_limit(mrt_design(s, N = 4096, keep_covariance = FALSE)))
}
}
