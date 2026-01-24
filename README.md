# Arbindex

An AI-driven system that autonomously gathers information and builds searchable indexes.”

## Concept & Core Capabilities

- Automatically collects pricing, availability, and attribute data from arbitrary online sources and stores them as normalized, structured datasets.
- Performs cross-source comparison and time-series analysis on collected data to visualize price discrepancies and trend movements as indices.
- Provides a reusable scraping and analysis framework designed for extensibility, enabling domain-agnostic adaptation without tight coupling to specific targets.

## Prerequisites

- AWS CLI v2
- AWS SAM CLI
- An AWS account with appropriate permissions

## Setup

1. Copy `.env.local.template` to `.env.local` and configure your AWS profile/region.
2. Source the environment file:
   ```bash
   source .env.local
   ```
3. Deploy infrastructure to your dev AWS account:

   ```bash
   make deploy
   ```

   Or use `sam deploy --guided` for the first deployment to configure interactively.

4. For active development with auto-sync:
   ```bash
   make sync
   ```

## Available Commands

- `make build` - Build SAM application
- `make deploy` - Deploy to AWS (dev environment)
- `make sync` - Start sam sync with watch mode for development
- `make validate` - Validate SAM template
- `make delete` - Delete the deployed stack

## Environments

Configure different environments via samconfig.toml:

- **dev** (default): `sam deploy`
- **staging**: `sam deploy --config-env staging`
- **prod**: `sam deploy --config-env prod`
