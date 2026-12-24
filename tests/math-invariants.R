library(cacIRT)
equal <- function(a, b) {
  stopifnot(isTRUE(all.equal(unname(a), unname(b), tolerance = 1e-10)))
}
# Exhaustively enumerate small tests, independently of the recursion.
theta <- c(-1, .2, 1)
ip <- cbind(c(.8, 1.2, 1.4), c(-1, 0, 1), c(.1, .2, .25))
D <- 1
probs <- sapply(seq_len(nrow(ip)), function(j) {
  ip[j, 3] + (1 - ip[j, 3]) * plogis(D * ip[j, 1] * (theta - ip[j, 2]))
})
patterns <- as.matrix(expand.grid(rep(list(0:1), nrow(ip))))
score <- rowSums(patterns)
expected <- t(vapply(seq_along(theta), function(i) {
  mass <- apply(patterns, 1, function(x) {
    prod(ifelse(x == 1, probs[i, ], 1 - probs[i, ]))
  })
  vapply(0:nrow(ip), function(k) sum(mass[score == k]), numeric(1))
}, numeric(nrow(ip) + 1)))
equal(recursive.raw(ip, theta, D), expected)
equal(rowSums(expected), rep(1, length(theta)))
stopifnot(all(expected >= 0))

# Independently verify Lee P and D accuracy/consistency at a fractional cut.
cut <- 1.6
p_upper <- rowSums(expected[, (0:nrow(ip)) >= cut, drop = FALSE])
acc <- ifelse(rowSums(probs) >= cut, p_upper, 1 - p_upper)
con <- p_upper^2 + (1 - p_upper)^2
q <- list(theta, c(.2, .5, .3))
lee_p <- Lee.P(cut, ip, theta, D)
lee_d <- Lee.D(cut, ip, q, D)
equal(as.numeric(lee_p$Conditional$Accuracy), acc)
equal(as.numeric(lee_p$Conditional$Consistency), con)
equal(as.numeric(lee_p$Marginal), c(mean(acc), mean(con)))
equal(as.numeric(lee_d$Marginal), c(weighted.mean(acc, q[[2]]),
                                    weighted.mean(con, q[[2]])))

# Polytomous convolution with two three-category items.
p <- array(c(.2, .3, .4, .4, .4, .3, .4, .3, .3,
             .3, .2, .1, .4, .5, .5, .3, .3, .4), dim = c(3, 3, 2))
patterns <- as.matrix(expand.grid(0:2, 0:2))
score <- rowSums(patterns)
expected <- t(vapply(1:3, function(i) {
  mass <- p[i, patterns[, 1] + 1, 1] * p[i, patterns[, 2] + 1, 2]
  vapply(0:4, function(k) sum(mass[score == k]), numeric(1))
}, numeric(5)))
equal(gen.rec.raw(p, theta), expected)
equal(rowSums(expected), rep(1, 3))

# Simulation and quadrature shape/range invariants.
set.seed(121)
simulated <- sim(ip, theta, D)
stopifnot(identical(dim(simulated), c(3L, 3L)),
          all(simulated %in% 0:1))
q <- normal.qu(21, mu = 1, sigma = 2)
equal(sum(q[[2]]), 1)
stopifnot(length(q[[1]]) == 21, all(q[[2]] >= 0))
