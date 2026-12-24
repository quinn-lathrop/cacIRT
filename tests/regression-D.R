library(cacIRT)

# Scaling invariance: changing D and inversely scaling discriminations
# must not change either probabilities or the classification summaries.
ip <- cbind(1, seq(-2, 2, length.out = 20), 0)
ip_scaled <- ip
ip_scaled[, 1] <- ip_scaled[, 1] / 1.7
q <- normal.qu(41)
theta <- seq(-2, 2, length.out = 17)
resp <- rbind(rep(0:1, 10), rep(1:0, 10), rep(1, 20), rep(0, 20))
equal <- function(a, b) {
  stopifnot(isTRUE(all.equal(a, b, tolerance = 1e-10)))
}

# Direct and wrapper calls, for one and multiple cut scores.
for (cuts in list(12, c(5, 12, 16))) {
  equal(Lee.D(cuts, ip, q, D = 1), Lee.D(cuts, ip_scaled, q))
  equal(Lee.P(cuts, ip, theta, D = 1), Lee.P(cuts, ip_scaled, theta))
  equal(class.Lee(cuts, ip, quadrature = q, D = 1),
        class.Lee(cuts, ip_scaled, quadrature = q))
  equal(class.Lee(cuts, ip, ability = theta, D = 1),
        class.Lee(cuts, ip_scaled, ability = theta))
  equal(class.Lee(cuts, ip, rdm = resp, D = 1),
        class.Lee(cuts, ip_scaled, rdm = resp))
}
