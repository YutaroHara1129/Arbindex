#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

if [[ -f "$REPO_ROOT/.env.local" ]]; then
  set -a
  # shellcheck disable=SC1091
  source "$REPO_ROOT/.env.local"
  set +a
fi

SAM_TEMPLATE="${SAM_TEMPLATE:-$REPO_ROOT/template.yaml}"
SAM_FUNCTION_NAME="${SAM_FUNCTION_NAME:-SampleFunction}"
SAM_REGION="${SAM_REGION:-${AWS_REGION:-ap-northeast-1}}"
PAYLOAD="${PAYLOAD:-{\"message\":\"Hello from SAM\"}}"

EVENT_FILE="$(mktemp)"
cleanup() {
  rm -f "$EVENT_FILE"
}
trap cleanup EXIT

printf '%s' "$PAYLOAD" > "$EVENT_FILE"

sam build --template "$SAM_TEMPLATE"
sam local invoke "$SAM_FUNCTION_NAME" --event "$EVENT_FILE" --region "$SAM_REGION"
