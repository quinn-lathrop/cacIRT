# cacIRT

[![CRAN version](https://www.r-pkg.org/badges/version/cacIRT)](https://CRAN.R-project.org/package=cacIRT)
[![R-CMD-check](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/quinn-lathrop/cacIRT/actions/workflows/R-CMD-check.yaml)
[![DOI](https://img.shields.io/badge/DOI-10.32614%2FCRAN.package.cacIRT-blue)](https://doi.org/10.32614/CRAN.package.cacIRT)

**Classification Accuracy and Consistency under Item Response Theory**

Estimate how accurately tests classify examinees and how consistently they would
classify them across equivalent assessments. cacIRT supports dichotomous and
polytomous items, including nonparametric methods.

## Installation

```r
install.packages("cacIRT")
```

For changes in the development version, see [NEWS](NEWS.md).

## Example

```r
library(cacIRT)

# 20 hypothetical 2PL items: discrimination, difficulty, guessing
ip <- cbind(rep(1, 20), seq(-2, 2, length.out = 20), rep(0, 20))
q <- normal.qu(41)

class.Lee(12, ip, quadrature = q, D = 1.7)$Marginal
class.Rud(0, ip, quadrature = q, D = 1.7)$Marginal
```

Lee's method uses a total-score cut point; Rudner's uses a latent ability (theta)
cut point. These estimate different quantities. Set `D` to the scaling constant
used to calibrate your items (see the corrections in [NEWS](NEWS.md)).

| Method | Functions |
|---|---|
| Lee (dichotomous) | `class.Lee()`, `Lee.P()`, `Lee.D()` |
| Rudner | `class.Rud()`, `Rud.P()`, `Rud.D()` |
| Lee (polytomous) | `Lee.poly.P()`, `Lee.poly.D()` |
| Nonparametric | `pnr()`, `Lee.pnr()` |

P methods average over a sample; D methods average over a distribution using
quadrature. The method suffix is distinct from the scaling constant `D`. See
`help(package = "cacIRT")` and the
[practical guide](https://doi.org/10.7275/43vm-p442) ([open PDF](https://files.eric.ed.gov/fulltext/EJ1076011.pdf)).

## Research and citation

Use `citation("cacIRT")` to cite the installed version and
[software article](https://doi.org/10.1177/0146621614536465).
Explore the [bibliography of research using or citing cacIRT](docs/literature.md).

## Contributing

I developed cacIRT during graduate school and maintain it in my spare time.
Contributions, research examples, and help with maintenance are welcome.

Report a problem or share your work through the
[issue tracker](https://github.com/quinn-lathrop/cacIRT/issues).
See [how to contribute](CONTRIBUTING.md).

## License

[GPL-2.0-or-later](LICENSE).
