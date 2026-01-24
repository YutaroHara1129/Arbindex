# Architecture

This document describes the current repository layout and how the pieces relate.

## Repository map (Mermaid)

```mermaid
flowchart TB
  Root["Arbindex (repo root)"] --> Readme["README.md"]
  Root --> Package["package.json / package-lock.json"]
  Root --> SAMTemplate["template.yaml (SAM template)"]
  Root --> Configs["Config files"]
  Configs --> TS["tsconfig.json"]
  Configs --> ESLint["eslint.config.js"]
  Configs --> Jest["jest.config.cjs"]
  Configs --> Prettier[".prettierrc.json"]
  Configs --> SAMConfig["samconfig.toml"]

  Root --> Docker["docker/"]
  Docker --> Compose["compose.yml (DynamoDB Local)"]

  Root --> Scripts["scripts/"]
  Scripts --> Invoke["invoke-lambda-sample.sh (SAM local invoke)"]

  Root --> Services["services/"]
  Services --> Lambdas["lambdas/"]
  Lambdas --> Sample["sample/"]
  Sample --> Src["src/handler.ts"]
  Sample --> Test["src/handler.test.ts"]

  Root --> Docs["docs/"]
  Docs --> LambdaTrial["lambda-trial/"]

  Root --> GitHub[".github/workflows/ (CI)"]
```

## Structure explained (English)

- The root is a Node/TypeScript repo with linting, formatting, and test tooling configured in `package.json` and related config files.
- `template.yaml` is the SAM template that defines Lambda functions (e.g., `SampleFunction`), S3 buckets, DynamoDB table, and SQS queues. TypeScript builds are handled via SAM's esbuild integration.
- `docker/compose.yml` runs DynamoDB Local for local development.
- `scripts/invoke-lambda-sample.sh` builds and invokes the sample Lambda using `sam build` and `sam local invoke`.
- `services/` is where runtime services live. The sample Lambda in `services/lambdas/sample/` contains TypeScript source and unit tests (`handler.test.ts`). SAM builds output to `.aws-sam/` (gitignored).
- `docs/` contains documentation including migration guides.
