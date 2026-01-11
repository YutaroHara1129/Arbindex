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

echo "Starting LocalStack..."
$COMPOSE up -d

echo "Waiting for LocalStack to be ready..."
max_attempts=30
attempt=1
until awslocal s3 ls >/dev/null 2>&1; do
  if [[ $attempt -ge $max_attempts ]]; then
    echo "LocalStack did not become ready after $max_attempts attempts."
    exit 1
  fi
  attempt=$((attempt + 1))
  sleep 2
done

echo "LocalStack is ready."

echo "S3 buckets:"
awslocal s3 ls

echo "DynamoDB tables:"
awslocal dynamodb list-tables

echo "SQS queues:"
awslocal sqs list-queues
