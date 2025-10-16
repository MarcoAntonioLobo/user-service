#!/bin/sh
# Espera o PostgreSQL estar pronto
set -e

host="postgres"
port=5432

echo "Waiting for postgres at $host:$port..."

while ! nc -z "$host" "$port"; do
  echo "Postgres not ready, sleeping 2 seconds..."
  sleep 2
done

echo "Postgres is up! Starting the app..."
exec java -jar app.jar
