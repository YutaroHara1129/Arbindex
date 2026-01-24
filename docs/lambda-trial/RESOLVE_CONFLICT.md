# Conflict Summary (current merge)

Unmerged files:

- .gitignore
- Makefile
- README.md
- docker/compose.yml (deleted by them)

## .gitignore

- HEAD ignores `.tmp/` (directory), `node_modules/`, and Lambda build artifacts under `services/lambdas/**` (dist + function.zip).
- main ignores `.tmp/*` (contents only) and adds SAM artifacts: `.aws-sam/` and `samconfig.toml.bak`.
- Unify the `.tmp` pattern and keep both Node/Lambda + SAM ignore rules as appropriate.

## Makefile

Two separate conflict blocks:

- Block 1: HEAD defines `help`, `setup`, `install`, LocalStack/Compose, lint/format/test, and Lambda build/invoke/clean targets; main defines `build` (SAM).
- Block 2: HEAD adds `bootstrap-local` and Lambda tooling; main adds `delete` (SAM).
- Remove LocalStack targets.

## README.md

- HEAD describes local development using Volta, Docker/Compose, LocalStack, and Make targets; includes project structure and local workflow.
- main describes AWS CLI + SAM CLI deployment/sync flow and SAM environment configs via `samconfig.toml`.
- Remove description related to LocalStack.

## docker/compose.yml

- Conflict state is “deleted by them”: main removed the file, current branch still has it (LocalStack/Docker Compose setup).
- Keep `compose.yml` for dynamodb-local development.
- Arrange directory structure to align with SAM-only workflow.
