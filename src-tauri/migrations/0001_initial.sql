CREATE TABLE IF NOT EXISTS twelve_week_years (
  id          TEXT PRIMARY KEY,
  title       TEXT NOT NULL,
  start_date  TEXT NOT NULL,
  end_date    TEXT NOT NULL,
  created_at  TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at  TEXT NOT NULL DEFAULT (datetime('now')),
  deleted_at  TEXT
);

CREATE TABLE IF NOT EXISTS visions (
  id                  TEXT PRIMARY KEY,
  content             TEXT NOT NULL,
  horizon             TEXT NOT NULL CHECK (horizon IN ('3yr', '1yr')),
  twelve_week_year_id TEXT NOT NULL REFERENCES twelve_week_years(id),
  created_at          TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at          TEXT NOT NULL DEFAULT (datetime('now')),
  deleted_at          TEXT
);

CREATE TABLE IF NOT EXISTS goals (
  id                  TEXT PRIMARY KEY,
  title               TEXT NOT NULL,
  description         TEXT,
  twelve_week_year_id TEXT NOT NULL REFERENCES twelve_week_years(id),
  vision_id           TEXT REFERENCES visions(id),
  created_at          TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at          TEXT NOT NULL DEFAULT (datetime('now')),
  deleted_at          TEXT
);

CREATE TABLE IF NOT EXISTS tactics (
  id           TEXT PRIMARY KEY,
  goal_id      TEXT NOT NULL REFERENCES goals(id),
  title        TEXT NOT NULL,
  due_week     INTEGER NOT NULL CHECK (due_week BETWEEN 1 AND 12),
  is_complete  INTEGER NOT NULL DEFAULT 0,
  completed_at TEXT,
  created_at   TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at   TEXT NOT NULL DEFAULT (datetime('now')),
  deleted_at   TEXT
);

CREATE TABLE IF NOT EXISTS weeks (
  id                  TEXT PRIMARY KEY,
  twelve_week_year_id TEXT NOT NULL REFERENCES twelve_week_years(id),
  week_number         INTEGER NOT NULL CHECK (week_number BETWEEN 1 AND 12),
  start_date          TEXT NOT NULL,
  end_date            TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS scorecards (
  id               TEXT PRIMARY KEY,
  week_id          TEXT NOT NULL UNIQUE REFERENCES weeks(id),
  tactics_planned  INTEGER NOT NULL DEFAULT 0,
  tactics_complete INTEGER NOT NULL DEFAULT 0,
  score_pct        REAL NOT NULL DEFAULT 0,
  updated_at       TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS reviews (
  id                 TEXT PRIMARY KEY,
  week_id            TEXT NOT NULL UNIQUE REFERENCES weeks(id),
  wins               TEXT,
  lessons            TEXT,
  focus_next_week    TEXT,
  created_at         TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at         TEXT NOT NULL DEFAULT (datetime('now'))
);
