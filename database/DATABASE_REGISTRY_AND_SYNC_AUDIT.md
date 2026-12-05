# 🏛️ CLOUDFLARE & CODEBASE DATABASE AUDIT & SYNC REGISTRY
# Sovereign Architecture for Rick Jefferson | RJ Business Solutions & SPC University
# Verified Temporal Anchor: 2026-12-05 | Cloudflare-First · Zero-Defect · Full Parity

---

## 1. EXECUTIVE VERIFICATION MATRIX

| Storage Layer | Cloudflare Resource / Binding | Cloudflare ID / Namespace | Codebase Path / File | Live Status | Row / Object Count |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Primary D1 SQL** | `trustgpt-db` (`DB`) | `f1c39c1f-a77a-4989-90ff-9da45a6cc90e` | `SPC-UNIVERSITY-MASTER-SYSTEM/database/trustgpt_db_schema.sql` | 🟢 Verified Live | 105 users, 253 msgs, 18 mems, 46 usage, 15 ledger |
| **Corpus D1 SQL** | `spcu-master-corpus-db` | `ee5a44ab-d079-4475-9f9b-e80b33d48267` | `SPC-UNIVERSITY-MASTER-SYSTEM/database/spcu_master_corpus_schema.sql` | 🟢 Verified Live | Schemas + FTS5 initialized |
| **Factory D1 SQL** | `sovereign-factory-db` | `87644f1b-e215-49b1-8726-7487778264c1` | `SPC-UNIVERSITY-MASTER-SYSTEM/database/sovereign_factory_ledger_schema.sql` | 🟢 Verified Live | Schemas initialized |
| **Vector DB** | `trustgpt-kb` (`VECTORIZE`) | `24fcec37-e90d-4b63-a97b-26c4f289a973` | `SPC-UNIVERSITY-MASTER-SYSTEM/trustgpt-saas/vectors.ndjson` (1.07MB) & `vectors_wp.ndjson` (36.7MB) | 🟢 Verified Live | 2,300 vectors (1024-D cosine) |
| **KV Storage** | `TRUSTGPT_KV` (`KV`) | `d9f74d8d05fa406392f34ace46876a74` | `SPC-UNIVERSITY-MASTER-SYSTEM/trustgpt-saas/src/kb.json` (fallback corpus) | 🟢 Verified Live | 758 keys (cached books & admin sessions) |
| **R2 Object Store** | `trustgpt-media` (`MEDIA`) | `trustgpt-media` bucket | `SPC-UNIVERSITY-MASTER-SYSTEM/trustgpt-saas/wrangler.toml` binding | 🟢 Verified Live | 1 media asset (1.07 MB) |
| **Local SQLite Corpus**| SQLite Binary | Local file | `SPC-UNIVERSITY-MASTER-SYSTEM/master-trust-corpus/spcu_master_trust_corpus.db` | 🟢 Committed in Git | 173 volumes, 2,260 passages, FTS5 index |
| **Local Factory Ledger**| SQLite Binary | Local file | `SOVEREIGN-CONTENT-FACTORY/factory_ledger.db` | 🟢 Active on disk | 1 completed factory job |

---

## 2. DETAILED D1 DATABASE SCHEMAS & LIVE RECORDS

