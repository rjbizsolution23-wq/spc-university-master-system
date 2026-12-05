-- SPC University Master Trust Corpus D1 Schema
CREATE TABLE IF NOT EXISTS volumes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT UNIQUE,
    category TEXT,
    passage_count INTEGER,
    char_count INTEGER
);

CREATE TABLE IF NOT EXISTS corpus_chunks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    volume_title TEXT,
    category TEXT,
    chunk_index INTEGER,
    content TEXT
);

CREATE VIRTUAL TABLE IF NOT EXISTS corpus_fts USING fts5(
    volume_title,
    category,
    content,
    content='corpus_chunks',
    content_rowid='id'
);
