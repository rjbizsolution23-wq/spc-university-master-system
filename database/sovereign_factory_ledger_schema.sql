CREATE TABLE factory_jobs (
            job_id TEXT PRIMARY KEY,
            brand TEXT NOT NULL,
            topic TEXT NOT NULL,
            formats TEXT NOT NULL,
            lora_profile TEXT NOT NULL,
            status TEXT NOT NULL,
            current_hop INTEGER NOT NULL DEFAULT 0,
            retries INTEGER NOT NULL DEFAULT 0,
            output_dir TEXT NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL,
            telemetry_json TEXT DEFAULT '{}'
        );
