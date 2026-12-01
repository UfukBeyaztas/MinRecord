\name{mrt_calibrated_duration}
\alias{mrt_calibrated_duration}
\title{Recording duration under known calibration}
\description{
Selects durations for a linear or quadratic Gaussian response from complete records, using one confidence ball for the response moments that covers every prefix at once.
}
\usage{
mrt_calibrated_duration(data, calibration, requests = mrt_requests(0.10),
                        alpha = 0.05, coefficient_floor = 0.01, basis = NULL)
}
\arguments{
\item{data}{complete records with a constant baseline and a continuous response.}
\item{calibration}{object returned by \code{mrt_calibration} on the same grid.}
\item{requests}{requests created by \code{mrt_requests}.}
\item{alpha}{family error level in \eqn{(0,1/2)}.}
\item{coefficient_floor}{positive floor \eqn{s_c} for the coordinate standard deviations.}
\item{basis}{optional orthonormal matrix that rotates the default coordinate basis.}
}
\details{
The full-record conditional mean is \eqn{\mu_m=a+c^{T}U+U^{T}BU-\mathrm{tr}(B)}. The moments \eqn{T_i=(Y_iU_i,\,Y_i(U_iU_i^{T}-I)/2)} have mean \eqn{w=(c,B)}, and in the inner product \eqn{c^{T}v+2\mathrm{tr}(BA)},
\deqn{V_j=\langle w,\mathcal P_{Q_j}w\rangle,\qquad G_*=\|w\|^2,\qquad \mathcal P_Q(c,B)=(Qc,QBQ).}{V_j = <w, P_Qj w>, G = ||w||^2, P_Q(c, B) = (Qc, QBQ).}
Every contrast is a quadratic form \eqn{\langle w,\mathcal Lw\rangle} with a self-adjoint contraction \eqn{\mathcal L}. On the ball \eqn{\|w-\widehat w\|\le r_n}, with \eqn{r_n=\Phi^{-1}(1-\alpha/(2D))\{\sum_l\max(s_c^2,\widehat v_l)/n\}^{1/2}}, the bound \eqn{\langle\widehat w,\mathcal L\widehat w\rangle+2r_n\|\mathcal L\widehat w\|+r_n^2} holds for all stages and tolerances, even when every reading is a candidate time. The gain bound is \eqn{\max(0,\|\widehat w\|-r_n)^2}.
}
\value{
A list with the estimated \code{gains} and full-record \code{gain}, the gain lower bound \code{gain_lower}, matrices \code{estimate} and \code{upper} of contrast estimates and bounds (one row per nonterminal stage, one column per request), the \code{decisions}, the fitted \code{coefficients} (\code{a}, \code{c}, \code{B}), the moment \code{coordinates}, the ball \code{radius}, the coordinate variances and the \code{calibration}.
}
\examples{
\dontrun{
set.seed(3)
design <- mrt_design("finite_slope")
setup <- mrt_simulation_setup(design, "fixed")
training <- mrt_generate(900, design)
calibration <- mrt_calibration(design$F, design$grid, design$sigma, setup$times)
fit <- mrt_calibrated_duration(training, calibration, setup$requests)
fit$decisions
truth <- mrt_calibrated_truth(design, calibration)
mrt_population_durations(truth$risks, setup$times, setup$requests)$times
}
}
