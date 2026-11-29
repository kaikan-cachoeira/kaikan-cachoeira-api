#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SQL_FILE="${SQL_FILE:-$SCRIPT_DIR/carga_local.sql}"
CONTAINER_NAME="${DB_CONTAINER_NAME:-kaikan}"
DB_USER="${DB_USER:-kaikan}"
DB_NAME="${DB_NAME:-kaikan}"

if [[ ! -f "$SQL_FILE" ]]; then
  echo "Arquivo SQL não encontrado: $SQL_FILE" >&2
  exit 1
fi

docker exec -i "$CONTAINER_NAME" psql -v ON_ERROR_STOP=1 -U "$DB_USER" -d "$DB_NAME" < "$SQL_FILE"
