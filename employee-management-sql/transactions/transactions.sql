-- ==========================================================
-- Transaction 1 : COMMIT
-- ==========================================================
START TRANSACTION;

UPDATE employees
SET salary = salary + 5000
WHERE employee_id = 10;

COMMIT;

-- ==========================================================
-- Transaction 2 : ROLLBACK
-- ==========================================================
START TRANSACTION;

UPDATE employees
SET salary = salary + 10000
WHERE employee_id = 11;

ROLLBACK;
-- ==========================================================
-- Transaction 3 : SAVEPOINT
-- ==========================================================

START TRANSACTION;

UPDATE employees
SET salary = salary + 2000
WHERE employee_id = 12;

SAVEPOINT salary_update;

UPDATE employees
SET salary = salary + 5000
WHERE employee_id = 13;

ROLLBACK TO salary_update;

COMMIT;
-- ==========================================================
-- Transaction 4 : Multiple Updates
-- ==========================================================

START TRANSACTION;

UPDATE employees
SET salary = salary + 3000
WHERE employee_id = 14;

UPDATE employees
SET salary = salary + 3000
WHERE employee_id = 15;

UPDATE employees
SET salary = salary + 3000
WHERE employee_id = 16;

COMMIT;
-- ==========================================================
-- Transaction 5 : Insert and Rollback
-- ==========================================================

START TRANSACTION;

INSERT INTO departments
(department_name, location)
VALUES
('Research','Pune');

ROLLBACK;
