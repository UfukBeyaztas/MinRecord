\name{MinRecord-package}
\alias{MinRecord-package}
\alias{MinRecord}
\docType{package}
\title{Minimum Recording Times for Prediction from Functional Data}
\description{
Tools for deciding how long a functional predictor has to be recorded. Readings are taken on a grid \eqn{g_1<\cdots<g_G=T} and decisions are made at reporting times \eqn{t_1<\cdots<t_m=T}. Let \eqn{R_j} be the squared-error risk of the conditional mean of the response given the baseline covariates and the readings up to \eqn{t_j}, with \eqn{R_0} the covariate-only risk. The gain \eqn{V_j=R_0-R_j} is nondecreasing and \eqn{G_*=V_m} is the full-record gain.

For a tolerance \eqn{0<\delta<1}, the relative duration is the first \eqn{t_j} with \eqn{C_j(\delta)=R_j-(1-\delta)R_m-\delta R_0\le 0}, that is, the first time at which at most a fraction \eqn{\delta} of the full-record gain is lost. The absolute duration uses \eqn{A_j(\eta)=R_j-R_m-\eta} instead. Every procedure in the package computes upper bounds \eqn{U_j} that hold simultaneously over all candidate times and returns the first \eqn{t_j<T} with \eqn{U_j\le0}, or the full record when there is none. A relative report also requires a positive lower bound for \eqn{G_*}.

Four sources of bounds are provided: cross-fitted prefix regressions with a guarded Gaussian quantile (\code{mrt_fit_prefixes}, \code{mrt_bound_risks}); a known Gaussian calibration of the recording (\code{mrt_calibration}, \code{mrt_calibrated_duration}); a finite-sample certificate on a Gaussian reporting grid (\code{mrt_gaussian_duration}); and Hoeffding or empirical Bernstein bounds for fixed binary prediction rules evaluated on independent validation data (\code{mrt_validate_duration}). The functions \code{mrt_duration_limit} and \code{mrt_gap_constants} evaluate the short-time limits and the interior-gap loss, and \code{mrt_design} with \code{mrt_generate} reproduces all simulation designs of the paper.
}
\author{
Ufuk Beyaztas

Maintainer: Ufuk Beyaztas <ufuk.beyaztas@marmara.edu.tr>
}
\keyword{package}
