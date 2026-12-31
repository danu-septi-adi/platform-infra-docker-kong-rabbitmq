# ADR-0001: Hybrid Repository Strategy

- **Status:** Accepted
- **Date:** 2026-12-30

## Context
Compastian Group combines 18 polyglot microservices and 3 apps. Pure multi-repo creates contract drift early on; pure monorepo can limit independent release isolation later.

## Decision
Use `compastian-group` as the primary monorepo for integration, contracts, docs, and early development. Extract domain repos (`compastian-identity`, `compastian-commerce`, `compastian-intelligence`, `compastian-platform`, `compastian-corporate`) only when independent release cadence is needed, deleting extracted source from the monorepo to prevent duplication.
