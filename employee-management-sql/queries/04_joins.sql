-- ==========================================================
-- Query 31 : Employee with Department Name
-- ==========================================================

SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;

-- ==========================================================
-- Query 32 : Employees and Projects
-- ==========================================================

SELECT
    e.first_name,
    p.project_name
FROM employees e
INNER JOIN employee_projects ep
ON e.employee_id = ep.employee_id
INNER JOIN projects p
ON ep.project_id = p.project_id;

-- ==========================================================
-- Query 33 : Employees with Salary History
-- ==========================================================

SELECT
    e.first_name,
    sh.old_salary,
    sh.new_salary,
    sh.changed_date
FROM employees e
INNER JOIN salary_history sh
ON e.employee_id = sh.employee_id;

-- ==========================================================
-- Query 34 : Employee and Manager
-- ==========================================================

SELECT
    e.first_name AS Employee,
    m.first_name AS Manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- ==========================================================
-- Query 35 : Employees Per Project
-- ==========================================================

SELECT
    p.project_name,
    COUNT(ep.employee_id) AS total_employees
FROM projects p
LEFT JOIN employee_projects ep
ON p.project_id = ep.project_id
GROUP BY p.project_id, p.project_name;

-- ==========================================================
-- Query 36 : Department Salary Budget
-- ==========================================================
SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- ==========================================================
-- Query 37 : Employees Without Any Project
-- ==========================================================

SELECT
    e.employee_id,
    e.first_name
FROM employees e
LEFT JOIN employee_projects ep
ON e.employee_id = ep.employee_id
WHERE ep.employee_id IS NULL;

-- ==========================================================
-- Query 38 : Projects Without Employees
-- ==========================================================

SELECT
    p.project_name
FROM projects p
LEFT JOIN employee_projects ep
ON p.project_id = ep.project_id
WHERE ep.project_id IS NULL;

-- ==========================================================
-- Query 39 : Department Wise Average Salary
-- ==========================================================

SELECT
    d.department_name,
    ROUND(AVG(e.salary),2) AS average_salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- ==========================================================
-- Query 40 : Employees Working on Multiple Projects
-- ==========================================================

SELECT
    e.first_name,
    COUNT(ep.project_id) AS total_projects
FROM employees e
JOIN employee_projects ep
ON e.employee_id = ep.employee_id
GROUP BY e.employee_id, e.first_name
HAVING COUNT(ep.project_id) > 1;

-- ==========================================================
-- Query 41 : Highest Paid Employee in Each Department
-- ==========================================================

SELECT
    d.department_name,
    MAX(e.salary) AS highest_salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- ==========================================================
-- Query 42 : Total Budget Managed by Each Department
-- ==========================================================
SELECT
    d.department_name,
    SUM(DISTINCT p.budget) AS total_project_budget
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
JOIN employee_projects ep
ON e.employee_id = ep.employee_id
JOIN projects p
ON ep.project_id = p.project_id
GROUP BY d.department_name;

-- ==========================================================
-- Query 43 : Attendance with Employee Name
-- ==========================================================
SELECT
    e.first_name,
    a.attendance_date,
    a.status
FROM attendance a
JOIN employees e
ON a.employee_id = e.employee_id;

-- ==========================================================
-- Query 44 : Employees with Number of Attendance Records
-- ==========================================================
SELECT
    e.first_name,
    COUNT(a.attendance_id) AS attendance_count
FROM employees e
LEFT JOIN attendance a
ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.first_name;

-- ==========================================================
-- Query 45 : Complete Employee Report
-- ==========================================================
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.department_name,
    e.job_title,
    p.project_name,
    a.status
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.department_id
LEFT JOIN employee_projects ep
    ON e.employee_id = ep.employee_id
LEFT JOIN projects p
    ON ep.project_id = p.project_id
LEFT JOIN attendance a
    ON e.employee_id = a.employee_id;
    