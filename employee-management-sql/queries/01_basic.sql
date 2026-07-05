-- ==========================================================
-- Query 1 : Display all employees
-- ==========================================================

SELECT *
FROM employees;

-- ==========================================================
-- Query 2 : Display selected columns
-- ==========================================================

SELECT
    employee_id,
    first_name,
    last_name,
    job_title,
    salary
FROM employees;

-- ==========================================================
-- Query 3 : Employees in IT Department
-- ==========================================================

SELECT
    employee_id,
    first_name,
    last_name,
    job_title
FROM employees
WHERE department_id = 2;

-- ==========================================================
-- Query 4 : Salary > 100000
-- ==========================================================

SELECT
    first_name,
    last_name,
    salary
FROM employees
WHERE salary > 100000;

-- ==========================================================
-- Query 5 : Female Employees
-- ==========================================================

SELECT
    employee_id,
    first_name,
    last_name
FROM employees
WHERE gender = 'Female';

-- ==========================================================
-- Query 6 : Employees hired after 2022
-- ==========================================================

SELECT
    first_name,
    hire_date
FROM employees
WHERE hire_date > '2022-12-31';

-- ==========================================================
-- Query 7 : Highest Salary First
-- ==========================================================

SELECT
    first_name,
    salary
FROM employees
ORDER BY salary DESC;

-- ==========================================================
-- Query 8 : Top 5 Highest Paid Employees
-- ==========================================================

SELECT
    employee_id,
    first_name,
    last_name,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- ==========================================================
-- Query 9 : Salary Between 70K and 100K
-- ==========================================================

SELECT
    first_name,
    salary
FROM employees
WHERE salary BETWEEN 70000 AND 100000;

-- ==========================================================
-- Query 10 : First name starts with A
-- ==========================================================

SELECT
    first_name,
    last_name
FROM employees
WHERE first_name LIKE 'A%';

