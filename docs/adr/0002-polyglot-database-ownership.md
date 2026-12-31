# ADR-0002: Polyglot Database Ownership

- **Status:** Accepted
- **Date:** 2026-12-30

## Context
Different business domains exhibit distinct workload profiles (ACID relational, flexible documents, full-text search, columnar OLAP, ephemeral caching).

## Decision
Maintain 6 engines (PostgreSQL, MySQL, MongoDB, Redis, Elasticsearch, ClickHouse) with strict database-per-service ownership. Elasticsearch and ClickHouse store derived data only and must be rebuildable from events.
