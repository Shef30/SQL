# Employee Management SQL Database

A comprehensive **Employee Management Database** project built using **MySQL 8.0**. This project demonstrates database design, SQL querying, and advanced database programming concepts commonly used in enterprise applications.

## Project Overview

The Employee Management SQL Database simulates a real-world HR system used to manage employees, departments, projects, attendance, and salary history.

It covers everything from basic SQL queries to advanced topics such as window functions, recursive CTEs, stored procedures, triggers, transactions, and indexing.

---

## Technologies Used

* MySQL 8.0+
* MySQL Workbench
* Git
* GitHub

---

## Database Schema

The project contains the following tables:

| Table             | Description                        |
| ----------------- | ---------------------------------- |
| departments       | Stores department information      |
| employees         | Stores employee records            |
| projects          | Stores company projects            |
| employee_projects | Maps employees to projects         |
| salary_history    | Tracks employee salary changes     |
| attendance        | Stores employee attendance records |
| employee_audit    | Audit table used by triggers       |

---

## Project Structure

```text
Employee-Management-SQL/
│
├── database/
│   ├── schema.sql
│   ├── 01_departments.sql
│   ├── 02_employees.sql
│   ├── 03_projects.sql
│   ├── 04_employee_projects.sql
│   ├── 05_salary_history.sql
│   └── 06_attendance.sql
│
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering_sorting.sql
│   ├── 03_aggregate_functions.sql
│   ├── 04_joins.sql
│   ├── 05_subqueries.sql
│   ├── 06_window_functions.sql
│   ├── 07_cte.sql
│   └── 08_recursive_cte.sql
│
├── views/
│   └── views.sql
│
├── procedures/
│   └── procedures.sql
│
├── functions/
│   └── functions.sql
│
├── triggers/
│   └── triggers.sql
│
├── indexes/
│   └── indexes.sql
│
├── transactions/
│   └── transactions.sql
│
├── screenshots/
│
├── README.md
├── LICENSE
└── .gitignore
```

---

## SQL Concepts Covered

### Database Design

* Relational Database Design
* Primary Keys
* Foreign Keys
* Constraints
* Self-Referencing Relationships

### SQL Queries

* SELECT
* WHERE
* ORDER BY
* GROUP BY
* HAVING
* Aggregate Functions
* Joins
* Subqueries
* Window Functions
* CTEs
* Recursive CTEs

### Database Objects

* Views
* Stored Procedures
* User Defined Functions
* Triggers

### Performance

* Indexes
* Composite Indexes
* EXPLAIN
* Query Optimization

### Transactions

* START TRANSACTION
* COMMIT
* ROLLBACK
* SAVEPOINT

---

## Project Statistics

| Item                 | Count |
| -------------------- | ----: |
| Tables               |     7 |
| Employees            |    50 |
| Departments          |     6 |
| Projects             |    10 |
| Employee Assignments |    59 |
| SQL Queries          |    75 |
| Views                |     8 |
| Stored Procedures    |     8 |
| Functions            |     8 |
| Triggers             |     8 |
| Indexes              |    10 |
| Transaction Examples |     5 |

---

## Sample Queries

### Employees with Department Names

```sql
SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;
```

### Top 3 Highest Paid Employees per Department

```sql
SELECT *
FROM (
    SELECT
        employee_id,
        first_name,
        department_id,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
) ranked
WHERE salary_rank <= 3;
```

---

## How to Run the Project

1. Clone the repository.

```bash
git clone https://github.com/Shef30/employee-management-sql.git
```

2. Open **MySQL Workbench**.

3. Create a new database.

```sql
CREATE DATABASE employee_management;

USE employee_management;
```

4. Execute the SQL files in this order:

* `database/schema.sql`
* `database/01_departments.sql`
* `database/02_employees.sql`
* `database/03_projects.sql`
* `database/04_employee_projects.sql`
* `database/05_salary_history.sql`
* `database/06_attendance.sql`

5. Execute the remaining folders:

* `queries/`
* `views/`
* `procedures/`
* `functions/`
* `triggers/`
* `indexes/`
* `transactions/`

---

## Screenshots

Add screenshots inside the `screenshots/` folder.

Suggested screenshots:

* Database Tables
* Employee Data
* Join Queries
* Window Functions
* CTE Results
* Views
* Stored Procedures
* Functions
* Triggers
* Indexes
* EXPLAIN Output

---Attached images are in image folder

## Learning Outcomes

This project demonstrates practical experience with:

* Database Design
* SQL Query Writing
* Data Analysis
* Query Optimization
* Performance Tuning
* Business Logic in SQL
* Transaction Management
* Database Programming
* Git & GitHub Project Organization

---

## Future Improvements

* Add stored procedure error handling
* Add role-based access examples
* Add more reporting views
* Create automated backup scripts
* Add sample datasets for larger-scale testing

---

## Author

**Shefali Kadam**

GitHub: https://github.com/Shef30

## License

This project is licensed under the MIT License.
