mrt_gaussian_gain <- function(x, link) {
  switch(link, linear = x, quadratic = 2 * x^2,
         probit = asin(pmin(1, pmax(0, x))) / (2 * pi))
}
