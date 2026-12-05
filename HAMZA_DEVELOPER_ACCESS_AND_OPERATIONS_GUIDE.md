# 🛠️ HAMZA'S DEVELOPER ACCESS & OPERATIONS GUIDE
### Cloudflare Edge Architecture, Database Layer, TrustGPT OS & Member Portal Integration
**Prepared for:** Hamza (Lead Web Developer & Systems Engineer)  
**From:** Rick Jefferson (Managing Principal, RJ Business Solutions)  
**Repository:** `https://github.com/rjbizsolution23-wq/spc-university-master-system`  
**Latest Update:** 2026-12-05

---

## 📌 Executive Summary for Hamza

Welcome to the unified developer guide for **SPC University**, **TrustGPT AI Operating System**, and the **Cloudflare Edge Infrastructure**.

This guide gives you complete transparency, repository access, and step-by-step instructions so you can inspect, modify, run locally, and deploy code across the entire stack.

### Key Architecture Principle:
> **Zero Changes to WordPress Origin Files.**  
> Your origin WordPress server (`108.163.192.202`) and its database remain 100% untouched. Cloudflare Workers run at the CDN edge as an intelligent reverse proxy and application gateway. They intercept requests, inject the TrustGPT AI assistant, protect book routes, and serve the member AI app—while passing all normal WordPress pages, themes, and plugins straight through to your server.

---

## 🔗 1. Repository Access & Downloads

You can access all source code, schemas, and configurations via either method:

