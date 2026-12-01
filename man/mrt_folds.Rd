\name{mrt_folds}
\alias{mrt_folds}
\title{Random fold labels for cross-fitting}
\description{
Assigns \code{n} units at random to \code{k} folds of nearly equal size.
}
\usage{
mrt_folds(n, k = 5)
}
\arguments{
\item{n}{number of units.}
\item{k}{number of folds, between 2 and \code{n}.}
}
\details{
The same partition is used at every reporting time, which keeps the cross-fitted risk contrasts comparable across stages.
}
\value{
An integer vector of fold labels.
}
\examples{
\dontrun{
set.seed(1)
folds <- mrt_folds(900, 5)
table(folds)
}
}
