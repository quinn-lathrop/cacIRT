# Deterministic cases chosen to exercise existing v1.4 behavior outside
# the intentional fixes. This function is used for both baseline generation
# and the compatibility test; the expected values are frozen separately.
compatibility_cases <- function() {
  ip <- cbind(c(.8, 1, 1.2, 1.5), c(-1, -.2, .5, 1.2), 0)
  theta <- c(-1.3, -.4, .2, 1.1)
  q <- list(theta, c(.1, .2, .3, .4))
  resp <- as.matrix(expand.grid(rep(list(0:1), 4)))
  p <- array(NA_real_, dim = c(length(theta), 3, 3))
  for (j in 1:3) {
    p[, 1, j] <- c(.65, .45, .25, .15) - .03 * j
    p[, 3, j] <- c(.10, .20, .35, .55) + .03 * j
    p[, 2, j] <- 1 - p[, 1, j] - p[, 3, j]
  }
  np <- pnr(resp, bw.g = 1)
  exports <- sort(getNamespaceExports("cacIRT"))
  list(
    exports = exports,
    formal_arguments = setNames(lapply(exports, function(x) {
      paste(deparse(formals(getExportedValue("cacIRT", x))), collapse = "\n")
    }), exports),
    quadrature = normal.qu(11, mu = .4, sigma = 1.2),
    irf = irf(ip, theta),
    iif_2pl = iif(ip, theta),
    tif_2pl = tif(ip, theta),
    sem_2pl = SEM(ip, theta),
    mle = MLE(resp, ip),
    score_distribution = recursive.raw(ip, theta),
    lee_p = class.Lee(c(1.5, 2.5), ip, ability = theta),
    lee_d = class.Lee(c(1.5, 2.5), ip, quadrature = q),
    lee_rdm = class.Lee(2, ip, rdm = resp),
    rud_p = class.Rud(c(-.5, .5), ip, ability = theta, se = SEM(ip, theta)),
    rud_d = class.Rud(c(-.5, .5), ip, quadrature = q),
    rud_rdm = class.Rud(0, ip, rdm = resp),
    poly_distribution = gen.rec.raw(p, theta),
    poly_p = Lee.poly.P(c(2, 4), p, theta),
    poly_d = Lee.poly.D(c(2, 4), p, q),
    pnr = np,
    lee_pnr = Lee.pnr(c(1, 3), np)
  )
}