1. **Public GitHub Repository**:  
   [https://github.com/rjbizsolution23-wq/spc-university-master-system](https://github.com/rjbizsolution23-wq/spc-university-master-system)
2. **Direct 1-Click ZIP Download**:  
   [https://github.com/rjbizsolution23-wq/spc-university-master-system/archive/refs/heads/main.zip](https://github.com/rjbizsolution23-wq/spc-university-master-system/archive/refs/heads/main.zip)
3. **Clone via Git**:
   ```bash
   git clone https://github.com/rjbizsolution23-wq/spc-university-master-system.git
   cd spc-university-master-system
   ```

---

## 📂 2. Repository Layout & What Lives Where

```text
spc-university-master-system/
├── database/                                          # Unified Cloudflare D1 Schemas & Backups
│   ├── trustgpt_db_schema.sql                         # Production D1 Schema (users, messages, memories, ledger, etc.)
│   ├── spcu_master_corpus_schema.sql                  # Corpus D1 Schema (volumes, corpus_chunks, corpus_fts FTS5)
│   ├── sovereign_factory_ledger_schema.sql            # Content Factory D1 Schema (factory_jobs)
│   ├── backup_all_databases.sh                        # Automated 1-command snapshot script
│   └── DATABASE_REGISTRY_AND_SYNC_AUDIT.md            # Full verification matrix & bindings reference
│
├── trustgpt-saas/                                     # WORKER #1: TrustGPT App & AI Engine
│   ├── wrangler.toml                                  # Cloudflare Worker configuration & bindings
│   ├── schema.sql                                     # D1 initial schema (users, usage, messages)
│   ├── schema_v2.sql                                  # D1 schema v2 (credits, api_keys, ledger, jobs)
│   ├── schema_v3.sql                                  # D1 schema v3 (memories)
│   ├── vectors.ndjson                                 # 2,260 curated legal passages + 1024-D embeddings
│   ├── src/
│   │   ├── index.js                                   # API routes, AI model cascades, auth, stripe/paypal
│   │   ├── ui.js                                      # Single-Page App (SPA) UI served at /app
│   │   └── kb.json                                    # Local fast-fallback knowledge base
│
├── portal-books-brandkit-worker/                      # WORKER #2: Edge Wrapper & Brand Kit
│   ├── wrangler.toml                                  # Routes: spcuniversity.com/*, member.spcuniversity.com/*
│   ├── src/
│   │   └── index.js                                   # HTMLRewriter: injects AI bar/chatbot, gates /books/
│   └── public/
│       ├── books/                                     # 6 Unabridged Flagship Textbooks (HTML)
│       └── brand-kit/                                 # 39 brand assets (logos, mockups, covers)
│
├── master-trust-corpus/                               # Master Trust Corpus & SQLite Datasets
│   ├── spcu_master_trust_corpus.db                    # 4.76 MB SQLite Database (173 volumes, 2,260 chunks, FTS5)
│   ├── build_world_trust_omnibus_25vols.py            # Corpus compiler
│   └── expand_world_trust_corpus.py                   # Corpus generator
│
├── deploy-all.sh                                      # Deploys both Cloudflare Workers in 1 command
└── HAMZA_DEVELOPER_ACCESS_AND_OPERATIONS_GUIDE.md     # This guide
```

---

## 🗄️ 3. Cloudflare Databases, Vector DB & Caches

All databases are active on Cloudflare and tracked in Git:

### A. Cloudflare D1 (Serverless SQLite at the Edge)
1. **`trustgpt-db`** (`f1c39c1f-a77a-4989-90ff-9da45a6cc90e`):
   - **Tables**: `users` (105 accounts), `messages` (253 chats), `memories` (18 user facts), `usage` (46 quota records), `ledger` (15 credit transactions), `api_keys`, `jobs`.
   - **Binding in code**: `env.DB`
2. **`spcu-master-corpus-db`** (`ee5a44ab-d079-4475-9f9b-e80b33d48267`):
   - **Tables**: `volumes`, `corpus_chunks`, `corpus_fts` (FTS5 search index).
   - **Binding in code**: `env.CORPUS_DB`
3. **`sovereign-factory-db`** (`87644f1b-e215-49b1-8726-7487778264c1`):
   - **Tables**: `factory_jobs`.
   - **Binding in code**: `env.FACTORY_DB`

### B. Cloudflare Vectorize (Vector Search)
- **Index Name**: `trustgpt-kb` (`24fcec37-e90d-4b63-a97b-26c4f289a973`)
- **Dimensions**: `1024` (Cosine metric)
- **Contents**: 2,300 indexed legal and trust passages powered by `@cf/baai/bge-large-en-v1.5`.
- **Binding in code**: `env.VECTORIZE`

### C. Cloudflare KV (Edge Key-Value Cache)
- **Namespace**: `TRUSTGPT_KV` (`d9f74d8d05fa406392f34ace46876a74`)
- **Contents**: 758 keys (pre-cached book chapters `mbook:*` and secure admin sessions).
- **Binding in code**: `env.KV`

### D. Cloudflare R2 (Object Storage)
- **Bucket**: `trustgpt-media`
- **Contents**: Uploaded media, user profile pictures, and generated documents.
- **Binding in code**: `env.MEDIA`

---

## 💻 4. Local Development Setup (Quickstart)

### Prerequisites
- **Node.js** (v18 or v20+ recommended)
- **Wrangler CLI** (installed via npm or pnpm):
  ```bash
  npm install -g wrangler
  ```

### Step 1: Log In to Cloudflare (or set API Token)
```bash
wrangler login
# OR export credentials in your shell:
export CLOUDFLARE_API_TOKEN="<your_api_token>"
export CLOUDFLARE_ACCOUNT_ID="3ccbc7fb8314ac7a4a8908079ed583ed"
```

### Step 2: Run TrustGPT SaaS Locally
```bash
cd trustgpt-saas
npm install
wrangler dev --remote
```
`--remote` allows your local dev worker to safely query the remote Cloudflare D1, Vectorize, and Workers AI instances in real time.

### Step 3: Run Portal Edge Worker Locally
```bash
cd ../portal-books-brandkit-worker
npm install
wrangler dev
```

---

## 🚀 5. How to Deploy Updates

To deploy changes to production:

### Option A: 1-Command Deployment (Recommended)
From the repository root:
```bash
bash deploy-all.sh
```
This builds and deploys both `trustgpt` and `spc-university-portal` to the global Cloudflare edge network.

### Option B: Deploy Workers Individually
- To deploy TrustGPT AI:
  ```bash
  cd trustgpt-saas
  wrangler deploy
  ```
- To deploy Portal / Brandkit / Book Vault:
  ```bash
  cd portal-books-brandkit-worker
  wrangler deploy
  ```

---

## 🔄 6. How Member Authentication & SSO Works

If you are updating the Member Back-Office on WordPress / PHP, here is how authentication connects to TrustGPT:

1. **Member Login**:
   When a user logs in to `member.spcuniversity.com/login`, the member session is created on WordPress as usual.
2. **SSO into TrustGPT**:
   The portal worker or WordPress can authenticate the member into TrustGPT by posting to `/api/member-sso` or setting the cookie:
   ```javascript
   // Cookie name: spcu_member_vault
   // Or query parameter: ?member_token=<jwt_token>
   ```
3. **Direct App Route**:
   The member can click "TrustGPT AI" in the member dashboard or navigate directly to:
   ```
   https://member.spcuniversity.com/app
   ```
   If logged in, they are instantly authenticated without entering another password.

---

## 💾 7. How to Run Database Backups

We have provided an automated backup script in `database/backup_all_databases.sh`:

```bash
cd database
bash backup_all_databases.sh
```
This automatically exports:
1. Full SQL dump of `trustgpt-db` into `database/private_backups/<timestamp>/trustgpt-db.sql`.
2. Full SQL dump of `spcu-master-corpus-db`.
3. Full SQL dump of `sovereign-factory-db`.
4. JSON export of all `TRUSTGPT_KV` keys.

---

## 🛡️ 8. How to Safely Revert Any Change (Emergency Handshake)

If you ever need to disable an edge feature or bypass Cloudflare Workers completely:

1. **Bypass Workers via Cloudflare Dashboard**:
   - Go to Cloudflare Dashboard → `spcuniversity.com` → **Workers Routes**.
   - You can disable or delete the route matching `spcuniversity.com/*` or `member.spcuniversity.com/*`.
   - Traffic will immediately flow directly to your origin server at `108.163.192.202` without going through any Worker code.
2. **Rollback Worker Deployments in 1 Click**:
   ```bash
   cd trustgpt-saas && wrangler rollback
   cd ../portal-books-brandkit-worker && wrangler rollback
   ```
   Cloudflare keeps versioned immutable snapshots of every deployment, allowing instant 0-second rollbacks.

---

## 📞 Questions & Support

If you have any questions about any endpoint, binding, or database schema, reach out directly to **Rick Jefferson** or open an issue on the GitHub repository.
