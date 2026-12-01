#!/usr/bin/env bash
# Build upload-ready zips of the skill for apps that install skills from a file.
#
#   dist/validate-business-idea-claude-ai.zip  for claude.ai / the Claude app
#                                               (description shortened to the 200-character limit)
#   dist/validate-business-idea.zip            for ChatGPT and anything else following the
#                                               Agent Skills spec (full description)
#
# Both zips contain the folder validate-business-idea/ at the top level (required by
# claude.ai) and leave out the evals/ test cases, which only matter for development.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="validate-business-idea"
SRC="$ROOT/skills/$NAME"
DIST="$ROOT/dist"
SHORT_DESC="Evaluate a business, startup or product idea (problem, customers, competitors, market, pricing, risks) and end with a Go / Go if / Pivot / No-go report."

if [ "${#SHORT_DESC}" -gt 200 ]; then
  echo "Short description is ${#SHORT_DESC} characters; claude.ai allows 200." >&2
  exit 1
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$DIST"

build() { # $1 = zip name, $2 = description to use ("" keeps the original)
  local stage="$TMP/$1"
  mkdir -p "$stage"
  rsync -a --exclude 'evals/' --exclude '.DS_Store' "$SRC/" "$stage/$NAME/"
  if [ -n "$2" ]; then
    DESC="$2" python3 - "$stage/$NAME/SKILL.md" <<'EOF'
import os, re, sys
p = sys.argv[1]
s = open(p, encoding="utf-8").read()
s = re.sub(r"^description: .*$", "description: " + os.environ["DESC"], s, count=1, flags=re.M)
open(p, "w", encoding="utf-8").write(s)
EOF
  fi
  rm -f "$DIST/$1.zip"
  (cd "$stage" && zip -qr "$DIST/$1.zip" "$NAME")
  echo "Built dist/$1.zip"
}

build "$NAME-claude-ai" "$SHORT_DESC"
build "$NAME" ""
