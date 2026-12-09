CREATE TABLE IF NOT EXISTS orders (id TEXT PRIMARY KEY, created_at TEXT NOT NULL, name TEXT NOT NULL, phone TEXT NOT NULL, address TEXT NOT NULL, qty INTEGER NOT NULL, unit_price REAL, status TEXT NOT NULL DEFAULT 'pending');
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS pricing (id INTEGER PRIMARY KEY, price REAL, updated TEXT);
