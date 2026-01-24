# Arbindex

An AI-driven system that autonomously gathers information and builds searchable indexes.

## Concept & Core Capabilities

- Automatically collects pricing, availability, and attribute data from arbitrary online sources and stores them as normalized, structured datasets.
- Performs cross-source comparison and time-series analysis on collected data to visualize price discrepancies and trend movements as indices.
- Provides a reusable scraping and analysis framework designed for extensibility, enabling domain-agnostic adaptation without tight coupling to specific targets.

## Prerequisites

- [Volta](https://volta.sh/) (recommended for Node.js version management)
- AWS CLI v2
- AWS SAM CLI
- Docker (for DynamoDB Local)
- Make
- An AWS account with appropriate permissions

## Project Structure

```
Arbindex/
├── services/          # Runtime services
│   └── lambdas/       # Lambda functions
│       └── sample/    # Sample Lambda with independent package.json
├── scripts/           # Helper scripts
├── docker/            # Docker Compose configuration (DynamoDB Local)
├── infra/             # Infrastructure definitions (placeholder)
├── tests/             # Test directory
└── package.json       # Root tooling (lint, format, test)
```

Architecture principle: Root contains shared development tooling, while each service under `services/` has its own runtime dependencies.

## Setup

### 1. Install dependencies

```bash
make setup
```

This installs:

- Root development tools (ESLint, Prettier, Jest, TypeScript)
- Lambda function dependencies (`services/lambdas/sample/`)

### 2. Configure environment

```bash
cp .env.local.template .env.local
```

Edit `.env.local` and configure your AWS profile/region.

### 3. Deploy to AWS

Source the environment file:

```bash
source .env.local
```

Deploy infrastructure to your dev AWS account:

```bash
make deploy
```

Or use `sam deploy --guided` for the first deployment to configure interactively.

For active development with auto-sync:

```bash
make sync
```

## Development Workflow

### Lambda Development

Build Lambda function:

```bash
make lambda-build
```

Invoke Lambda:

```bash
make lambda-invoke
```

Clean build artifacts:

```bash
make lambda-clean
```

### Code Quality

Lint:

```bash
make lint
```

Format:

```bash
make format
```

Check formatting:

```bash
make format-check
```

Run tests:

```bash
make test
```

## Available Commands

- `make build` - Build SAM application
- `make deploy` - Deploy to AWS (dev environment)
- `make sync` - Start sam sync with watch mode for development
- `make validate` - Validate SAM template
- `make delete` - Delete the deployed stack

Run `make help` to see all available commands.

## Environments

Configure different environments via samconfig.toml:

- **dev** (default): `sam deploy`
- **staging**: `sam deploy --config-env staging`
- **prod**: `sam deploy --config-env prod`

## Documentation

- `ARCHITECTURE.md` - Repository structure and component relationships
- `TODO.md` - Current and future development tasks
