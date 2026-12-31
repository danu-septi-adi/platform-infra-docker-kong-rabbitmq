# Compastian Group — Platform Infra (Docker, Kong, RabbitMQ, Prometheus)

**[English](./README.md) · [Bahasa Indonesia](./README.id.md)**

Konfigurasi infrastruktur bersama untuk seluruh ekosistem **Compastian Group**: Docker Compose profiles, API Gateway (Kong/Traefik), RabbitMQ, Prometheus, script SQL inisialisasi database, kontrak API, ADR (`0001–0004`), dan template CI (`ci-templates/ci.yml`).

## Cara Menjalankan

### Opsi A — Dengan Docker
```bash
git clone https://github.com/danu-septi-adi/platform-infra-docker-kong-rabbitmq.git
cd platform-infra-docker-kong-rabbitmq
docker network create compastian_mesh
docker compose --profile core --profile data-polyglot up -d
```

### Opsi B — Tanpa Docker
File konfigurasi di repo ini dapat dipakai sebagai referensi setup manual PostgreSQL, MySQL, MongoDB, Redis, RabbitMQ, dan Kong di VPS Linux.

## Lisensi
MIT License © 2026 **Danu Septi Adi (Compastian Group)**.
