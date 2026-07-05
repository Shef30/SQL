-- ==========================================================
-- Index 1 : Email Index
-- ==========================================================
CREATE INDEX idx_employee_email
ON employees(email);
-- ==========================================================
-- Index 2 : Department Index
-- ==========================================================
CREATE INDEX idx_department
ON employees(department_id);
-- ==========================================================
-- Index 3 : Salary Index
-- ==========================================================
CREATE INDEX idx_salary
ON employees(salary);
-- ==========================================================
-- Index 4 : Hire Date
-- ==========================================================
CREATE INDEX idx_hire_date
ON employees(hire_date);
-- ==========================================================
-- Index 5 : Project Name
-- ==========================================================
CREATE INDEX idx_project_name
ON projects(project_name);
-- ==========================================================
-- Index 6 : Attendance Date
-- ==========================================================
CREATE INDEX idx_attendance_date
ON attendance(attendance_date);
-- ==========================================================
-- Index 7 : Composite Index
-- ==========================================================
CREATE INDEX idx_department_salary
ON employees(department_id,salary);
-- ==========================================================
-- Index 8 : Employee Projects
-- ==========================================================
CREATE INDEX idx_employee_project

ON employee_projects

(employee_id,project_id);
-- ==========================================================
-- Index 9 : Salary History
-- ==========================================================
CREATE INDEX idx_salary_history

ON salary_history(employee_id);
-- ==========================================================
-- Index 10 : Attendance Status
-- ==========================================================
CREATE INDEX idx_attendance_status

ON attendance(status);