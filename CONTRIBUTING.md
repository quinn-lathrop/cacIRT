# Contributing

Bug reports, examples, tests and fixes are welcome. I maintain cacIRT in my
spare time.

- Open an [issue](https://github.com/quinn-lathrop/cacIRT/issues) with a small
  reproducible example, R and package versions, expected and actual results,
  and relevant references. Use synthetic or public data, not examinee records.
- Submit a focused pull request. For numerical changes, include a regression
  test and a mathematical reference or independent calculation. Preserve public
  function signatures, defaults and output structures unless a breaking change
  has been agreed upon.
- Use base R and two-space indentation; avoid unnecessary dependencies.
  Format R code with [Air](https://posit-dev.github.io/air/) (`air format R/`).
- Update help pages and [NEWS](NEWS.md) for user-facing changes.

## Checks

```sh
R CMD build .
R CMD check --as-cran --no-manual cacIRT_1.5.tar.gz
```

Use the newly built tarball for your package version. The base R tests run
during package checks. Address errors and warnings, and review any notes.
Compatibility fixtures come from the [CRAN 1.4 source](https://cran.r-project.org/src/contrib/Archive/cacIRT/cacIRT_1.4.tar.gz)
(SHA-256: `063ec4a43b474a724b8493103b9e05417f73407baa4f4cb715d223857534b290`);
do not regenerate them from development code.

For maintainers: [release checklist](docs/releasing.md).
