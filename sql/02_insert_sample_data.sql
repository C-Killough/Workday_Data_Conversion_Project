-- 02_insert_sample_data.sql
INSERT INTO legacy_employees (employee_id, first_name, last_name, birthdate, status, dept_code) VALUES
('001','Sam','Walters','1-2-1991','A','HR01'),
('002','Kell','Thompson','03/15/89','I','ACC1'),
('003','Dan','Miller','1990/07/22','A','ENG5'),
('004','alex','johnson','12/05/1987','A','HR01'),
('005','marie','neill','1988-11-17','I','MK02');

INSERT INTO dept_lookup (dept_code, dept_name) VALUES
('HR01','Human Resources'),
('ACC1','Accounting'),
('ENG5','Engineering'),
('MK02','Marketing');