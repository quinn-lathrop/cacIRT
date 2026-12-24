library(cacIRT)

ip <- cbind(1, seq(-2, 2, length.out = 20), 0)
ip_scaled <- ip
ip_scaled[, 1] <- ip_scaled[, 1] / 1.7
q <- normal.qu(41)
for (cuts in list(0, c(-1, 0, 1))) {
  got <- class.Rud(cuts, ip, quadrature = q, D = 1)
  expected <- Rud.D(cuts, q, SEM(ip, q[[1]], D = 1))
  stopifnot(isTRUE(all.equal(got, expected, tolerance = 1e-10)))
  stopifnot(isTRUE(all.equal(got, class.Rud(cuts, ip_scaled, quadrature = q),
                             tolerance = 1e-10)))
}
