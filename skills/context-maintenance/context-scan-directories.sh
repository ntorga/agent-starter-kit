#!/usr/bin/env bash
#
# @description  Lists project directories that need a .context.md created or
#               updated, skipping hidden and vendored directories.
# @usage        context-scan-directories.sh [ScanRoot]
# @output       One directory path per line, sorted. Only directories missing
#               a .context.md or whose .context.md is older than any immediate
#               file in that directory.
# @requires     bash v4+
# @version      1.0.0
# @updated      2026-12-13
set -euo pipefail

#
## Root Resolution
#

resolveRoot() {
  local scanRoot="${1:-}"
  if [[ -z "$scanRoot" ]]; then
    scanRoot="."
    if [[ -d "src" ]]; then
      scanRoot="src"
    fi
  fi

  if [[ ! -d "$scanRoot" ]]; then
    echo "DirectoryNotFound: '$scanRoot'" >&2
    exit 1
  fi

  echo "$scanRoot"
}

#
## Directory Scanning
#

isDirectoryStale() {
  local directoryPath="$1"
  local contextFile="$directoryPath/.context.md"

  if [[ ! -f "$contextFile" ]]; then
    echo "true"
    return
  fi

  local newerFiles
  newerFiles=$(find "$directoryPath" -maxdepth 1 -type f ! -name .context.md -newer "$contextFile")
  if [[ -n "$newerFiles" ]]; then
    echo "true"
    return
  fi

  echo "false"
}

scanDirectories() {
  local scanRoot="$1"
  local allDirectories
  allDirectories=$(find "$scanRoot" -type d ! -path "$scanRoot" \( -name '.*' -o -name node_modules -o -name vendor -o -name __pycache__ \) -prune -o -type d -print | sort)

  local directoryPath
  while IFS= read -r directoryPath; do
    local isStale
    isStale=$(isDirectoryStale "$directoryPath")
    if [[ "$isStale" == "true" ]]; then
      echo "$directoryPath"
    fi
  done <<< "$allDirectories"
}

#
## Runtime
#

scanRoot=$(resolveRoot "${1:-}")
scanDirectories "$scanRoot"
