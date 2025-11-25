# Workday Data Conversion Project

## Overview
Simulates an ERP → Workday employee data conversion. Demonstrates ETL-style transformation using PostgreSQL: date standardization, status mapping, and department lookup.

## Tools
- PostgreSQL
- psql / DBeaver
- GitHub (this repo)

## How to run
1. Run `01_create_tables.sql`
2. Run `02_insert_sample_data.sql`
3. Run `03_transformation_logic.sql`
4. Verify with `SELECT * FROM workday_employees;`
5. Export CSV if desired

## Transformation rules
- Date formats supported: `MM-DD-YYYY`, `MM/DD/YY`, `MM/DD/YYYY`, `YYYY/MM/DD`, `YYYY-MM-DD`
- Status codes: `A` -> `Active`, `I` -> `Inactive`
- Names normalized to Proper Case via `initcap`
- Dept codes mapped via `dept_lookup`

## Deliverables
- SQL scripts: `/sql/*.sql`
- Sample data CSV: `/data/legacy_employees.csv`
- Final CSV output: `/data/workday_employees_converted.csv`
- Screenshots: `/screenshots/`

## Why this matters for Workday
Workday conversions require careful mapping, data validation, and standardized formats before loading. This project demonstrates those core skills.