# ADR-0004: Production Multi-Container Topology & Kubernetes Upgrade Path

- **Status:** Accepted
- **Date:** 2026-12-30

## Context
Running multiple microservices inside a single container violates single-responsibility, creates noisy-neighbor failures, blocks independent scaling, and widens the blast radius of any crash or compromise.

## Decision
1. **Strict 1-Process = 1-Container:** Every microservice, frontend app, database, broker, and gateway runs in its own isolated container with dedicated healthchecks and lifecycle.
2. **Environment Overlay Pattern:**
   - `docker-compose.yml`: base topology (portable across environments).
   - `docker-compose.prod.yml`: production hardening overlay — disables public DB/broker/admin ports (`ports: !override []`), enables `no-new-privileges:true`, enforces CPU/RAM limits, caps log growth (`10m × 3`), and locks Traefik/Kong admin APIs.
3. **Zero-Trust Network Segmentation:**
   - `edge_net`: reverse proxy, API gateway, public UIs.
   - `app_net` / `compastian_mesh`: internal service-to-service communication.
   - `data_net` (`internal: true`): databases isolated from direct internet egress.
   - `obs_net`: Prometheus, Grafana, Loki.
4. **Independent Repository Deployments:** Each of the 11 `<namafitur>-<framework>-<db>` repos owns its own `Dockerfile` + `docker-compose.yml` for standalone CI/CD, image tagging (immutable SHA/SemVer), and rollbacks.
5. **Database Separation in Production:** Move stateful databases (PostgreSQL, MySQL, MongoDB, ClickHouse, Elasticsearch) to dedicated hosts/VMs or managed open-source clusters with automated WAL/snapshot backups and quarterly restore drills.
6. **Kubernetes (k3s / EKS / GKE) Migration Triggers:** Migrate from multi-container Compose to Kubernetes when any of these occur:
   - > 2 compute nodes required for HA
   - Automatic horizontal pod autoscaling (HPA) needed for traffic spikes
   - Strict zero-downtime canary/blue-green rollouts across 10+ teams
   - Automated failover & multi-AZ resilience SLA
