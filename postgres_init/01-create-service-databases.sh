#!/bin/sh
set -eu

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres <<'SQL'
SELECT 'CREATE DATABASE grafana_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'grafana_db')
\gexec

SELECT 'CREATE DATABASE n8n_db'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'n8n_db')
\gexec

/*
CREATE TABLE IF NOT EXISTS service_samples (
	id SERIAL PRIMARY KEY,
	service_name TEXT NOT NULL,
	service_url TEXT NOT NULL
);

INSERT INTO service_samples (service_name, service_url)
SELECT 'grafana', 'http://grafana:3000'
WHERE NOT EXISTS (SELECT 1 FROM service_samples);

INSERT INTO service_samples (service_name, service_url)
SELECT 'n8n', 'http://n8n:5678'
WHERE NOT EXISTS (SELECT 1 FROM service_samples WHERE service_name = 'n8n');
*/
SQL
