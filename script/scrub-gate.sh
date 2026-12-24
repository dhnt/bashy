#!/usr/bin/env bash
# Public-repo scrub gate (pre-commit, fail-closed).
#
# Everything in this repository is public. This gate refuses a commit whose
# STAGED text names a credential, an address, a home-directory path, or a
# private pattern. Two pattern sources:
#
#   1. built-in shapes below — tokens, private IPs, home paths, creds-in-URL;
#   2. .scrub-patterns.local (gitignored, one extended regex per line) — the
#      machine names and OS logins of YOUR hosts. Never commit that file.
#
# Usage: script/scrub-gate.sh            # staged files (the hook)
#        script/scrub-gate.sh --all      # every tracked file (CI, audits)
#        SCRUB_ALLOW=1 git commit …      # bypass — record why in the commit
set -euo pipefail

root=$(git rev-parse --show-toplevel)
cd "$root"

if [ "${SCRUB_ALLOW:-}" = "1" ]; then
  echo "scrub-gate: bypassed by SCRUB_ALLOW=1" >&2
  exit 0
fi

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
list_tmp="$tmp_dir/files"
err_tmp="$tmp_dir/grep.err"

mode=${1:-staged}
files=()
if [ "$mode" = "--all" ]; then
  if ! git ls-files -z >"$list_tmp"; then
    echo "scrub-gate: REFUSED — git ls-files -z failed; cannot scan tracked files (fix git or run with a working git on PATH)" >&2
    exit 1
  fi
else
  if ! git diff --cached --name-only -z --diff-filter=ACMR >"$list_tmp"; then
    echo "scrub-gate: REFUSED — git diff --cached --name-only -z --diff-filter=ACMR failed; cannot scan staged files (fix git or run with a working git on PATH)" >&2
    exit 1
  fi
fi
while IFS= read -r -d '' f; do
  [ -n "$f" ] && files+=("$f")
done <"$list_tmp"
[ ${#files[@]} -eq 0 ] && exit 0

# Submodule gitlinks and binaries are not text to scan.
text=()
for f in "${files[@]}"; do
  case "$f" in *.png|*.jpg|*.jpeg|*.gif|*.pdf|*.zip|*.gz|*.woff|*.woff2|*.ico) continue;; esac
  if [ "$mode" = "--all" ]; then
    [ -f "$f" ] || continue
  else
    # In staged mode, skip submodule gitlinks (mode 160000) via the index;
    # keep regular files even if removed or modified in the working copy.
    stage_tmp="$tmp_dir/stage"
    if ! git ls-files --stage -z -- "$f" >"$stage_tmp"; then
      echo "scrub-gate: REFUSED — git ls-files --stage failed for $f (fix git or run with a working git on PATH)" >&2
      exit 1
    fi
    if [ -s "$stage_tmp" ]; then
      IFS= read -r -d '' entry <"$stage_tmp" || true
      case "$entry" in 160000\ *) continue;; esac
    fi
  fi
  text+=("$f")
