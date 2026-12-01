\name{mrt_generate}
\alias{mrt_generate}
\title{Generate records from a simulation design}
\description{
Draws independent units from a design created by \code{mrt_design}.
}
\usage{
mrt_generate(n, design)
}
\arguments{
\item{n}{number of units.}
\item{design}{design created by \code{mrt_design}.}
}
\details{
The latent curve is drawn as \eqn{X=\mathrm{root}\,\xi} with standard normal \eqn{\xi}, independent measurement errors are added, and the response is drawn from the design's link given the index \eqn{L}. Training, validation and test samples are obtained by separate calls.
}
\value{
Records in the format of \code{mrt_data}.
}
\examples{
\dontrun{
set.seed(1)
design <- mrt_design("fourier_linear")
training <- mrt_generate(900, design)
dim(training$x)
summary(training$y)
}
}
