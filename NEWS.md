# cacIRT 1.5

## Corrections

- Pass the logistic scaling constant `D` to the score distribution recursion in
  `Lee.D()` and `Lee.P()`, and to `SEM()` in the quadrature path of
  `class.Rud()`. Non-default scaling now applies consistently throughout
  the calculation.
- Correct the 3PL item-information denominator from `1 - g^2` to
  `(1 - g)^2`, where `g` is the guessing parameter. This affects
  `iif()`, `tif()`, `SEM()`, and Rudner estimates when information is
  calculated internally for items with nonzero guessing.

## Compatibility

All 19 exported functions, signatures, defaults, and existing output structures
are retained. Corrected results may differ from 1.4 for the affected paths above.
In particular, researchers using non-default `D` or information-based
3PL classification should rerun their analyses with this version. Results from
unaffected paths are checked against the exact CRAN 1.4 implementation.

## Maintenance

- Add deterministic regression, known-answer and mathematical-invariant tests.
- Add package citation metadata, repository links, practical documentation,
  and a literature index. Fix stale help metadata and the SEM help example.
- Use explicit namespace exports and imports, preserving the public API.
- Add cross-platform continuous integration.
