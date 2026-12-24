#!/usr/bin/env bash
# Build the exact committed source and check the resulting CRAN tarball.
# Usage: bash .github/scripts/build-cran.sh <repository> <new output directory>
set -euo pipefail

repo=$(cd "${1:?Specify the repository directory}" && pwd)
mkdir -p "${2:?Specify a new output directory outside the repository}"
out=$(cd "$2" && pwd)
case "$out/" in
  "$repo/"*) echo "Output directory must be outside the repository." >&2; exit 1 ;;
esac
if [[ -n "$(ls -A "$out")" ]]; then
  echo "Output directory must be empty." >&2
  exit 1
fi

# Archive HEAD rather than building a working tree with incidental files.
commit=$(git -C "$repo" rev-parse HEAD)
mkdir "$out/source"
git -C "$repo" archive "$commit" | tar -xf - -C "$out/source"
package=$(R --vanilla --slave -e 'cat(read.dcf(commandArgs(TRUE)[1], fields = "Package")[1, 1])' --args "$out/source/DESCRIPTION")
version=$(R --vanilla --slave -e 'cat(read.dcf(commandArgs(TRUE)[1], fields = "Version")[1, 1])' --args "$out/source/DESCRIPTION")
if [[ "$package" != cacIRT || ! "$version" =~ ^[0-9]+([.-][0-9]+)+$ ]]; then
  echo "Unexpected package name or version: $package $version" >&2
  exit 1
fi

cd "$out"
tarball="${package}_${version}.tar.gz"
R CMD build source
test -f "$tarball"
printf '%s\n' "$commit" > COMMIT_SHA
sha256sum "$tarball" > SHA256SUMS

# Check the exact archive that will be submitted, including the PDF manual.
R CMD check --as-cran "$tarball"
status=$(grep '^Status:' "${package}.Rcheck/00check.log" | tail -n 1)
printf '%s\n' "$status" | tee CHECK_STATUS.txt
if [[ "$status" == "Status: OK" ]]; then
  echo "Package check passed."
elif [[ "$status" =~ ^Status:\ [0-9]+\ NOTES?$ ]]; then
  echo "::warning::Package check returned notes. Review every note before CRAN submission."
else
  echo "Package check did not pass: $status" >&2
  exit 1
fi
