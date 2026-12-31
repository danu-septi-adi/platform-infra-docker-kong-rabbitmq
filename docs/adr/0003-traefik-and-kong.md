# ADR-0003: Separation of Traefik and Kong

- **Status:** Accepted
- **Date:** 2026-12-30

## Context
Avoid redundant double-routing and conflicting auth/rate-limit rules.

## Decision
Traefik handles domain routing and TLS termination at the edge. Kong handles API gateway policies (JWT/OIDC, rate limiting, CORS, correlation IDs).
