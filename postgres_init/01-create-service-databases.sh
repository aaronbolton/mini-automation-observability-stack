#!/bin/sh
set -eu

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres <<'SQL'
SELECT 'CREATE DATABASE grafana_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'grafana_db')
\gexec

SELECT 'CREATE DATABASE n8n_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'n8n_db')
\gexec
SQL
