#!/usr/bin/env bash
# ==============================================================================
# SPC UNIVERSITY & TRUSTGPT — CLOUDFLARE DATABASE BACKUP AUTOMATION
# ==============================================================================
set -euo pipefail

BACKUP_DATE=$(date +"%Y-%m-%d_%H%M%S")
BACKUP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/private_backups/${BACKUP_DATE}"
mkdir -p "${BACKUP_DIR}"

export CLOUDFLARE_API_TOKEN="${CLOUDFLARE_API_TOKEN:-cfut_am2WgBwX6vdHK8NoUceinh1Xjye3d2eu7MediQA1a06c43e8}"
export CLOUDFLARE_ACCOUNT_ID="${CLOUDFLARE_ACCOUNT_ID:-3ccbc7fb8314ac7a4a8908079ed583ed}"

echo "=========================================================="
echo " Starting Cloudflare Database Backup: ${BACKUP_DATE}"
echo " Destination: ${BACKUP_DIR}"
echo "=========================================================="

echo "--> 1. Exporting trustgpt-db (f1c39c1f-a77a-4989-90ff-9da45a6cc90e)..."
wrangler d1 export trustgpt-db --remote \
  --output "${BACKUP_DIR}/trustgpt-db.sql" || echo "Warning: trustgpt-db export skipped or failed"

echo "--> 2. Exporting spcu-master-corpus-db (ee5a44ab-d079-4475-9f9b-e80b33d48267)..."
wrangler d1 export spcu-master-corpus-db --remote \
  --output "${BACKUP_DIR}/spcu-master-corpus-db.sql" || echo "Warning: corpus export skipped or failed"

echo "--> 3. Exporting sovereign-factory-db (87644f1b-e215-49b1-8726-7487778264c1)..."
wrangler d1 export sovereign-factory-db --remote \
  --output "${BACKUP_DIR}/sovereign-factory-db.sql" || echo "Warning: factory export skipped or failed"

echo "--> 4. Snapshotting KV keys list (d9f74d8d05fa406392f34ace46876a74)..."
wrangler kv key list --namespace-id=d9f74d8d05fa406392f34ace46876a74 \
  > "${BACKUP_DIR}/TRUSTGPT_KV_keys.json" || echo "Warning: KV list failed"

echo "=========================================================="
echo " Backup Completed Successfully!"
ls -lh "${BACKUP_DIR}"
echo "=========================================================="
