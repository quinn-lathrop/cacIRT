# cacIRT

**Classification Accuracy and Consistency under Item Response Theory**

[![CRAN version](https://www.r-pkg.org/badges/version/cacIRT)](https://CRAN.R-project.org/package=cacIRT)
[![R-CMD-check](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml)
[![DOI](https://img.shields.io/badge/DOI-10.32614%2FCRAN.package.cacIRT-blue)](https://doi.org/10.32614/CRAN.package.cacIRT)

`cacIRT` estimates the accuracy and consistency of classifications based on test
scores or underlying ability estimates, with methods for dichotomous and
polytomous item responses. Classification accuracy (CA) concerns agreement
with a true classification; classification consistency (CC) concerns
agreement across independent equivalent assessments. The choice of method,
cut-score scale, item model, and marginalization matters.

## Installation

Install the published CRAN version:

```r
install.packages("cacIRT")
```

The repository contains development work. Check [NEWS](NEWS.md) for changes.
Version 1.5 corrects two issues affecting some analyses in version 1.4. It is
not a CRAN release until accepted and listed on CRAN.

## Quick start

Compare two approaches using hypothetical 2PL item parameters (columns are
discrimination, difficulty and guessing). For a 1PL or 2PL model, keep
the guessing column and set it to zero. Set `D` to the logistic scaling
constant used during item calibration.

```r
library(cacIRT)

ip <- cbind(
  discrimination = rep(1, 20),
  difficulty = seq(-2, 2, length.out = 20),
  guessing = rep(0, 20)
)
q <- normal.qu(41)

# Lee's method: cut score on the total-score scale.
lee <- class.Lee(12, ip, quadrature = q, D = 1)
lee$Marginal
head(lee$Conditional$Accuracy)

# Rudner's method: cut score on the latent ability (theta) scale.
rud <- class.Rud(0, ip, quadrature = q, D = 1)
rud$Marginal
```

These are not interchangeable cut scores or estimands. To obtain the
expected total score at a latent cut point, sum the item probabilities:
`sum(irf(ip, 0, D = 1)$f)`. Use the method consistent with how the
actual classification decision is made. Read the
[practical guide](https://files.eric.ed.gov/fulltext/EJ1076011.pdf) for
discussion of design and interpretation.

## Which function should I use?

| Method | Cut-score scale | Main functions |
|---|---|---|
| Lee, dichotomous IRT | Total score | `class.Lee()`, `Lee.P()`, `Lee.D()` |
| Rudner | Latent ability | `class.Rud()`, `Rud.P()`, `Rud.D()` |
| Lee, polytomous IRT | Total score | `Lee.poly.P()`, `Lee.poly.D()`, `gen.rec.raw()` |
| Nonparametric | Total score | `pnr()`, `Lee.pnr()` |
| Supporting IRT functions | Varies | `irf()`, `iif()`, `tif()`, `SEM()`, `MLE()`, `normal.qu()`, `sim()`, `recursive.raw()` |

The **P** method computes sample-based marginal indices; the **D** method
uses quadrature points and weights to average over a distribution. The
argument `D` in IRT functions is a separate logistic scaling constant,
not a choice of marginalization method. Most classification functions
also return conditional estimates and support multiple cut scores.
See `help(package = "cacIRT")` and individual function help for details.

## Research and citation

Use `citation("cacIRT")` for the package version and software article.

- Lathrop, Q. N. (2014). [R Package cacIRT: Estimation of Classification
  Accuracy and Consistency Under Item Response Theory](https://doi.org/10.1177/0146621614536465).
  *Applied Psychological Measurement*, 38(7), 581–582.
- Lathrop, Q. N. (2015). [Practical Issues in Estimating Classification
  Accuracy and Consistency with R Package cacIRT](https://files.eric.ed.gov/fulltext/EJ1076011.pdf).
  *Practical Assessment, Research & Evaluation*, 20(18).
- Lathrop, Q. N., & Cheng, Y. (2014). [A Nonparametric Approach to
  Estimate Classification Accuracy and Consistency](https://doi.org/10.1111/jedm.12048).
  *Journal of Educational Measurement*, 51(3), 318–334.

See [research using or referencing cacIRT](docs/literature.md) for
published applications and an expandable citation inventory.

## Contributing

Reports with minimal reproducible examples are especially useful for numerical
software. See [CONTRIBUTING](CONTRIBUTING.md) and the [maintenance plan](docs/modernization-plan.md).
The package is distributed under GPL (>= 2), as specified in DESCRIPTION.