done
[ ${#text[@]} -eq 0 ] && exit 0

builtin_patterns=(
  # credentials
  'gh[pousr]_[A-Za-z0-9]{20,}'
  'github_pat_[A-Za-z0-9_]{20,}'
  # "sk-" inside a word is a name (should-i-ask-...), not a key. An escaped
  # character (\n, \x22, \u0022, %3D) ends in a letter or digit but is an edge.
  '(^|[^A-Za-z0-9]|\\[nrt]|\\x[0-9A-Fa-f]{2}|\\u[0-9A-Fa-f]{4}|%[0-9A-Fa-f]{2})sk-[A-Za-z0-9_-]{20,}'
  'sk-(ant|proj|svcacct|admin)-[A-Za-z0-9_-]{20,}'
  'xox[abpr]-[A-Za-z0-9-]{10,}'
  'AKIA[0-9A-Z]{16}'
  'SG\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}'
  '-----BEGIN [A-Z ]*PRIVATE KEY-----'
  '[a-z][a-z0-9+.-]*://[^/:@[:space:]]+:[^/@[:space:]]{4,}@'
  # addresses: any IPv4 (loopback, 0.0.0.0 and the documentation ranges
  # are filtered back out below)
  '(^|[^0-9.])([0-9]{1,3}\.){3}[0-9]{1,3}([^0-9.]|$)'
  # home-directory paths carry a login
  '/Users/[A-Za-z0-9._-]+/'
  '/home/[A-Za-z0-9._-]+/'
  '[A-Za-z]:\\\\Users\\\\[A-Za-z0-9._-]+'
  # internals of the private hosted control plane (cloudbox): public docs
  # name it and its public wire protocol only (Sprint 843, story 31e0193a)
  '[Cc]loudbox (origin/)?(dev|main) [0-9a-f]{7}'
  '[Cc]loudbox@?[0-9a-f]{7,40}([^0-9a-f]|$)'
  '[Cc]loudbox v0\.[0-9]+\.[0-9]+'
  'Schema[R]evision'
  '[Ss]chema revision [0-9]'
  '\.do/app\.ya?ml'
)

local_patterns=()
if [ -f .scrub-patterns.local ]; then
  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue;; esac
    local_patterns+=("$line")
  done < .scrub-patterns.local
fi

# IPv4 values that are not an address of anything: loopback, unspecified,
# the RFC 5737 documentation ranges, and version-looking dotted quads.
ip_allow='(^|[^0-9.])(127\.[0-9]+\.[0-9]+\.[0-9]+|0\.0\.0\.0|192\.0\.2\.[0-9]+|198\.51\.100\.[0-9]+|203\.0\.113\.[0-9]+)([^0-9.]|$)'

# Materialize staged index content into temp files so the gate scans what will
# actually be committed (not a cleaned working copy), while preserving names.
scan_files=()
scan_labels=()
if [ "$mode" = "--all" ]; then
  for f in "${text[@]}"; do
    scan_files+=("$f")
    scan_labels+=("$f")
  done
else
  i=0
  for f in "${text[@]}"; do
    blob="$tmp_dir/blob-$i"
    if ! git show ":$f" >"$blob"; then
      echo "scrub-gate: REFUSED — git show :$f failed; cannot read staged content (fix git or run with a working git on PATH)" >&2
      exit 1
    fi
    scan_files+=("$blob")
    scan_labels+=("$f")
    i=$((i + 1))
  done
fi

fail=0
for p in "${builtin_patterns[@]}" ${local_patterns[@]+"${local_patterns[@]}"}; do
  # POSIX ERE only: BSD grep (stock macOS) has no -P.
  j=0
  for sf in "${scan_files[@]}"; do
    label="${scan_labels[$j]}"
    j=$((j + 1))
    : >"$err_tmp"
    rc=0
    hits=$(grep -nE -- "$p" "$sf" 2>"$err_tmp") || rc=$?
    if [ "$rc" -ge 2 ]; then
      echo "scrub-gate: REFUSED — malformed pattern /$p/ (fix the regex in .scrub-patterns.local or script/scrub-gate.sh)" >&2
      if [ -s "$err_tmp" ]; then
        cat "$err_tmp" >&2
      fi
      exit 1
    fi
    [ "$rc" -eq 1 ] && continue
    case "$p" in *'[0-9]{1,3}'*) hits=$(printf '%s\n' "$hits" | grep -vE -- "$ip_allow" || true);; esac
    [ -z "$hits" ] && continue
    fail=1
    echo "scrub-gate: pattern /$p/" >&2
    printf '%s\n' "$hits" | sed -E 's/(gh[pousr]_|github_pat_|sk-|xox[abpr]-|AKIA|SG\.)[A-Za-z0-9._-]+/\1<redacted>/g' | head -20 | while IFS= read -r hline; do
      printf '%s:%s\n' "$label" "$hline"
    done >&2
  done
done

if [ "$fail" -ne 0 ]; then
  cat >&2 <<'MSG'
scrub-gate: REFUSED — this repository is public. Describe hosts by role,
drop the address/login/credential, or add a placeholder. (SCRUB_ALLOW=1 to
bypass; say why in the commit message.)
MSG
  exit 1
fi
