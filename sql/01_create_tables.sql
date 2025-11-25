-- Creating previous ERP Data


CREATE TABLE IF NOT EXISTS legacy_employees (
	employee_id TEXT Primary Key,
	first_name TEXT,
	last_name TEXT,
	birthdate TEXT,     --messy string formats are intentional
	status TEXT,
	dept_code TEXT
);

CREATE TABLE IF NOT EXISTS dept_lookup (
	dept_code TEXT Primary KEY,
	dept_name TEXT
);

CREATE TABLE IF NOT EXISTS workday_employees (
	employee_id TEXT PRIMARY KEY,
	full_name TEXT,
	birthdate DATE,
	status TEXT,
	department TEXT
);
