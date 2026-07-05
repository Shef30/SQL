-- ==========================================================
-- Query 21 : Total Employees
-- ==========================================================

SELECT COUNT(*) AS total_employees
FROM employees;

-- ==========================================================
-- Query 22 : Total Salary
-- ==========================================================

SELECT SUM(salary) AS total_salary
FROM employees;

-- ==========================================================
-- Query 23 : Average Salary
-- ==========================================================

SELECT ROUND(AVG(salary),2) AS average_salary
FROM employees;

-- ==========================================================
-- Query 24 : Highest Salary
-- ==========================================================

SELECT MAX(salary) AS highest_salary
FROM employees;

-- ==========================================================
-- Query 25 : Lowest Salary
-- ==========================================================

SELECT MIN(salary) AS lowest_salary
FROM employees;-- ==========================================================
-- Query 25 : Lowest Salary
-- ==========================================================

SELECT MIN(salary) AS lowest_salary
FROM employees;

-- ==========================================================
-- Query 26 : Employee Count by Department
-- ==========================================================

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

-- ==========================================================
-- Query 27 : Average Salary by Department
-- ==========================================================

SELECT
    department_id,
    ROUND(AVG(salary),2) AS average_salary
FROM employees
GROUP BY department_id;

-- ==========================================================
-- Query 28 : Highest Salary by Department
-- ==========================================================

SELECT
    department_id,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id;

-- ==========================================================
-- Query 29 : HAVING Clause
-- ==========================================================

SELECT
    department_id,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5;

-- ==========================================================
-- Query 30 : Department Salary Budget
-- ==========================================================

SELECT
    department_id,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
ORDER BY total_salary DESC;

