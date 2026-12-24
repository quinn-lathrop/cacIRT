# Releasing cacIRT to CRAN

GitHub is the canonical development repository. CRAN remains the distribution
channel for the stable R package. This process is deliberately manual at the
publication step; GitHub Actions never submits packages or publishes releases.

## Before building

- [ ] Merge reviewed changes into `main`; require the five R-CMD-check jobs
  to succeed. Review any check notes.
- [ ] Update DESCRIPTION (version, date and maintainer contact), NEWS, help
  pages and citation metadata if appropriate. The version must be greater than
  the currently published CRAN version.
- [ ] For changes affecting calculated results, ask the reporter or another
  subject-matter reviewer to validate the release candidate. Confirm attribution.
- [ ] Check the current [CRAN package checks](https://cran.r-project.org/web/checks/check_results_cacIRT.html).
  Review reverse dependencies listed on the
  [CRAN package page](https://cran.r-project.org/package=cacIRT) and run
  reverse-dependency checks if applicable.
- [ ] Review [CRAN repository policy](https://cran.r-project.org/web/packages/policies.html).

## Build a release candidate

1. In GitHub, open **Actions → CRAN release candidate → Run workflow**.
   Select `main` and run the workflow. Only use a reviewed commit for submission.
2. Wait for the workflow to complete. It exports the exact checked-out Git
   commit, uses `R CMD build` and runs `R CMD check --as-cran` on the resulting
   source tarball, with incoming checks and PDF manual generation enabled.
   Errors and warnings prevent the candidate artifact from being produced.
   Notes are flagged and must be reviewed before submission.
3. Download the `cran-source-candidate` and `cran-check-logs` artifacts from
   the run summary. Unzip the candidate artifact; **submit only the inner
   `cacIRT_<version>.tar.gz` file**, not the GitHub artifact ZIP or GitHub's
   automatically generated repository archive.
4. Keep the tarball, `SHA256SUMS`, `COMMIT_SHA`, `CHECK_STATUS.txt` and check log
   together. Verify the checksum (e.g. `sha256sum -c SHA256SUMS` on Linux or
   `shasum -a 256 -c SHA256SUMS` on macOS).
5. Confirm the cross-platform R-CMD-check workflow also passed for the candidate
   commit. Optionally test the exact tarball on
   [win-builder](https://win-builder.r-project.org/) before submission.
   Do not submit until any remaining notes are understood and documented.

## Submit

1. Using the registered maintainer email in DESCRIPTION, open
   [CRAN's submission form](https://cran.r-project.org/submit.html).
2. Upload the exact validated source tarball. Include a concise comment about
   changes, check environments/results, any notes, reverse dependencies and
   maintainer/license changes (if any). For 1.5, describe the two numerical
   corrections and their intentional effects; the existing license is unchanged.
3. Confirm the submission via the email CRAN sends to the maintainer.
   Monitor [incoming submissions](https://cran.r-project.org/incoming/) and
   respond to CRAN feedback. Do not submit another version while one is pending.
4. If changes are requested, make a focused PR, re-run checks/build from the
   corrected commit, and submit the revised tarball with an explanation.

## After CRAN acceptance

- Verify the version on the [CRAN package page](https://cran.r-project.org/package=cacIRT).
- Create a GitHub release with tag `v<version>` pointing to the exact accepted
  commit recorded in `COMMIT_SHA` (not necessarily the then-current branch tip).
  Copy the relevant NEWS entry into the release notes and attach the validated
  tarball and SHA256 checksum. Keep the old release tags immutable.
- Notify the bug reporter and other interested contributors.
- Optionally open a small follow-up PR to bump to a development version.

No GitHub commit, tag or release by itself changes the package on CRAN.
