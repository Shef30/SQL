-- ==========================================================
-- Query 56 : ROW_NUMBER()
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num
FROM employees;

-- ==========================================================
-- Query 57 : RANK()
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employees;

-- ==========================================================
-- Query 58 : DENSE_RANK()
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM employees;

-- ==========================================================
-- Query 59 : Department Salary Ranking
-- ==========================================================

SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    DENSE_RANK() OVER(
        PARTITION BY department_id
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;

-- ==========================================================
-- Query 60 : Running Salary Total
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    SUM(salary)
    OVER(ORDER BY employee_id) AS running_total
FROM employees;

-- ==========================================================
-- Query 61 : Department Salary Total
-- ==========================================================

SELECT
    employee_id,
    first_name,
    department_id,
    salary,
    SUM(salary)
    OVER(PARTITION BY department_id) AS department_total_salary
FROM employees;

-- ==========================================================
-- Query 62 : LAG()
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    LAG(salary)
    OVER(ORDER BY salary DESC) AS previous_salary
FROM employees;

-- ==========================================================
-- Query 63 : LEAD()
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    LEAD(salary)
    OVER(ORDER BY salary DESC) AS next_salary
FROM employees;

-- ==========================================================
-- Query 64 : Salary Difference
-- ==========================================================

SELECT
    employee_id,
    first_name,
    salary,
    salary -
    LAG(salary)
    OVER(ORDER BY salary DESC) AS salary_difference
FROM employees;

-- ==========================================================
-- Query 65 : Highest Paid Employee Per Department
-- ==========================================================

SELECT *
FROM
(
    SELECT
        employee_id,
        first_name,
        department_id,
        salary,
        ROW_NUMBER()
        OVER(
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS rn
    FROM employees
) ranked
WHERE rn = 1;