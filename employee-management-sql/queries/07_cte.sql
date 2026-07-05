-- ==========================================================
-- Query 66 : Basic CTE
-- ==========================================================

WITH high_salary_employees AS
(
    SELECT
        employee_id,
        first_name,
        salary
    FROM employees
    WHERE salary > 100000
)

SELECT *
FROM high_salary_employees;

-- ==========================================================
-- Query 67 : Department Average Salary
-- ==========================================================

WITH department_average AS
(
    SELECT
        department_id,
        AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)

SELECT
    d.department_name,
    da.avg_salary
FROM department_average da
JOIN departments d
ON da.department_id = d.department_id;

-- ==========================================================
-- Query 68 : Above Department Average
-- ==========================================================

WITH department_average AS
(
    SELECT
        department_id,
        AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)

SELECT
    e.employee_id,
    e.first_name,
    d.department_name,
    e.salary,
    da.avg_salary
FROM employees e
JOIN department_average da
ON e.department_id = da.department_id
JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary > da.avg_salary;

-- ==========================================================
-- Query 69 : Multiple CTEs
-- ==========================================================

WITH department_average AS
(
    SELECT
        department_id,
        AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
),

department_count AS
(
    SELECT
        department_id,
        COUNT(*) AS total_employees
    FROM employees
    GROUP BY department_id
)

SELECT
    d.department_name,
    dc.total_employees,
    ROUND(da.avg_salary,2) AS average_salary
FROM departments d
JOIN department_average da
ON d.department_id = da.department_id
JOIN department_count dc
ON d.department_id = dc.department_id;

-- ==========================================================
-- Query 70 : Top 3 Salaries Per Department
-- =======================================================

WITH ranked_employees AS
(
    SELECT
        employee_id,
        first_name,
        department_id,
        salary,
        DENSE_RANK() OVER
        (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)

SELECT *
FROM ranked_employees
WHERE salary_rank <= 3;