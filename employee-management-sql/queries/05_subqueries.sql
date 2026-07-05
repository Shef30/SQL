-- ==========================================================
-- Query 46 : Employees earning more than average salary
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

-- ==========================================================
-- Query 47 : Highest Paid Employee
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary
FROM employees
WHERE salary =
(
    SELECT MAX(salary)
    FROM employees
);

-- ==========================================================
-- Query 48 : Employees in AI Chatbot Project
-- ==========================================================

SELECT
    employee_id,
    first_name
FROM employees
WHERE employee_id IN
(
    SELECT employee_id
    FROM employee_projects
    WHERE project_id =
    (
        SELECT project_id
        FROM projects
        WHERE project_name = 'AI Chatbot'
    )
);

-- ==========================================================
-- Query 49 : Departments Having Employees
-- ==========================================================

SELECT
    department_name
FROM departments
WHERE department_id IN
(
    SELECT DISTINCT department_id
    FROM employees
);

-- ==========================================================
-- Query 50 : Employees Without Salary History
-- ==========================================================

SELECT
    employee_id,
    first_name
FROM employees
WHERE employee_id NOT IN
(
    SELECT employee_id
    FROM salary_history
);

-- ==========================================================
-- Query 51 : EXISTS
-- ==========================================================

SELECT
    employee_id,
    first_name
FROM employees e
WHERE EXISTS
(
    SELECT 1
    FROM employee_projects ep
    WHERE ep.employee_id = e.employee_id
);

-- ==========================================================
-- Query 52 : NOT EXISTS
-- ==========================================================

SELECT
    employee_id,
    first_name
FROM employees e
WHERE NOT EXISTS
(
    SELECT 1
    FROM employee_projects ep
    WHERE ep.employee_id = e.employee_id
);

-- ==========================================================
-- Query 53 : Correlated Subquery
-- ==========================================================

SELECT
    e.employee_id,
    e.first_name,
    e.salary,
    e.department_id
FROM employees e
WHERE e.salary >
(
    SELECT AVG(salary)
    FROM employees
    WHERE department_id = e.department_id
);

-- ==========================================================
-- Query 54 : Highest Budget Project
-- ==========================================================

SELECT
    project_name,
    budget
FROM projects
WHERE budget =
(
    SELECT MAX(budget)
    FROM projects
);

-- ==========================================================
-- Query 55 : Employees Reporting to Amit
-- ==========================================================

SELECT
    employee_id,
    first_name,
    last_name
FROM employees
WHERE manager_id =
(
    SELECT employee_id
    FROM employees
    WHERE first_name = 'Amit'
      AND last_name = 'Patel'
);