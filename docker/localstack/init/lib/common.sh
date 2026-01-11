#!/usr/bin/env bash
set -euo pipefail

run() {
  local tmp_file
  local err_output
  local category="unknown"

  tmp_file="$(mktemp)"
  if "$@" 2> "$tmp_file"; then
    rm -f "$tmp_file"
    return 0
  fi

  err_output="$(cat "$tmp_file")"
  rm -f "$tmp_file"

  if echo "$err_output" | grep -Eq "AlreadyExists|ResourceAlreadyExists|BucketAlreadyOwnedByYou|BucketAlreadyExists|QueueAlreadyExists|ResourceInUseException|TableInUseException|TableAlreadyExists"; then
    category="already-exists"
    echo "Warn [$category]: $*" >&2
    echo "$err_output" >&2
    return 0
  fi

  if echo "$err_output" | grep -Eq "NotFound|ResourceNotFound|NoSuchBucket|NonExistentQueue"; then
    category="not-found"
  elif echo "$err_output" | grep -Eq "AccessDenied|Unauthorized|UnrecognizedClient"; then
    category="permission"
  elif echo "$err_output" | grep -Eq "Validation|Invalid|Malformed"; then
    category="validation"
  fi

  echo "Error [$category]: $*" >&2
  echo "$err_output" >&2
  exit 1
}
