#!/usr/bin/env bash
#
# @description  Table-driven tests for context-scan-directories.sh.
# @usage        context-scan-directories_test.sh
# @output       PASS/FAIL per test case, summary at end.
# @requires     bash v4+
# @version      1.0.0
# @updated      2026-12-13
set -euo pipefail

scriptDir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
scanScript="$scriptDir/context-scan-directories.sh"

passCount=0
failCount=0

assertScan() {
  local caseLabel="$1"
  local testDir="$2"
  local scanArguments="$3"
  local expectedOutput="$4"
  local expectedExit="$5"

  local actualOutput actualExit
  actualExit=0
  # shellcheck disable=SC2086 # scanArguments is a command-line fragment split on purpose.
  actualOutput=$(cd "$testDir" && bash "$scanScript" $scanArguments 2>&1) || actualExit=$?

  if [[ "$actualExit" != "$expectedExit" ]]; then
    cat <<EOF
FAIL $caseLabel
  expected exit=$expectedExit, got exit=$actualExit
  output: $actualOutput
EOF
    failCount=$((failCount + 1))
    return
  fi

  if [[ "$actualOutput" != "$expectedOutput" ]]; then
    echo "FAIL $caseLabel"
    diff <(echo "$expectedOutput") \
      <(echo "$actualOutput") | sed 's/^/  /' || true
    failCount=$((failCount + 1))
    return
  fi

  echo "PASS $caseLabel"
  passCount=$((passCount + 1))
}

# ── Test 1: Default root with src/ present ────────────────────────────
testDir=$(mktemp -d)
mkdir -p "$testDir/src/api" "$testDir/src/lib"
assertScan \
  "default root prefers src/ when present" \
  "$testDir" \
  "" \
  "$(printf 'src\nsrc/api\nsrc/lib')" \
  "0"
rm -rf "$testDir"

# ── Test 2: Default root without src/ ────────────────────────────────
testDir=$(mktemp -d)
mkdir -p "$testDir/cmd" "$testDir/pkg"
assertScan \
  "default root falls back to . when src/ absent" \
  "$testDir" \
  "" \
  "$(printf '.\n./cmd\n./pkg')" \
  "0"
rm -rf "$testDir"

# ── Test 3: Explicit root argument ────────────────────────────────────
testDir=$(mktemp -d)
mkdir -p "$testDir/src/handlers" "$testDir/src/models" "$testDir/other"
assertScan \
  "explicit root argument scans only that subtree" \
  "$testDir" \
  "src" \
  "$(printf 'src\nsrc/handlers\nsrc/models')" \
  "0"
rm -rf "$testDir"

# ── Tests 4-7: Skips known noise directories ──────────────────────────
skipTargets=(".hidden" "node_modules" "vendor" "__pycache__")
for skipTarget in "${skipTargets[@]}"; do
  testDir=$(mktemp -d)
  mkdir -p "$testDir/src/app" "$testDir/src/$skipTarget"
  assertScan \
    "skips $skipTarget" \
    "$testDir" \
    "" \
    "$(printf 'src\nsrc/app')" \
    "0"
  rm -rf "$testDir"
done

# ── Test 8: Non-existent root fails ───────────────────────────────────
testDir=$(mktemp -d)
assertScan \
  "non-existent root exits with error" \
  "$testDir" \
  "does-not-exist" \
  "DirectoryNotFound: 'does-not-exist'" \
  "1"
rm -rf "$testDir"

# ── Test 9: Directory with no .context.md appears in output ──────────
testDir=$(mktemp -d)
mkdir -p "$testDir/src/api"
touch "$testDir/src/api/handler.go"
assertScan \
  "directory without .context.md appears in output" \
  "$testDir" \
  "" \
  "$(printf 'src\nsrc/api')" \
  "0"
rm -rf "$testDir"

# ── Test 10: Directory with up-to-date .context.md excluded ──────────
testDir=$(mktemp -d)
mkdir -p "$testDir/src/api"
touch "$testDir/src/api/handler.go"
sleep 1
touch "$testDir/src/api/.context.md"
touch "$testDir/src/.context.md"
assertScan \
  "directory with up-to-date .context.md excluded from output" \
  "$testDir" \
  "" \
  "" \
  "0"
rm -rf "$testDir"

# ── Test 11: Directory with stale .context.md appears in output ───────
testDir=$(mktemp -d)
mkdir -p "$testDir/src/api"
touch "$testDir/src/api/.context.md"
sleep 1
touch "$testDir/src/api/handler.go"
touch "$testDir/src/.context.md"
assertScan \
  "directory with stale .context.md appears in output" \
  "$testDir" \
  "" \
  "$(printf 'src/api')" \
  "0"
rm -rf "$testDir"

testDir=$(mktemp -d)
mkdir -p "$testDir/src/child"
touch -t 202501010000 "$testDir/src/.context.md" "$testDir/src/child/.context.md"
touch -t 202601010000 "$testDir/src" "$testDir/src/child"
assertScan \
  "directory timestamps alone do not mark context stale" \
  "$testDir" \
  "" \
  "" \
  "0"
rm -rf "$testDir"

testDir=$(mktemp -d)
mkdir -p "$testDir/src/app/.hidden/data"
assertScan \
  "nested hidden directories are skipped" \
  "$testDir" \
  "" \
  "$(printf 'src\nsrc/app')" \
  "0"
rm -rf "$testDir"

cat <<EOF

Results: $passCount passed, $failCount failed
EOF
[[ $failCount -eq 0 ]]
