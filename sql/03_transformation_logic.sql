-- Use CASE	with regex checks to apply the correct to_date format.

DROP TABLE IF EXISTS workday_employees;

CREATE TABLE workday_employees AS
SELECT
	le.employee_id,
	initcap(trim(le.first_name) || ' ' || trim(le.last_name)) AS full_name,
	CASE
		WHEN le.birthdate ~ '^[0-9]{1,2}-[0-9]{1,2}-[0-9]{4}$' THEN to_date(le.birthdate, 'MM-DD-YYYY')
		WHEN le.birthdate ~ '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{2}$' THEN to_date(le.birthdate, 'MM/DD/YY')
    	WHEN le.birthdate ~ '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$' THEN to_date(le.birthdate, 'MM/DD/YYYY')
    	WHEN le.birthdate ~ '^[0-9]{4}/[0-9]{1,2}/[0-9]{1,2}$' THEN to_date(le.birthdate, 'YYYY/MM/DD')
    	WHEN le.birthdate ~ '^[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}$' THEN to_date(le.birthdate, 'YYYY-MM-DD')
    	ELSE NULL
	END AS birthdate,
	CASE
		WHEN upper(trim(le.status)) = 'A' THEN 'Active'
		WHEN upper(trim(le.status)) = 'I' THEN 'Inactive'
		ELSE initcap(lower(trim(le.status)))
	END AS status,
	COALESCE(dl.dept_name, 'UNKNOWN') AS department
FROM legacy_employees le
LEFT JOIN dept_lookup dl ON le.dept_code = dl.dept_code
ORDER BY employee_id;