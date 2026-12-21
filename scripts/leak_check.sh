#!/usr/bin/env bash
# leak_check.sh - pre-deploy privacy and secret scan for a static site or repo.
# Scans file contents (text, text extracted from PDFs, strings from binaries) and file names for:
#   - private keys, API tokens, and hardcoded secrets (GitHub, AWS, OpenAI-style, Slack, Google)
#   - hardcoded form-relay access keys (UUID assigned to access_key)
#   - local machine paths (/home/..., /Users/..., build workspace paths)
#   - personal email addresses on consumer mail providers
#   - phone-number-like strings
# Exit 0 = ZERO hits. Exit 1 = at least one hit (do not deploy or publish). Exit 2 = usage error.
# Usage: scripts/leak_check.sh [root_dir]   (default: repo root)
# Add your own patterns (for example internal project names) to scripts/leak_patterns.local.txt,
# one extended regex per line. That file is listed in .gitignore so it is not committed.
set -uo pipefail
ROOT="${1:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$ROOT" || exit 2

# Patterns are base64-encoded so the scanner does not match its own pattern text.
PATTERNS_B64='LS0tLS1CRUdJTiBbQS1aIF0qUFJJVkFURSBLRVkKZ2hbcG91c3JdX1tBLVphLXowLTldezIwLH0KZ2l0aHViX3BhdF9bQS1aYS16MC05X117MjAsfQpBS0lBWzAtOUEtWl17MTZ9CnNrLVtBLVphLXowLTlfLV17MjAsfQp4b3hbYmFwcnNdLQpBSXphWzAtOUEtWmEtel8tXXszMCx9CihhcGlbXy1dP2tleXxzZWNyZXR8dG9rZW58cGFzc3dvcmR8YWNjZXNzW18tXT9rZXkpWyInIF0qWzo9XVsiJyBdKltBLVphLXowLTlfXC1dezE2LH0KYWNjZXNzX2tleVsiJyBdKls6PV1bIicgXSpbMC05YS1mXXs4fS1bMC05YS1mXXs0fS1bMC05YS1mXXs0fS1bMC05YS1mXXs0fS1bMC05YS1mXXsxMn0KL2hvbWUvW2EtejAtOV8tXSsvCi9Vc2Vycy9bQS1aYS16MC05Xy1dKy8KL3dvcmtzcGFjZS8KL3Jvb3QvCltBLVphLXowLTkuXyUrLV0rQChnbWFpbHx5YWhvb3xvdXRsb29rfGhvdG1haWx8aWNsb3VkfHByb3Rvbnxwcm90b25tYWlsfGxpdmV8YW9sKVwuW2Etel17Mix9ClwrPzE/WyAuLV0/XCg/WzAtOV17M31cKT9bIC4tXVswLTldezN9WyAuLV1bMC05XXs0fVxiCg=='
mapfile -t PATTERNS < <(printf '%s' "$PATTERNS_B64" | base64 -d)
if [ -f scripts/leak_patterns.local.txt ]; then
  while IFS= read -r extra; do
    [ -n "$extra" ] && [[ "$extra" != \#* ]] && PATTERNS+=("$extra")
  done < scripts/leak_patterns.local.txt
fi

hits=0
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
i=0
while IFS= read -r -d '' f; do
  rel="${f#./}"; i=$((i+1))
  out="$tmp/$i.txt"
  case "$rel" in
    *.pdf) if command -v pdftotext >/dev/null 2>&1; then pdftotext "$f" "$out" 2>/dev/null || strings -n 6 "$f" > "$out"; else strings -n 6 "$f" > "$out"; fi ;;
    *.woff2|*.woff|*.ttf|*.png|*.jpg|*.jpeg|*.webp|*.gif|*.ico|*.mp4|*.zip) strings -n 6 "$f" > "$out" ;;
    *) cp "$f" "$out" ;;
  esac
  echo "$rel" > "$out.name"
done < <(find . -type f -not -path './.git/*' -not -path './node_modules/*' -not -path './.wrangler/*' -print0)

names=$(find . -not -path './.git/*' -not -path './node_modules/*' -not -path './.wrangler/*' | sed 's|^\./||')
for p in "${PATTERNS[@]}"; do
  m=$(printf '%s\n' "$names" | grep -iE -- "$p" || true)
  if [ -n "$m" ]; then echo "HIT (file name) [$p]: $m"; hits=$((hits+1)); fi
done

for t in "$tmp"/*.txt; do
  [ -f "$t" ] || continue
  rel=$(cat "$t.name")
  for p in "${PATTERNS[@]}"; do
    m=$(grep -noiE -- "$p" "$t" 2>/dev/null | head -5 || true)
    if [ -n "$m" ]; then
      while IFS= read -r line; do echo "HIT (content) [$p] in $rel: $line"; done <<< "$m"
      hits=$((hits+1))
    fi
  done
done

files=$(find . -type f -not -path './.git/*' -not -path './node_modules/*' -not -path './.wrangler/*' | wc -l)
echo "Scanned $files files under $(basename "$ROOT") with ${#PATTERNS[@]} patterns."
if [ "$hits" -eq 0 ]; then echo "RESULT: ZERO hits"; exit 0; else echo "RESULT: $hits hit group(s)"; exit 1; fi
