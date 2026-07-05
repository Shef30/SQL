-- ==========================================================
-- Function 1 : Annual Salary
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_annual_salary
(
    monthly_salary DECIMAL(10,2)
)
RETURNS DECIMAL(12,2)

DETERMINISTIC

BEGIN

    RETURN monthly_salary * 12;

END $$

DELIMITER ;

-- ==========================================================
-- Function 2 : Bonus (10%)
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_bonus
(
salary DECIMAL(10,2)
)

RETURNS DECIMAL(10,2)

DETERMINISTIC

BEGIN

RETURN salary * 0.10;

END $$

DELIMITER ;
-- ==========================================================
-- Function 3 : Full Name
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_full_name
(
fname VARCHAR(50),
lname VARCHAR(50)
)

RETURNS VARCHAR(120)

DETERMINISTIC

BEGIN

RETURN CONCAT(fname,' ',lname);

END $$

DELIMITER ;

-- ==========================================================
-- Function 4 : Experience (Years)
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_experience
(
hireDate DATE
)

RETURNS INT

DETERMINISTIC

BEGIN

RETURN TIMESTAMPDIFF(YEAR,hireDate,CURDATE());

END $$

DELIMITER ;
-- ==========================================================
-- Function 5 : Salary Grade
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_salary_grade
(
salary DECIMAL(10,2)
)

RETURNS VARCHAR(20)

DETERMINISTIC

BEGIN

DECLARE grade VARCHAR(20);

IF salary >= 150000 THEN
SET grade='A';

ELSEIF salary >=100000 THEN
SET grade='B';

ELSEIF salary >=70000 THEN
SET grade='C';

ELSE
SET grade='D';

END IF;

RETURN grade;

END $$

DELIMITER ;
-- ==========================================================
-- Function 6 : Department Name
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_department_name
(
dept_id INT
)

RETURNS VARCHAR(100)

READS SQL DATA

BEGIN

DECLARE dept VARCHAR(100);

SELECT department_name
INTO dept
FROM departments
WHERE department_id=dept_id;

RETURN dept;

END $$

DELIMITER ;
-- ==========================================================
-- Function 7 : Remaining Project Budget
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_remaining_budget
(
budget DECIMAL(12,2),
spent DECIMAL(12,2)
)

RETURNS DECIMAL(12,2)

DETERMINISTIC

BEGIN

RETURN budget-spent;

END $$

DELIMITER ;
-- ==========================================================
-- Function 8 : Attendance Status
-- ==========================================================
DELIMITER $$

CREATE FUNCTION fn_attendance_status
(
status VARCHAR(20)
)

RETURNS VARCHAR(50)

DETERMINISTIC

BEGIN

IF status='Present' THEN
RETURN 'Available';

ELSEIF status='Leave' THEN
RETURN 'On Leave';

ELSE
RETURN 'Absent';

END IF;

END $$

DELIMITER ;