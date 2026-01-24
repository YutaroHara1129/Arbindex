# Guidance for Retiring LocalStack and Migrating to SAM

## Purpose

- Remove the local development foundation’s dependency on LocalStack and center it around AWS SAM.
- Consolidate existing local resources (S3/DynamoDB/SQS) into SAM templates (CloudFormation) to minimize environment drift.

## Current State (in this repo)

- LocalStack startup: `docker/compose.yml` + `scripts/bootstrap-local.sh`
- Resources created at startup:
  - S3: `arbindex-raw`, `arbindex-normalized`
  - DynamoDB: `arbindex-items` (pk, sk)
  - SQS: `arbindex-ingest`

## Policy (Retire LocalStack / Migrate to SAM)

1. Make SAM the source of truth for infrastructure
   - Add `template.yaml` (or `template.yml`) to define S3/DynamoDB/SQS.
   - Do not update LocalStack init scripts going forward.

2. Align local development with SAM + a dev AWS environment
   - SAM is strong for local Lambda/API execution but does not fully emulate S3/DynamoDB/SQS.
   - Therefore, standard practice is to target a dev AWS account (or a dedicated stack) via `sam deploy`/`sam sync`.

3. Decommission and remove LocalStack
   - Gradually retire `docker/compose.yml`, `docker/localstack/`, and `scripts/bootstrap-local.sh`.
   - Remove LocalStack dependencies from README/Makefile as well.

## Proposed Migration Steps

1. Create `template.yaml` and define:
   - S3: `arbindex-raw`, `arbindex-normalized`
   - DynamoDB: `arbindex-items` (pk/sk, PAY_PER_REQUEST)
   - SQS: `arbindex-ingest`
2. Add `samconfig.toml` and fix the dev stack name, region, and S3 bucket
3. Replace development commands
   - Old: `make bootstrap-local` (LocalStack)
   - New: `sam build` → `sam deploy` or `sam sync --watch`
4. Update README content
5. Remove LocalStack-related files

## Operational Guidelines

- Centralize AWS_PROFILE/AWS_REGION in `.env.local` and load them in `sam` commands.
- Use `sam deploy --guided` only for the first run. After that, `sam deploy` is sufficient.
- During development, prefer `sam sync --watch` (auto-apply diffs).

## Completion Criteria

- Commands using LocalStack are removed from README/Makefile
- All local resources can be recreated from `template.yaml`
- The dev environment can be rebuilt via `sam deploy`
