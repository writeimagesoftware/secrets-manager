#!/usr/bin/env bash
# Usage: bash setup.sh my-project
set -euo pipefail
export NAME="${1:?Usage: bash setup.sh <project-name>}"

git ls-files -z | while IFS= read -r -d '' file; do
  [[ "$file" == "setup.sh" ]] && continue

  # replace inside text files
  if grep -Iq "__PROJECT_NAME__" "$file"; then
    perl -pi -e 's/__PROJECT_NAME__/$ENV{NAME}/g' "$file"
  fi

  # rename files and folders
  new="${file//__PROJECT_NAME__/$NAME}"
  if [[ "$new" != "$file" ]]; then
    mkdir -p "$(dirname "$new")"
    git mv "$file" "$new"
  fi
done
