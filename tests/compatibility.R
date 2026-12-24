library(cacIRT)
source(file.path("fixtures", "compatibility-cases.R"), local = TRUE)
expected <- dget(file.path("fixtures", "cran-1.4-baseline.R"))
actual <- compatibility_cases()
for (name in names(expected)) {
  result <- all.equal(actual[[name]], expected[[name]], tolerance = 1e-8)
  if (!isTRUE(result)) stop(name, ": ", paste(result, collapse = "; "))
}
