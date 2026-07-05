-- ==========================================================
-- View 1 : Employee Details
-- ==========================================================

CREATE OR REPLACE VIEW vw_employee_details AS

SELECT
    e.employee_id,
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    d.department_name,
    e.job_title,
    e.salary,
    e.hire_date
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

-- ==========================================================
-- View 2 : Department Salary Report
-- ==========================================================
CREATE OR REPLACE VIEW vw_department_salary AS

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    ROUND(AVG(e.salary),2) AS average_salary,
    SUM(e.salary) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- ==========================================================
-- View 3 : Employee Project Report
-- ==========================================================
CREATE OR REPLACE VIEW vw_employee_projects AS

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    p.project_name,
    p.budget
FROM employees e
JOIN employee_projects ep
ON e.employee_id = ep.employee_id
JOIN projects p
ON ep.project_id = p.project_id;

-- ==========================================================
-- View 4 : Attendance Report
-- ==========================================================
CREATE OR REPLACE VIEW vw_attendance AS

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee_name,
    a.attendance_date,
    a.status
FROM attendance a
JOIN employees e
ON a.employee_id = e.employee_id;

-- ==========================================================
-- View 5 : Current Salary Report
-- ==========================================================
CREATE OR REPLACE VIEW vw_current_salary AS

SELECT
    employee_id,
    CONCAT(first_name,' ',last_name) AS employee_name,
    salary
FROM employees;

-- ==========================================================
-- View 6: Manager Report
-- ==========================================================
CREATE OR REPLACE VIEW vw_manager_report AS

SELECT
    CONCAT(e.first_name,' ',e.last_name) AS employee,
    CONCAT(m.first_name,' ',m.last_name) AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- ==========================================================
-- View 7: High Salary Employees
-- ==========================================================
CREATE OR REPLACE VIEW vw_high_salary_employees AS

SELECT
    employee_id,
    first_name,
    last_name,
    salary
FROM employees
WHERE salary > 100000;

-- ==========================================================
-- View 8: Project Assignment Summary
-- ==========================================================
CREATE OR REPLACE VIEW vw_project_summary AS

SELECT
    p.project_name,
    COUNT(ep.employee_id) AS total_employees
FROM projects p
LEFT JOIN employee_projects ep
ON p.project_id = ep.project_id
GROUP BY p.project_name;