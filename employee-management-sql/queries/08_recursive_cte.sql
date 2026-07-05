-- ==========================================================
-- Query 71 : Organization Hierarchy
-- ==========================================================

WITH RECURSIVE employee_hierarchy AS
(
    -- Anchor Member
    SELECT
        employee_id,
        first_name,
        last_name,
        manager_id,
        1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    -- Recursive Member
    SELECT
        e.employee_id,
        e.first_name,
        e.last_name,
        e.manager_id,
        eh.level + 1
    FROM employees e
    JOIN employee_hierarchy eh
        ON e.manager_id = eh.employee_id
)

SELECT *
FROM employee_hierarchy
ORDER BY level, employee_id;

-- ==========================================================
-- Query 72 : Employee → Manager Hierarchy
-- ==========================================================
WITH RECURSIVE hierarchy AS
(
    SELECT
        employee_id,
        CONCAT(first_name,' ',last_name) AS employee_name,
        manager_id,
        CONCAT(first_name,' ',last_name) AS hierarchy_path
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        CONCAT(e.first_name,' ',e.last_name),
        e.manager_id,
        CONCAT(h.hierarchy_path,' -> ',e.first_name,' ',e.last_name)
    FROM employees e
    JOIN hierarchy h
        ON e.manager_id = h.employee_id
)

SELECT *
FROM hierarchy;

-- ==========================================================
-- Query 73 : Number of Employees at Each Level
-- ==========================================================
WITH RECURSIVE hierarchy AS
(
    SELECT
        employee_id,
        manager_id,
        1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.manager_id,
        h.level + 1
    FROM employees e
    JOIN hierarchy h
        ON e.manager_id = h.employee_id
)

SELECT
    level,
    COUNT(*) AS total_employees
FROM hierarchy
GROUP BY level
ORDER BY level;

-- ==========================================================
-- Query 74 : All Employees Reporting to the CEO
-- ==========================================================
WITH RECURSIVE hierarchy AS
(
    SELECT
        employee_id,
        first_name,
        manager_id
    FROM employees
    WHERE employee_id = 1

    UNION ALL

    SELECT
        e.employee_id,
        e.first_name,
        e.manager_id
    FROM employees e
    JOIN hierarchy h
        ON e.manager_id = h.employee_id
)

SELECT *
FROM hierarchy;

-- ==========================================================
-- Query 75 : Organization Chart
-- ==========================================================
WITH RECURSIVE hierarchy AS
(
    SELECT
        employee_id,
        manager_id,
        CONCAT(first_name,' ',last_name) AS employee_name,
        0 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    SELECT
        e.employee_id,
        e.manager_id,
        CONCAT(e.first_name,' ',e.last_name),
        h.level + 1
    FROM employees e
    JOIN hierarchy h
        ON e.manager_id = h.employee_id
)

SELECT
    CONCAT(REPEAT('    ', level), employee_name) AS organization_chart
FROM hierarchy;