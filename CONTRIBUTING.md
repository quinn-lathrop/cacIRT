# Contributing to cacIRT

This is a spare-time, community-supported research project. There is no guaranteed response time or release schedule. Contributors and prospective maintainers are welcome; please start with an issue.

This is research software. Numerical behavior and reproducibility take
precedence over stylistic preferences.

## Changes

1. Open an issue with the R and cacIRT versions, item model, scaling constant,
   minimal synthetic example, observed and expected output, and a citation
   or independent reference calculation if relevant. Do not share private
   examinee data.
2. Work on a focused branch. For bug fixes, write a test that fails on the
   previous version, then make the smallest justified change. Keep
   formatting, scientific changes and documentation in separate commits.
3. Run `R CMD build .` and `R CMD check --as-cran --no-manual cacIRT_*.tar.gz`
   (select the newly built tarball if several exist). Run the standard tests
   with the built package; no extra R packages are required by the test suite.
4. Update NEWS for observable behavior changes. Explain numerical tolerances,
   compatibility effects and any remaining limitations in the pull request.
5. Maintain the original license, authorship and upstream attribution.

## Style and compatibility

- Base R, two-space indentation, `<-` assignment, spaces around operators,
  explicit braces, `TRUE`/`FALSE`, reasonably short lines and descriptive
  internal names. Prefer `seq_len()` to `1:n` only when the resulting
  edge-case behavior is deliberate and tested.
- Avoid unnecessary dependencies and optimization without measurements.
- Preserve public function names, argument order/default values, accepted
  inputs, return types, list names, dimensions, labels and rounding. Do not
  rename historic public dotted names for a style preference.
- Maintain explicit exports and imports. New helpers should not be exported
  by accident. Avoid adding new input restrictions to previously valid calls.
- Document equations, cut-score boundary conventions, item-model assumptions
  and why unusual numerical steps exist. Avoid altering formulas or probability
  clipping under a formatting-only change.
- R files and man help files are currently the authoritative sources; adoption
  of roxygen2 or pkgdown should be a separate, validated change.
- AI-assisted contributions must be reviewed against independent calculations,
  original publications and regression tests. Do not invent reference values
  or treat an AI-generated explanation as evidence.

### Formatting

Use [Air](https://posit-dev.github.io/air/) for consistent formatting:

```sh
air format R/
air format R/ --check
```

The initial format-only pass used Air 0.13.0. Update the formatter
deliberately rather than mixing tool-default changes with numerical changes.

## Releases

Maintainers can follow the [CRAN release checklist](docs/releasing.md).