### A. Primary Production D1: `trustgpt-db`
- **Cloudflare Database ID**: `f1c39c1f-a77a-4989-90ff-9da45a6cc90e`
- **Region**: `WNAM`
- **Schema File**: [trustgpt_db_schema.sql](file:///Users/kalivibecoding/Downloads/Super-agents266/SPC-UNIVERSITY-MASTER-SYSTEM/database/trustgpt_db_schema.sql)
- **Tables & Verified Row Counts**:
  1. `users` (`105` rows): Stores user accounts, bcrypt/argon password hashes, salts, subscription plans (`student`, `mastery`, etc.), creation timestamps, and credit balances.
  2. `messages` (`253` rows): Conversation history between users and TrustGPT AI assistants, including verified legal sources citations.
  3. `usage` (`46` rows): Daily query rate-limiting and quota tracking per user (`user_id`, `day`, `count`).
  4. `memories` (`18` rows): Long-term contextual facts recalled across sessions per user.
  5. `ledger` (`15` rows): Credit audit trail for purchases, subscription renewals, and usage debits.
  6. `api_keys` (`1` row): Enterprise API keys and prefix lookups.
  7. `jobs` (`0` rows): Background document generation and video analysis jobs.

### B. Master Trust Corpus D1: `spcu-master-corpus-db`
- **Cloudflare Database ID**: `ee5a44ab-d079-4475-9f9b-e80b33d48267`
- **Region**: `WNAM`
- **Schema File**: [spcu_master_corpus_schema.sql](file:///Users/kalivibecoding/Downloads/Super-agents266/SPC-UNIVERSITY-MASTER-SYSTEM/database/spcu_master_corpus_schema.sql)
- **Tables**:
  1. `volumes`: Metadata on 173 master volumes across sovereign trusts, statutory trust law, UCC, asset protection, and equity jurisprudence.
  2. `corpus_chunks`: Granular textbook passages chunked for semantic and keyword retrieval.
  3. `corpus_fts`: SQLite FTS5 virtual table for lightning-fast edge full-text search.

### C. Sovereign Content Factory D1: `sovereign-factory-db`
- **Cloudflare Database ID**: `87644f1b-e215-49b1-8726-7487778264c1`
- **Region**: `WNAM`
- **Schema File**: [sovereign_factory_ledger_schema.sql](file:///Users/kalivibecoding/Downloads/Super-agents266/SPC-UNIVERSITY-MASTER-SYSTEM/database/sovereign_factory_ledger_schema.sql)
- **Tables**:
  1. `factory_jobs`: Tracks autonomous 24/7 video and image generation pipelines, LoRA profiles, prompt trajectories, hop completion states, and output asset links.

---

## 3. VECTORIZE & KV CACHE ARCHITECTURE

### A. Cloudflare Vectorize: `trustgpt-kb`
- **Index ID**: `24fcec37-e90d-4b63-a97b-26c4f289a973`
- **Dimensions**: `1024` (matches `@cf/baai/bge-large-en-v1.5`)
- **Metric**: `cosine`
- **Vectors Ingestion Source**:
  - `SPC-UNIVERSITY-MASTER-SYSTEM/trustgpt-saas/vectors.ndjson` (1.07 MB — 2,260 core curated passages)
  - `SPC-UNIVERSITY-MASTER-SYSTEM/trustgpt-saas/vectors_wp.ndjson` (36.7 MB — comprehensive university corpus)
- **Live Vector Count**: `2,300` indexed vectors actively querying on Cloudflare.

### B. Cloudflare KV: `TRUSTGPT_KV`
- **Namespace ID**: `d9f74d8d05fa406392f34ace46876a74`
- **Total Remote Keys**: `758` keys
- **Contents**:
  - `admin_session:*`: Secure edge admin authentication sessions
  - `mbook:*`: Passages and chapters pre-cached for sub-10ms edge retrieval without querying D1 or Vectorize repeatedly.

---

## 4. WRANGLER TOML CONFIGURATION BINDINGS

All workers in the ecosystem access these databases using the following standard bindings in `wrangler.toml`:

```toml
# Primary User & Chat Database
[[d1_databases]]
binding = "DB"
database_name = "trustgpt-db"
database_id = "f1c39c1f-a77a-4989-90ff-9da45a6cc90e"

# Master Trust Corpus Database
[[d1_databases]]
binding = "CORPUS_DB"
database_name = "spcu-master-corpus-db"
database_id = "ee5a44ab-d079-4475-9f9b-e80b33d48267"

# Sovereign Factory Ledger Database
[[d1_databases]]
binding = "FACTORY_DB"
database_name = "sovereign-factory-db"
database_id = "87644f1b-e215-49b1-8726-7487778264c1"

# Cloudflare Vectorize Knowledge Base
[[vectorize]]
binding = "VECTORIZE"
index_name = "trustgpt-kb"

# High-Speed Passage & Session Cache
[[kv_namespaces]]
binding = "KV"
id = "d9f74d8d05fa406392f34ace46876a74"

# R2 Media Asset Storage
[[r2_buckets]]
binding = "MEDIA"
bucket_name = "trustgpt-media"
```

---

## 5. AUTOMATED DISASTER RECOVERY & BACKUP

- **Automated Script**: [backup_all_databases.sh](file:///Users/kalivibecoding/Downloads/Super-agents266/SPC-UNIVERSITY-MASTER-SYSTEM/database/backup_all_databases.sh)
- **Private Snapshots**: Stored locally in `database/private_backups/` and protected by `.gitignore` to prevent sensitive credentials from ever being published publicly.
- **Latest Full SQL Snapshot**: `database/private_backups/trustgpt-db-2026-12-05.sql` (1.1 MB — contains full D1 data dump including all 105 user records, ledger history, messages, and memories).
