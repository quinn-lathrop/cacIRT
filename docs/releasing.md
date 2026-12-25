# Releasing to CRAN

## Prepare

- Merge reviewed changes; require all five R-CMD-check jobs to pass and review notes.
- Update DESCRIPTION, NEWS and help/citation metadata as needed. Use a version
  newer than the one on [CRAN](https://cran.r-project.org/package=cacIRT).
- Validate numerical fixes with a subject-matter reviewer, confirm attribution,
  and review [CRAN checks](https://cran.r-project.org/web/checks/check_results_cacIRT.html),
  reverse dependencies and [CRAN policy](https://cran.r-project.org/web/packages/policies.html).

## Build and check

1. Run **Actions → CRAN release candidate → Run workflow** on the reviewed
   `main` commit. It builds the source and runs the full `R CMD check --as-cran`,
   including incoming checks and the PDF manual.
2. Download the `cran-source-candidate` and `cran-check-logs` artifacts.
   Keep the tarball, `SHA256SUMS`, `COMMIT_SHA`, `CHECK_STATUS.txt` and log.
3. Verify the checksum and cross-platform checks for that commit:
   `sha256sum -c SHA256SUMS` (Linux) or `shasum -a 256 -c SHA256SUMS`
   (macOS). Resolve errors/warnings and review all notes.
   [win-builder](https://win-builder.r-project.org/) is optional.

## Submit and publish

1. Submit only the validated `cacIRT_<version>.tar.gz` (not the artifact ZIP)
   through [CRAN's submission form](https://cran.r-project.org/submit.html)
   using the maintainer email. Summarize changes, checks, notes and any
   reverse-dependency, maintainer or license changes.
2. Confirm CRAN's email; monitor [incoming submissions](https://cran.r-project.org/incoming/).
   If changes are requested, rebuild and check a new candidate.
3. After CRAN acceptance, verify the published version and create a GitHub
   release tagged `v<version>` at the accepted `COMMIT_SHA`. Use NEWS for the
   release notes; attach the validated tarball and checksum. Notify contributors.

Submission and GitHub release publication are manual; Actions only builds
and checks the candidate.
