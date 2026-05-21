# Mini Automation Observability Stack

## Install Quick Start 

A local Docker Compose stack running **PostgreSQL**, **pgAdmin**, **Grafana**, and **n8n**.

## Services

| Service | Port | Description |
|---------|------|-------------|
| PostgreSQL | 5432 | Database (creates `grafana_db` and `n8n_db` on init) |
| pgAdmin | 5050 | PostgreSQL admin UI |
| Grafana | 3000 | Dashboards & monitoring |
| n8n | 5678 | Workflow automation |

## Setup

1. Copy the example env file:
   ```bash
   cp example.env .env
   ```

2. Generate TLS certificates (required for Grafana and n8n):
   ```bash
   ./data/certs/generate-certs.sh
   ```

3. Start the stack:
   ```bash
   docker compose up -d
   ```

4. Stop the stack:
   ```bash
   docker compose down
   ```

