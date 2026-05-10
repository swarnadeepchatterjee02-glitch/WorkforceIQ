-- WorkforceIQ: Database Schema
-- TABLE 1: departments
CREATE TABLE departments (
    department_id    INTEGER PRIMARY KEY,
    department_name  TEXT NOT NULL UNIQUE,
    cost_center      TEXT NOT NULL,
    manager_name     TEXT,
    headcount_budget INTEGER DEFAULT 0
);

-- TABLE 2: salary_bands
CREATE TABLE salary_bands (
    band_id       INTEGER PRIMARY KEY,
    band_name     TEXT NOT NULL UNIQUE,
    job_level     INTEGER NOT NULL,
    salary_min    REAL NOT NULL,
    salary_median REAL NOT NULL,
    salary_max    REAL NOT NULL
);

-- TABLE 3: employees
CREATE TABLE employees (
    employee_id        INTEGER PRIMARY KEY,
    first_name         TEXT NOT NULL,
    last_name          TEXT NOT NULL,
    gender             TEXT CHECK(gender IN ('Male','Female','Non-Binary')),
    age                INTEGER CHECK(age BETWEEN 18 AND 65),
    department_id      INTEGER NOT NULL REFERENCES departments(department_id),
    job_title          TEXT NOT NULL,
    band_id            INTEGER NOT NULL REFERENCES salary_bands(band_id),
    monthly_salary     REAL NOT NULL,
    hire_date          TEXT NOT NULL,
    performance_score  INTEGER CHECK(performance_score BETWEEN 1 AND 5),
    satisfaction_score INTEGER CHECK(satisfaction_score BETWEEN 1 AND 5),
    work_life_balance  INTEGER CHECK(work_life_balance BETWEEN 1 AND 5),
    overtime_flag      TEXT CHECK(overtime_flag IN ('Yes','No')) DEFAULT 'No',
    status             TEXT CHECK(status IN ('Active','Resigned','Terminated','Retired')) DEFAULT 'Active'
);

-- TABLE 4: attrition_records
CREATE TABLE attrition_records (
    attrition_id       INTEGER PRIMARY KEY,
    employee_id        INTEGER NOT NULL REFERENCES employees(employee_id),
    exit_date          TEXT NOT NULL,
    exit_reason        TEXT CHECK(exit_reason IN (
                           'Better Opportunity','Salary Dissatisfaction',
                           'Work-Life Balance','Relocation','Personal Reasons',
                           'Manager Issues','Career Growth','Involuntary Termination')),
    exit_type          TEXT CHECK(exit_type IN ('Voluntary','Involuntary')),
    notice_period_days INTEGER DEFAULT 30,
    replacement_cost   REAL DEFAULT 0
);

-- TABLE 5: audit_log
CREATE TABLE audit_log (
    log_id      INTEGER PRIMARY KEY,
    table_name  TEXT NOT NULL,
    action_type TEXT CHECK(action_type IN ('INSERT','UPDATE','DELETE')),
    record_id   INTEGER,
    changed_by  TEXT DEFAULT 'analyst',
    changed_at  TEXT DEFAULT (datetime('now')),
    notes       TEXT
);
