-- FoodSafety Insights Database Schema

CREATE TABLE IF NOT EXISTS establishments (
    est_id INTEGER PRIMARY KEY,
    name TEXT,
    address TEXT,
    borough TEXT,
    zip_code TEXT,
    cuisine TEXT,
    group_outlets INTEGER,
    permit_date TEXT
);

CREATE TABLE IF NOT EXISTS inspections (
    inspection_id INTEGER PRIMARY KEY,
    est_id INTEGER,
    inspection_date TEXT,
    inspection_type TEXT,
    action TEXT,
    score INTEGER,
    grade TEXT,
    FOREIGN KEY (est_id) REFERENCES establishments(est_id)
);

CREATE TABLE IF NOT EXISTS violation_codes (
    violation_code TEXT PRIMARY KEY,
    description TEXT,
    category TEXT,
    is_critical INTEGER,
    points INTEGER
);

CREATE TABLE IF NOT EXISTS violations (
    violation_id INTEGER PRIMARY KEY,
    inspection_id INTEGER,
    violation_code TEXT,
    critical_flag TEXT,
    FOREIGN KEY (inspection_id) REFERENCES inspections(inspection_id),
    FOREIGN KEY (violation_code) REFERENCES violation_codes(violation_code)
);