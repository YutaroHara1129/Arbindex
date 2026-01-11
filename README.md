# Arbindex

An AI-driven system that autonomously gathers information and builds searchable indexes.”

## Concept & Core Capabilities

- Automatically collects pricing, availability, and attribute data from arbitrary online sources and stores them as normalized, structured datasets.
- Performs cross-source comparison and time-series analysis on collected data to visualize price discrepancies and trend movements as indices.
- Provides a reusable scraping and analysis framework designed for extensibility, enabling domain-agnostic adaptation without tight coupling to specific targets.

## Local setup

1. Copy `.env.local.template` to `.env.local` and adjust values.
2. Start LocalStack and wait for readiness:
   - `make bootstrap-local`
3. Stop services when done:
   - `make compose-down`
