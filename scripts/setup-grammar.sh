#!/usr/bin/env bash
# Bootstrap grammars/rugo/ from the vendored tree-sitter-rugo/ source tree.
#
# Zed's extension build process expects grammar sources to live in
# grammars/<grammar_name>/ as a git clone whose origin URL matches the
# `repository` field declared in extension.toml. We vendor the grammar
# source under tree-sitter-rugo/ (tracked by the outer repo) and use this
# script to materialise a self-contained git repo at grammars/rugo/ with
# a deterministic commit so Zed's `git checkout <rev>` succeeds against
# the `rev` recorded in extension.toml.
#
# Re-run this script whenever you change anything under tree-sitter-rugo/.
# The resulting commit SHA must match `[grammars.rugo].rev` in
# extension.toml. The script prints the SHA at the end — copy it into
# extension.toml if it differs.

set -euo pipefail

cd "$(dirname "$0")/.."

REPO_ROOT="$PWD"
SRC_DIR="$REPO_ROOT/tree-sitter-rugo"
DST_DIR="$REPO_ROOT/grammars/rugo"
PLACEHOLDER_REMOTE="file:///rugo-local-grammar"

if [ ! -d "$SRC_DIR" ]; then
    echo "error: $SRC_DIR not found" >&2
    exit 1
fi

rm -rf "$DST_DIR"
mkdir -p "$(dirname "$DST_DIR")"
cp -R "$SRC_DIR" "$DST_DIR"

cd "$DST_DIR"

# Deterministic identity + date so the commit SHA is reproducible.
export GIT_AUTHOR_NAME="rugo"
export GIT_AUTHOR_EMAIL="rugo@local"
export GIT_COMMITTER_NAME="rugo"
export GIT_COMMITTER_EMAIL="rugo@local"
export GIT_AUTHOR_DATE="2026-01-01T00:00:00Z"
export GIT_COMMITTER_DATE="2026-01-01T00:00:00Z"

# Use a clean local git config so global insteadOf/etc. do not interfere with
# the URL Zed will later verify via `git remote get-url origin`.
export GIT_CONFIG_GLOBAL=/dev/null

git init -q -b main
git add -A
git commit -q -m "tree-sitter-rugo: vendored grammar"
git remote add origin "$PLACEHOLDER_REMOTE"

SHA=$(git rev-parse HEAD)
printf '\ngrammars/rugo bootstrapped.\n'
printf '  origin = %s\n' "$PLACEHOLDER_REMOTE"
printf '  rev    = %s\n' "$SHA"
printf '\nEnsure extension.toml has:\n'
printf '  [grammars.rugo]\n'
printf '  repository = "%s"\n' "$PLACEHOLDER_REMOTE"
printf '  rev = "%s"\n' "$SHA"
