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

export AWS_DEFAULT_REGION="$AWS_REGION"
export AWS_ACCESS_KEY_ID="${AWS_ACCESS_KEY_ID:-test}"
export AWS_SECRET_ACCESS_KEY="${AWS_SECRET_ACCESS_KEY:-test}"

COMPOSE_FILE="$REPO_ROOT/docker/compose.yml"
COMPOSE="docker compose -f $COMPOSE_FILE"
LOCALSTACK_SERVICE="${LOCALSTACK_SERVICE:-localstack}"

awslocal() {
  $COMPOSE exec -T "$LOCALSTACK_SERVICE" awslocal "$@"
}

awslocal s3 mb s3://arbindex-raw >/dev/null 2>&1 || true
awslocal s3 mb s3://arbindex-normalized >/dev/null 2>&1 || true

awslocal dynamodb create-table \
  --table-name arbindex-items \
  --attribute-definitions AttributeName=pk,AttributeType=S AttributeName=sk,AttributeType=S \
  --key-schema AttributeName=pk,KeyType=HASH AttributeName=sk,KeyType=RANGE \
  --billing-mode PAY_PER_REQUEST >/dev/null 2>&1 || true

awslocal sqs create-queue \
  --queue-name arbindex-ingest >/dev/null 2>&1 || true

echo "S3 buckets:"
awslocal s3 ls

echo "DynamoDB tables:"
awslocal dynamodb list-tables

echo "SQS queues:"
awslocal sqs list-queues
