# Compastian Group — Platform Infrastructure, Gateway & CI/CD

**[English](./README.md) · [Bahasa Indonesia](./README.id.md)**

![Docker](https://img.shields.io/badge/Docker-Compose%20Profiles-2496ED?logo=docker&logoColor=white)
![Kong](https://img.shields.io/badge/Kong-API%20Gateway-003459?logo=kong&logoColor=white)
![Traefik](https://img.shields.io/badge/Traefik-Reverse%20Proxy-24A1C1?logo=traefikproxy&logoColor=white)
![RabbitMQ](https://img.shields.io/badge/RabbitMQ-3.13-FF6600?logo=rabbitmq&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

Shared infrastructure, Docker Compose profiles, API Gateway (`Kong OSS`), Reverse Proxy (`Traefik`), Message Broker (`RabbitMQ`), Identity (`Keycloak`), Observability (`Prometheus`, `Grafana`, `Loki`), OpenAPI/AsyncAPI contracts, ADRs, and GitHub Actions CI for the **11-repository Compastian Group ecosystem**.

---

## Dual-Mode Ecosystem Architecture (`standalone` ↔ `integrated`)

Every repository in the Compastian Group ecosystem is designed to run in **2 modes**:
1. **`Standalone Mode`:** Run a single stack on its own (built-in graceful fallbacks — `memory-fallback`, `analytics-snapshot`, `memory-dsl-fallback`, or local SQLite) — zero heavy infra required on laptops.
2. **`Integrated Mode`:** Join all containers on the shared external Docker network **`compastian_mesh`** with real databases (**PostgreSQL, MySQL, MongoDB, Redis, Elasticsearch, ClickHouse**), **RabbitMQ**, **Kong**, **Traefik**, and **Keycloak OIDC**.

### Full Ecosystem Integration Flow

```mermaid
flowchart TB
    Internet(["Public Users / Clients"]) --> TR["Traefik TLS & Domain Proxy"]
    TR --> WP["WordPress Company Profile (:8082)"]
    TR --> MF["Next.js Marketfront (:3000)"]
    TR --> AD["React AI Command (:5173)"]
    TR --> KONG["Kong API Gateway (:8000)"]

    KONG --> ERP["Laravel 12 ERP Core (:8101–8105)<br/>Identity • Org • HR • CRM • Admin"]
    KONG --> NEST["NestJS Catalog (:8201)<br/>MongoDB"]
    KONG --> SB["Spring Boot Commerce (:8301–8303)<br/>Order • Inventory • Billing"]
    KONG --> FA["FastAPI AI Suite (:8401–8404)<br/>AI • ML • Automation • Analytics"]
    KONG --> GO["Go Gin Platform (:8501–8503)<br/>Integration • Webhook • Search DSL"]
    KONG --> NET["ASP.NET Core 10 Reporting (:8701)<br/>PostgreSQL + CSV Export"]

    ERP --> MQ[["RabbitMQ"]]
    SB --> MQ
    GO --> MQ
    MQ --> RS["Rust Tokio (:8601–8602)<br/>Event Processor & Realtime Engine"]
    RS --> CH[("ClickHouse OLAP")]
    CH --> FA
```

### System Data & Control Workflow

```mermaid
sequenceDiagram
    participant Client as Web / Mobile / Webhook
    participant TR as Traefik (TLS)
    participant KONG as Kong Gateway (Rate Limit / Auth)
    participant Svc as Domain Microservice
    participant DB as Dedicated DB (No Shared Schema)
    participant MQ as RabbitMQ
    participant Obs as Prometheus / Grafana / Loki

    Client->>TR: HTTPS Request
    TR->>KONG: Forward API Route
    KONG->>Svc: Enforce Rate Limit + Correlation ID
    Svc->>DB: ACID Transaction (Owner DB Only)
    Svc-->>MQ: Publish Domain Event (Transactional Outbox)
    Svc-->>Obs: Emit Metrics & Structured Logs
    Svc-->>Client: Response JSON
```

---

## Setup Tutorial

### Option A — With Docker (Profile-Based, Lightweight)

```bash
git clone https://github.com/danu-septi-adi/platform-infra-docker-kong-rabbitmq.git
cd platform-infra-docker-kong-rabbitmq
cp .env.example .env
docker network create compastian_mesh 2>/dev/null || true

# Start only what you need (recommended on laptops):
docker compose --profile core up -d        # PostgreSQL, MySQL, MongoDB, Redis
docker compose --profile gateway up -d     # Traefik, Kong, RabbitMQ
docker compose --profile search up -d      # Elasticsearch, ClickHouse
docker compose --profile observability up -d # Prometheus, Grafana, Loki
```

### Option B — Without Docker (Standalone Service Dev)

Each application repository runs independently without starting this infra stack:
- **Next.js (`:3000`)**, **React (`:5173`)**, **NestJS (`:8201`)**, **FastAPI (`:8404`)**, **Go Gin (`:8501–:8503`)**, and **ASP.NET Core (`:8701`)** all include built-in graceful fallbacks when databases/brokers are offline.

## Repository Contents
- `docker-compose.yml` (profiles) & `docker-compose.prod.yml`
- `infrastructure/` (`kong.yml`, `rabbitmq/`, `postgres-init.sql`, `mysql-init.sql`, `prometheus.yml`)
- `contracts/` (OpenAPI / AsyncAPI / Event schemas)
- `docs/adr/` (Architecture Decision Records `0001–0004`)
- `ci-templates/ci.yml (copy to .github/workflows/ci.yml to activate)`

## License

Released under the **[MIT License](./LICENSE)** © 2026 **Danu Septi Adi (Compastian Group)**.
