## Overview

To align the Lambda development flow with SAM instead of LocalStack, the existing sample Lambda is adjusted so it can be built and invoked under the SAM template, and unit tests are added.

## Scope of Impact

- `template.yaml`: Define the Lambda function as a SAM resource and standardize the Node.js runtime/build
- `services/lambdas/sample/`: Lambda implementation and TypeScript build settings
- `scripts/invoke-lambda-sample.sh`: Switch from LocalStack invocation to `sam local invoke`
- `jest.config.cjs` / `services/lambdas/sample/src/handler.test.ts`: Add unit tests with Jest

## Adjustment Guidelines

1. Define the Lambda explicitly in the SAM template
   - `CodeUri` should point to the Lambda directory root
   - Use `Metadata.BuildMethod: esbuild` to build TypeScript via SAM
   - Set `Format: esm` to align with `type: "module"`

2. Unify the runtime to Node.js
   - Align `Globals.Function.Runtime` with Node.js
   - Keep the existing Lambda implementation as ESM (`export const handler`)

3. Use SAM CLI as the baseline for local execution
   - Standardize on `sam build` → `sam local invoke`
   - Remove LocalStack-specific `awslocal` / Docker Compose dependencies

4. Focus tests on unit coverage
   - Validate handler return values and default behavior with Jest
   - Apply `ts-jest` configuration for ESM + TypeScript

## Details (What Changed This Time)

- SAM template  
  Added `SampleFunction` to `template.yaml` and set `services/lambdas/sample/` as `CodeUri`. Integrated TypeScript builds into SAM via `Metadata.BuildMethod: esbuild` and standardized the runtime to `nodejs20.x`.

- Local invocation script  
  Updated `scripts/invoke-lambda-sample.sh` to be based on `sam local invoke`. Kept loading environment values from `.env.local`, but changed to pass the event JSON via a temporary file.

- Test setup  
  Added `services/lambdas/sample/src/handler.test.ts` to verify default and custom message responses. Updated `jest.config.cjs` for ESM + TypeScript.

## Notes (Future Additions / Extensions)

- When adding new Lambdas, add function resources to `template.yaml` and set `CodeUri` and `EntryPoints` to each function directory.
- When changing the runtime, align `Globals.Function.Runtime` with the Lambda implementation format (ESM/CJS).
- Keep dependency changes scoped to each Lambda directory and resolve them via SAM builds.

## Example Commands

```bash
make build
make lambda-invoke
make test
```
