# Arbindex

An AI-driven system that autonomously gathers information and builds searchable indexes.

## Concept & Core Capabilities

- Automatically collects pricing, availability, and attribute data from arbitrary online sources and stores them as normalized, structured datasets.
- Performs cross-source comparison and time-series analysis on collected data to visualize price discrepancies and trend movements as indices.
- Provides a reusable scraping and analysis framework designed for extensibility, enabling domain-agnostic adaptation without tight coupling to specific targets.

## Prerequisites

- [Volta](https://volta.sh/) (recommended for Node.js version management)
- Docker and Docker Compose
- Make

## Project Structure

```
Arbindex/
├── services/          # Runtime services
│   └── lambdas/       # Lambda functions
│       └── sample/    # Sample Lambda with independent package.json
├── scripts/           # Helper scripts
├── docker/            # LocalStack and Docker Compose configuration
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

Edit `.env.local` as needed (optional for local development).

### 3. Start LocalStack

```bash
make bootstrap-local
```

This starts LocalStack and bootstraps AWS resources (S3, DynamoDB, SQS).

## Development Workflow

### Lambda Development

Build Lambda function:

```bash
make lambda-build
```

Deploy and invoke Lambda locally:

```bash
make lambda-invoke
```

This script:

1. Builds TypeScript to JavaScript
2. Packages the function as `function.zip`
3. Deploys to LocalStack
4. Invokes the function and displays the response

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

### Docker Management

Start services:

```bash
make compose-up
```

Stop services:

```bash
make compose-down
```

Rebuild services:

```bash
make compose-build
```

## Available Make Targets

Run `make help` to see all available commands.

## Documentation

- `ARCHITECTURE.md` - Repository structure and component relationships
- `TODO.md` - Current and future development tasks
