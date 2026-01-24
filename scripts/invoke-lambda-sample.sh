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

AWS_REGION="${AWS_REGION:-ap-northeast-1}"
LAMBDA_NAME="${LAMBDA_NAME:-arbindex-sample}"
LAMBDA_RUNTIME="${LAMBDA_RUNTIME:-nodejs24.x}"
LAMBDA_ROLE_ARN="${LAMBDA_ROLE_ARN:-arn:aws:iam::000000000000:role/lambda-role}"
PAYLOAD="${PAYLOAD:-{\"message\":\"Hello from LocalStack\"}}"

export AWS_DEFAULT_REGION="$AWS_REGION"
export AWS_ACCESS_KEY_ID="${AWS_ACCESS_KEY_ID:-test}"
export AWS_SECRET_ACCESS_KEY="${AWS_SECRET_ACCESS_KEY:-test}"

COMPOSE_FILE="$REPO_ROOT/docker/compose.yml"
COMPOSE="docker compose -f $COMPOSE_FILE"
LOCALSTACK_SERVICE="${LOCALSTACK_SERVICE:-localstack}"

awslocal() {
  $COMPOSE exec -T "$LOCALSTACK_SERVICE" awslocal "$@"
}

LAMBDA_DIR="$REPO_ROOT/services/lambdas/sample"
LAMBDA_ZIP_HOST="$LAMBDA_DIR/function.zip"
LAMBDA_ZIP_CONTAINER="/opt/arbindex/services/lambdas/sample/function.zip"

rm -f "$LAMBDA_ZIP_HOST"
npx tsc -p "$LAMBDA_DIR/tsconfig.json"
(cd "$LAMBDA_DIR/dist" && zip -r "$LAMBDA_ZIP_HOST" .)

if awslocal lambda get-function --function-name "$LAMBDA_NAME" >/dev/null 2>&1; then
  awslocal lambda update-function-code \
    --function-name "$LAMBDA_NAME" \
    --zip-file "fileb://$LAMBDA_ZIP_CONTAINER" >/dev/null
else
  awslocal lambda create-function \
    --function-name "$LAMBDA_NAME" \
    --runtime "$LAMBDA_RUNTIME" \
    --handler "handler.handler" \
    --role "$LAMBDA_ROLE_ARN" \
    --zip-file "fileb://$LAMBDA_ZIP_CONTAINER" >/dev/null
fi

RESPONSE_PATH="/tmp/arbindex-lambda-response.json"
awslocal lambda invoke \
  --function-name "$LAMBDA_NAME" \
  --payload "$PAYLOAD" \
  --cli-binary-format raw-in-base64-out \
  "$RESPONSE_PATH" >/dev/null

$COMPOSE exec -T "$LOCALSTACK_SERVICE" cat "$RESPONSE_PATH"
