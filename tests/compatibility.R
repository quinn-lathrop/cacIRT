library(cacIRT)
source(file.path("fixtures", "compatibility-cases.R"), local = TRUE)
expected <- dget(file.path("fixtures", "cran-1.4-baseline.R"))
actual <- compatibility_cases()

# Export order and the ordering of the named signature list are not part
# of the public API. Radix sorting is independent of LC_COLLATE.
canonicalize_api <- function(x) {
  x$exports <- sort(x$exports, method = "radix")
  x$formal_arguments <- x$formal_arguments[
    sort(names(x$formal_arguments), method = "radix")
  ]
  x
}
expected <- canonicalize_api(expected)
actual <- canonicalize_api(actual)

for (name in names(expected)) {
  result <- all.equal(actual[[name]], expected[[name]], tolerance = 1e-8)
  if (!isTRUE(result)) stop(name, ": ", paste(result, collapse = "; "))
}
