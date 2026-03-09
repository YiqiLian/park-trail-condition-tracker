CREATE TABLE IF NOT EXISTS trail_reports (
    report_id SERIAL PRIMARY KEY,
    park_name TEXT NOT NULL,
    trail_name TEXT NOT NULL,
    condition_level TEXT NOT NULL,
    issue_notes TEXT,
    hazard_count INTEGER NOT NULL,
    report_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);