-- ==========================================================
-- Procedure 1 : Get All Employees
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_get_all_employees()
BEGIN
    SELECT *
    FROM employees;
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 2 : Get Employees by Department
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_get_employees_by_department
(
    IN p_department_id INT
)
BEGIN
    SELECT
        employee_id,
        first_name,
        last_name,
        job_title,
        salary
    FROM employees
    WHERE department_id = p_department_id;
END $$

DELIMITER ;

-- ==========================================================
-- Procedure 3 : Get Employee by ID
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_get_employee
(
    IN p_employee_id INT
)
BEGIN
    SELECT *
    FROM employees
    WHERE employee_id = p_employee_id;
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 4 : Count Employees in Department
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_department_employee_count
(
    IN p_department_id INT
)
BEGIN
    SELECT
        COUNT(*) AS total_employees
    FROM employees
    WHERE department_id = p_department_id;
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 5 : Employees Above a Salary
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_salary_above
(
    IN p_salary DECIMAL(10,2)
)
BEGIN
    SELECT
        employee_id,
        first_name,
        salary
    FROM employees
    WHERE salary > p_salary;
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 6 : Insert New Department
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_add_department
(
    IN p_department_name VARCHAR(100),
    IN p_location VARCHAR(100)
)
BEGIN
    INSERT INTO departments
    (
        department_name,
        location
    )
    VALUES
    (
        p_department_name,
        p_location
    );
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 7 : Update Employee Salary
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_update_salary
(
    IN p_employee_id INT,
    IN p_new_salary DECIMAL(10,2)
)
BEGIN
    UPDATE employees
    SET salary = p_new_salary
    WHERE employee_id = p_employee_id;
END $$

DELIMITER ;
-- ==========================================================
-- Procedure 8 : Delete Department
-- ==========================================================
DELIMITER $$

CREATE PROCEDURE sp_delete_department
(
    IN p_department_id INT
)
BEGIN
    DELETE
    FROM departments
    WHERE department_id = p_department_id;
END $$

DELIMITER ;
