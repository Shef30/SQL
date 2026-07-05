-- ==========================================================
-- Trigger 1 : Log New Employee
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_after_employee_insert
AFTER INSERT
ON employees
FOR EACH ROW

BEGIN

INSERT INTO employee_audit
(
employee_id,
action_type,
description
)

VALUES
(
NEW.employee_id,
'INSERT',
'New employee added'
);

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 2 : Log Salary Updates
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_salary_update

AFTER UPDATE

ON employees

FOR EACH ROW

BEGIN

IF OLD.salary <> NEW.salary THEN

INSERT INTO salary_history
(
employee_id,
old_salary,
new_salary,
changed_date
)

VALUES
(
NEW.employee_id,
OLD.salary,
NEW.salary,
CURDATE()
);

END IF;

END$$

DELIMITER ;

-- ==========================================================
-- Trigger 3 : Prevent Negative Salary
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_validate_salary

BEFORE INSERT

ON employees

FOR EACH ROW

BEGIN

IF NEW.salary<0 THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Salary cannot be negative';

END IF;

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 4 : Prevent Department Delete
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_department_delete

BEFORE DELETE

ON departments

FOR EACH ROW

BEGIN

IF EXISTS
(
SELECT 1

FROM employees

WHERE department_id=OLD.department_id
)

THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Department has employees';

END IF;

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 5 : Log Employee Delete
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_employee_delete

AFTER DELETE

ON employees

FOR EACH ROW

BEGIN

INSERT INTO employee_audit
(
employee_id,
action_type,
description
)

VALUES
(
OLD.employee_id,
'DELETE',
'Employee deleted'
);

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 6 : Prevent Duplicate Email
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_unique_email

BEFORE INSERT

ON employees

FOR EACH ROW

BEGIN

IF EXISTS
(
SELECT 1

FROM employees

WHERE email=NEW.email
)

THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Duplicate Email';

END IF;

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 7 : Log Department Changes
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_department_change

AFTER UPDATE

ON employees

FOR EACH ROW

BEGIN

IF OLD.department_id<>NEW.department_id THEN

INSERT INTO employee_audit
(
employee_id,
action_type,
description
)

VALUES
(
NEW.employee_id,
'TRANSFER',
CONCAT('Moved from Department ',
OLD.department_id,
' to ',
NEW.department_id)
);

END IF;

END$$

DELIMITER ;
-- ==========================================================
-- Trigger 8 : Validate Future Hire Date
-- ==========================================================
DELIMITER $$

CREATE TRIGGER trg_validate_hiredate

BEFORE INSERT

ON employees

FOR EACH ROW

BEGIN

IF NEW.hire_date>CURDATE() THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Future hire date not allowed';

END IF;

END$$

DELIMITER ;