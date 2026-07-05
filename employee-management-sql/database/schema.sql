-- Create the database
CREATE DATABASE employee_management;

-- Select the database
USE employee_management;

-- ==========================================
-- Departments
-- ==========================================

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL
);

-- ==========================================
-- Employees
-- ==========================================

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,

    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,

    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) UNIQUE,

    gender ENUM('Male','Female','Other') NOT NULL,

    hire_date DATE NOT NULL,

    job_title VARCHAR(100) NOT NULL,

    salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),

    department_id INT NOT NULL,

    manager_id INT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    CONSTRAINT fk_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);

-- ==========================================
-- Projects
-- ==========================================

CREATE TABLE projects (

    project_id INT AUTO_INCREMENT PRIMARY KEY,

    project_name VARCHAR(100) NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE,

    budget DECIMAL(12,2) CHECK (budget >= 0)
);

-- ==========================================
-- Employee Projects
-- ==========================================

CREATE TABLE employee_projects (

    employee_id INT,

    project_id INT,

    assigned_date DATE DEFAULT (CURRENT_DATE),

    PRIMARY KEY (employee_id, project_id),

    CONSTRAINT fk_emp_project_employee
        FOREIGN KEY(employee_id)
        REFERENCES employees(employee_id),

    CONSTRAINT fk_emp_project_project
        FOREIGN KEY(project_id)
        REFERENCES projects(project_id)
);

-- ==========================================
-- Salary History
-- ==========================================

CREATE TABLE salary_history (

    history_id INT AUTO_INCREMENT PRIMARY KEY,

    employee_id INT NOT NULL,

    old_salary DECIMAL(10,2),

    new_salary DECIMAL(10,2),

    changed_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_salary_employee
        FOREIGN KEY(employee_id)
        REFERENCES employees(employee_id)
);

-- ==========================================
-- Attendance
-- ==========================================

CREATE TABLE attendance (

    attendance_id INT AUTO_INCREMENT PRIMARY KEY,

    employee_id INT NOT NULL,

    attendance_date DATE NOT NULL,

    status ENUM('Present','Absent','Leave')
    DEFAULT 'Present',

    CONSTRAINT fk_attendance_employee
        FOREIGN KEY(employee_id)
        REFERENCES employees(employee_id)
);