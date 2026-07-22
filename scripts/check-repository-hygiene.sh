#!/usr/bin/env bash
set -euo pipefail

required_paths=(
  README.md CHANGELOG.md CONTRIBUTING.md CODE_OF_CONDUCT.md LICENSE AGENTS.md ROADMAP.md
  data/manifest.yaml data/shared data/languages/nb data/languages/nn data/languages/en
  docs/repository.md docs/dataset-policy.md docs/review-process.md docs/licensing.md
  docs/releases.md docs/contributor-guide.md .github/workflows/ci.yml
)

failed=0
for path in "${required_paths[@]}"; do
  if [[ ! -e "$path" ]]; then
    echo "missing required path: $path" >&2
    failed=1
  fi
done

while IFS= read -r -d '' file; do
  if ! iconv -f UTF-8 -t UTF-8 "$file" >/dev/null; then
    echo "not valid UTF-8: $file" >&2
    failed=1
  fi
  if LC_ALL=C grep -q $'\r' "$file"; then
    echo "contains CR/CRLF line endings: $file" >&2
    failed=1
  fi
done < <(find . -type f \
  -not -path './.git/*' \
  -not -path './.agents/*' \
  -not -path './.codex/*' \
  -print0)

if (( failed != 0 )); then
  exit 1
fi

echo "Repository structure, UTF-8, and LF checks passed."
