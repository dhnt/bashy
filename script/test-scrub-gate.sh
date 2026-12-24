#!/usr/bin/env bash
# Regression tests for script/scrub-gate.sh (works under stock bash 3.2 and bashy).
set -euo pipefail

script_dir=$(cd "$(dirname "$0")" && pwd)
gate="$script_dir/scrub-gate.sh"
git_bin=$(type -P git)

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

new_repo() {
  local d="$1"
  mkdir -p "$d"
  "$git_bin" -C "$d" init -q
  "$git_bin" -C "$d" config user.email test@example.com
  "$git_bin" -C "$d" config user.name Test
}

expect_fail() {
  local name="$1" want="$2"
  shift 2
  local out rc=0
  out=$("$@" 2>&1) || rc=$?
  if [ "$rc" -eq 0 ]; then
    echo "FAIL [$name]: expected non-zero exit, got 0" >&2
    printf '%s\n' "$out" >&2
    exit 1
  fi
  if [ -n "$want" ] && ! printf '%s\n' "$out" | grep -qF -- "$want"; then
    echo "FAIL [$name]: output missing $want" >&2
    printf '%s\n' "$out" >&2
    exit 1
  fi
  echo "PASS [$name] (rc=$rc)"
}

expect_pass() {
  local name="$1"
  shift
  local out rc=0
  out=$("$@" 2>&1) || rc=$?
  if [ "$rc" -ne 0 ]; then
    echo "FAIL [$name]: expected 0, got $rc" >&2
    printf '%s\n' "$out" >&2
    exit 1
  fi
  echo "PASS [$name] (rc=0)"
}

# 1. Planted address refused
r1="$tmp/planted"
new_repo "$r1"
addr1="10.20"
addr1="${addr1}.30.40"
printf 'server %s\n' "$addr1" > "$r1/leak.txt"
"$git_bin" -C "$r1" add leak.txt
expect_fail "planted-address" "scrub-gate: REFUSED" env -C "$r1" bash "$gate"

# 2. Clean file passes
r2="$tmp/clean"
new_repo "$r2"
printf 'clean text with docs addr 192.0.2.10\n' > "$r2/ok.txt"
"$git_bin" -C "$r2" add ok.txt
expect_pass "clean-file" env -C "$r2" bash "$gate"

# 3. Non-ASCII staged file name with planted address refused
r3="$tmp/nonascii"
new_repo "$r3"
nonascii=$(printf 'caf\303\251.txt')
addr3="10.20"
addr3="${addr3}.30.41"
printf 'server %s\n' "$addr3" > "$r3/$nonascii"
"$git_bin" -C "$r3" add "$nonascii"
expect_fail "non-ascii-filename" "scrub-gate: REFUSED" env -C "$r3" bash "$gate"

# 4. Staged address cleaned in the working copy is still refused
r4="$tmp/staged-vs-worktree"
new_repo "$r4"
addr4="10.20"
addr4="${addr4}.30.42"
printf 'server %s\n' "$addr4" > "$r4/note.txt"
"$git_bin" -C "$r4" add note.txt
printf 'clean now\n' > "$r4/note.txt"
expect_fail "staged-cleaned-in-worktree" "$addr4" env -C "$r4" bash "$gate"

# 5. Malformed private pattern in .scrub-patterns.local refused and named
r5="$tmp/bad-pattern"
new_repo "$r5"
printf 'clean text\n' > "$r5/a.txt"
"$git_bin" -C "$r5" add a.txt
printf '[unclosed\n' > "$r5/.scrub-patterns.local"
expect_fail "malformed-local-pattern" "[unclosed" env -C "$r5" bash "$gate"

# 6. Failing git exits non-zero in staged and --all modes
r6="$tmp/fail-git"
new_repo "$r6"
mkdir -p "$tmp/bin-fail"
cat > "$tmp/bin-fail/git" <<EOF
#!/bin/sh
if [ "\${1:-}" = "rev-parse" ]; then
  exec "$git_bin" "\$@"
fi
echo "simulated git failure" >&2
exit 42
EOF
chmod +x "$tmp/bin-fail/git"
expect_fail "failing-git-staged" "scrub-gate: REFUSED" env -C "$r6" PATH="$tmp/bin-fail:/usr/bin:/bin" bash "$gate"
expect_fail "failing-git-all" "scrub-gate: REFUSED" env -C "$r6" PATH="$tmp/bin-fail:/usr/bin:/bin" bash "$gate" --all

# 7. Made-up API keys are refused wherever one can start; a name that only
# contains "sk-" passes. The prefix is split so this file holds no key.
r7="$tmp/keys"
new_repo "$r7"
k="sk"
k="${k}-aB3dE5gH7jK9mN1pQ3sT5vW7"
q="'"
n=0
for line in "$k" "KEY=$k" "\"$k\"" "$q$k$q" "key $k" "my_$k" "https://example.com/?key=$k" \
  "https://example.com/$k/x" "Bearer:$k" "(${k})" 'log\n'"$k" "	$k" \
  "https://example.com/?key%3D$k" "%22$k" '\u0022'"$k" '\x22'"$k" \
  "${k/-/-ant-}" "KEY=${k/-/-ant-}" "x${k/-/-ant-}" "x${k/-/-proj-}" \
  "x${k/-/-svcacct-}" "x${k/-/-admin-}"; do
  n=$((n + 1))
  printf '%s\n' "$line" > "$r7/key.txt"
  "$git_bin" -C "$r7" add key.txt
  expect_fail "made-up-key-$n" "scrub-gate: REFUSED" env -C "$r7" bash "$gate"
done
printf '%s\n' "- [should-i-ask-or-decide-alone-who-decides](pages/should-i-ask-or-decide-alone-who-decides.md)" \
  "task-management-for-many-agents" > "$r7/key.txt"
"$git_bin" -C "$r7" add key.txt
expect_pass "page-name-with-sk" env -C "$r7" bash "$gate"
