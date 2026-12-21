#!/usr/bin/env sh
set -eu

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="backup_${TIMESTAMP}.sql"

pg_dump -U "${POSTGRES_USER:-oms_user}" -h "${POSTGRES_HOST:-localhost}" "${POSTGRES_DB:-oms_tasks}" > "${BACKUP_FILE}"
echo "Backup written to ${BACKUP_FILE}"
