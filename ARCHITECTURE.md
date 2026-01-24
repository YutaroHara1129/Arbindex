# Architecture

This document describes the current repository layout and how the pieces relate.

## Repository map (Mermaid)

```mermaid
flowchart TB
  Root["Arbindex (repo root)"] --> Readme["README.md"]
  Root --> Package["package.json / package-lock.json"]
  Root --> Configs["Config files"]
  Configs --> TS["tsconfig.json"]
  Configs --> ESLint["eslint.config.js"]
  Configs --> Jest["jest.config.cjs"]
  Configs --> Prettier[".prettierrc.json"]

  Root --> Docker["docker/"]
  Docker --> Compose["compose.yml"]
  Docker --> LocalstackInit["localstack/init/ (LocalStack bootstrap scripts)"]

  Root --> Scripts["scripts/"]
  Scripts --> Bootstrap["bootstrap-local.sh"]
  Scripts --> Invoke["invoke-lambda-sample.sh"]

  Root --> Services["services/"]
  Services --> Lambdas["lambdas/"]
  Lambdas --> Sample["sample/"]
  Sample --> Src["src/handler.ts"]
  Sample --> Dist["dist/ (compiled JS + types)"]
  Sample --> Zip["function.zip"]
  Services --> Api["api/ (placeholder)"]
  Services --> Shared["shared/ (placeholder)"]

  Root --> Infra["infra/"]
  Infra --> CFN["cloudformation/ (placeholder)"]
  Infra --> InfraScripts["scripts/ (placeholder)"]

  Root --> Docs["docs/"]
  Docs --> LambdaTrial["lambda-trial/ (placeholder)"]

  Root --> Tests["tests/ (currently empty)"]
  Root --> GitHub[".github/workflows/ (CI placeholder)"]
```

## Structure explained (English)

- The root is a Node/TypeScript repo with linting, formatting, and test tooling configured in `package.json` and related config files.
- `docker/compose.yml` runs LocalStack, and `docker/localstack/init/ready.d/` contains bootstrap scripts that create the local S3 buckets, DynamoDB table, and SQS queue used for development.
- `scripts/` contains helper CLI workflows: `bootstrap-local.sh` starts LocalStack and waits for readiness, while `invoke-lambda-sample.sh` builds, packages, deploys, and invokes the sample Lambda locally.
- `services/` is where runtime services live. Right now it contains a sample Lambda in `services/lambdas/sample/` with TypeScript source, compiled output, and a packaged zip. `services/api/` and `services/shared/` are present but empty placeholders.
- `infra/` and `docs/` are scaffolding for infrastructure and documentation; their current subfolders are empty placeholders.
- `tests/` is defined as the test directory but has no test files yet.
