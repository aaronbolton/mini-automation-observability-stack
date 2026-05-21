#!/bin/bash
set -e

CERT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Generating self-signed certificate in $CERT_DIR ..."

openssl req -x509 \
  -newkey rsa:4096 \
  -keyout "$CERT_DIR/server.key" \
  -out "$CERT_DIR/server.crt" \
  -days 365 \
  -nodes \
  -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"

echo "Done: server.key and server.crt created."
