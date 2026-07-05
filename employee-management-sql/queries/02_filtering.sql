-- ==========================================================
-- Query 11 : Salary Between 60K and 90K
-- ==========================================================

SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE salary BETWEEN 60000 AND 90000;

-- ==========================================================
-- Query 12 : AND Operator
-- ==========================================================

SELECT employee_id, first_name, salary
FROM employees
WHERE department_id = 1
AND salary > 60000;

-- ==========================================================
-- Query 13 : OR Operator
-- ==========================================================

SELECT employee_id, first_name, department_id
FROM employees
WHERE department_id = 1
OR department_id = 3;

-- ==========================================================
-- Query 14 : NOT Operator
-- ==========================================================

SELECT employee_id, first_name, department_id
FROM employees
WHERE NOT department_id = 2;

-- ==========================================================
-- Query 15 : IN Operator
-- ==========================================================

SELECT employee_id, first_name, department_id
FROM employees
WHERE department_id IN (1,3,4);

-- ==========================================================
-- Query 16 : NOT IN Operator
-- ==========================================================

SELECT employee_id, first_name, department_id
FROM employees
WHERE department_id NOT IN (1,3);

-- ==========================================================
-- Query 17 : IS NOT NULL
-- ==========================================================

SELECT employee_id, first_name, manager_id
FROM employees
WHERE manager_id IS NOT NULL;

-- ==========================================================
-- Query 18 : IS NULL
-- ==========================================================

SELECT employee_id, first_name, manager_id
FROM employees
WHERE manager_id IS NULL;

-- ==========================================================
-- Query 19 : Multiple ORDER BY
-- ==========================================================

SELECT employee_id, first_name, department_id, salary
FROM employees
ORDER BY department_id ASC, salary DESC;

-- ==========================================================
-- Query 20 : LIKE
-- ==========================================================

SELECT employee_id, first_name, last_name
FROM employees
WHERE last_name LIKE '%a';

