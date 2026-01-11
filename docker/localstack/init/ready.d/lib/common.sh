#!/usr/bin/env bash
set -euo pipefail

fail() {
  echo "$1" >&2
  exit 1
}

run() {
  "$@" || fail "Failed: $*"
}
