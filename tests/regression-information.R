library(cacIRT)

# Independent 3PL oracle: I(theta) = P'(theta)^2 / [P(theta)(1-P(theta))].
# A centered finite difference checks the analytic derivative without
# copying the information function's implementation.
ip <- cbind(c(.7, 1, 1.5), c(-1, 0, 1), c(0, .2, .35))
theta <- seq(-2, 2, length.out = 9)
h <- 1e-5
for (D in c(1, 1.7)) {
  p <- irf(ip, theta, D)$f
  p_prime <- (irf(ip, theta + h, D)$f - irf(ip, theta - h, D)$f) / (2 * h)
  expected <- p_prime^2 / (p * (1 - p))
  actual <- iif(ip, theta, D)$f
  stopifnot(isTRUE(all.equal(actual, expected, tolerance = 1e-7)))
  stopifnot(isTRUE(all.equal(tif(ip, theta, D)$f, rowSums(expected),
                             tolerance = 1e-7)))
  stopifnot(isTRUE(all.equal(SEM(ip, theta, D), sqrt(1 / rowSums(expected)),
                             tolerance = 1e-7)))
  q <- list(theta, rep(1 / length(theta), length(theta)))
  stopifnot(isTRUE(all.equal(
    class.Rud(c(-.5, .5), ip, quadrature = q, D = D),
    Rud.D(c(-.5, .5), q, sqrt(1 / rowSums(expected))), tolerance = 1e-7
  )))
}
