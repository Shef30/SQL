USE employee_management;

-- ==========================================================
-- Batch 1 : Leadership Team (Employees 1 - 10)
-- ==========================================================

INSERT INTO employees
(first_name,last_name,email,phone,gender,hire_date,job_title,salary,department_id,manager_id)
VALUES

('Rajesh','Sharma','rajesh.sharma@company.com','9876543201','Male','2017-01-10','Chief Executive Officer',250000,2,NULL),

('Priya','Mehta','priya.mehta@company.com','9876543202','Female','2018-03-15','HR Manager',150000,1,1),

('Amit','Patel','amit.patel@company.com','9876543203','Male','2018-04-20','IT Manager',180000,2,1),

('Sneha','Kulkarni','sneha.kulkarni@company.com','9876543204','Female','2018-06-18','Finance Manager',170000,3,1),

('Rahul','Verma','rahul.verma@company.com','9876543205','Male','2019-01-12','Sales Manager',165000,4,1),

('Neha','Joshi','neha.joshi@company.com','9876543206','Female','2019-02-08','Marketing Manager',160000,5,1),

('Vikram','Singh','vikram.singh@company.com','9876543207','Male','2019-03-22','Operations Manager',155000,6,1),

('Anita','Desai','anita.desai@company.com','9876543208','Female','2020-01-15','Senior HR Executive',85000,1,2),

('Karan','Malhotra','karan.malhotra@company.com','9876543209','Male','2020-02-20','Senior Software Engineer',120000,2,3),

('Pooja','Nair','pooja.nair@company.com','9876543210','Female','2020-05-18','Senior Software Engineer',118000,2,3);

-- ==========================================================
-- Batch 2 : IT Team (Employees 11 - 20)
-- ==========================================================

INSERT INTO employees
(first_name,last_name,email,phone,gender,hire_date,job_title,salary,department_id,manager_id)
VALUES

('Arjun','Rao','arjun.rao@company.com','9876543211','Male','2021-01-15','Software Engineer',90000,2,3),

('Meera','Iyer','meera.iyer@company.com','9876543212','Female','2021-03-20','Software Engineer',92000,2,3),

('Rohit','Gupta','rohit.gupta@company.com','9876543213','Male','2021-05-18','Software Engineer',88000,2,3),

('Nisha','Kapoor','nisha.kapoor@company.com','9876543214','Female','2021-08-10','QA Engineer',80000,2,3),

('Aditya','Joshi','aditya.joshi@company.com','9876543215','Male','2022-01-12','QA Engineer',82000,2,3),

('Sakshi','Patil','sakshi.patil@company.com','9876543216','Female','2022-04-25','DevOps Engineer',98000,2,3),

('Yash','Deshmukh','yash.deshmukh@company.com','9876543217','Male','2022-06-18','UI/UX Designer',85000,2,3),

('Ritika','Bose','ritika.bose@company.com','9876543218','Female','2022-09-15','Business Analyst',95000,2,3),

('Harsh','Jain','harsh.jain@company.com','9876543219','Male','2023-02-14','Junior Software Engineer',65000,2,9),

('Kavya','Reddy','kavya.reddy@company.com','9876543220','Female','2023-04-05','Junior Software Engineer',64000,2,10);

-- ==========================================================
-- Batch 3 : HR, Finance & Sales (Employees 21 - 30)
-- ==========================================================

INSERT INTO employees
(first_name,last_name,email,phone,gender,hire_date,job_title,salary,department_id,manager_id)
VALUES

-- HR Department
('Deepa','Menon','deepa.menon@company.com','9876543221','Female','2021-02-10','HR Executive',65000,1,2),

('Rohan','Kulkarni','rohan.kulkarni@company.com','9876543222','Male','2022-01-15','HR Executive',62000,1,2),

('Asha','Patil','asha.patil@company.com','9876543223','Female','2023-03-12','HR Associate',50000,1,8),

-- Finance Department
('Suresh','Iyer','suresh.iyer@company.com','9876543224','Male','2020-07-18','Senior Accountant',90000,3,4),

('Divya','Shah','divya.shah@company.com','9876543225','Female','2021-09-22','Accountant',70000,3,4),

('Manoj','Naik','manoj.naik@company.com','9876543226','Male','2023-01-10','Junior Accountant',55000,3,24),

-- Sales Department
('Ankit','Agarwal','ankit.agarwal@company.com','9876543227','Male','2021-06-15','Sales Executive',75000,4,5),

('Simran','Kaur','simran.kaur@company.com','9876543228','Female','2022-02-20','Sales Executive',72000,4,5),

('Mohit','Bansal','mohit.bansal@company.com','9876543229','Male','2023-04-18','Sales Associate',52000,4,27),

('Pallavi','Joshi','pallavi.joshi@company.com','9876543230','Female','2023-07-05','Sales Associate',50000,4,28);

-- ==========================================================
-- Batch 4 : Marketing & Operations (Employees 31 - 40)
-- ==========================================================

INSERT INTO employees
(first_name,last_name,email,phone,gender,hire_date,job_title,salary,department_id,manager_id)
VALUES

-- Marketing Department
('Riya','Malhotra','riya.malhotra@company.com','9876543231','Female','2021-04-12','Marketing Executive',76000,5,6),

('Akash','Gupta','akash.gupta@company.com','9876543232','Male','2022-06-15','Digital Marketing Specialist',82000,5,6),

('Shruti','Kulkarni','shruti.kulkarni@company.com','9876543233','Female','2023-02-10','Content Writer',58000,5,31),

('Nitin','Verma','nitin.verma@company.com','9876543234','Male','2023-05-18','SEO Specialist',60000,5,32),

('Ishita','Sharma','ishita.sharma@company.com','9876543235','Female','2024-01-15','Marketing Associate',48000,5,31),

-- Operations Department
('Sanjay','Patil','sanjay.patil@company.com','9876543236','Male','2021-03-20','Operations Executive',72000,6,7),

('Komal','Desai','komal.desai@company.com','9876543237','Female','2022-01-18','Operations Executive',70000,6,7),

('Ajay','Nair','ajay.nair@company.com','9876543238','Male','2023-04-08','Logistics Coordinator',58000,6,36),

('Bhavna','Joshi','bhavna.joshi@company.com','9876543239','Female','2023-08-22','Operations Associate',55000,6,37),

('Tushar','Reddy','tushar.reddy@company.com','9876543240','Male','2024-02-12','Inventory Coordinator',52000,6,36);

-- ==========================================================
-- Batch 5 : Final Employees (Employees 41 - 50)
-- ==========================================================

INSERT INTO employees
(first_name,last_name,email,phone,gender,hire_date,job_title,salary,department_id,manager_id)
VALUES

-- Information Technology
('Naveen','Kumar','naveen.kumar@company.com','9876543241','Male','2024-01-08','Junior Software Engineer',62000,2,9),

('Aditi','Mishra','aditi.mishra@company.com','9876543242','Female','2024-02-14','Junior QA Engineer',60000,2,14),

('Kishore','Patel','kishore.patel@company.com','9876543243','Male','2024-03-18','Database Administrator',95000,2,3),

('Sonal','Gupta','sonal.gupta@company.com','9876543244','Female','2024-04-05','Data Analyst',85000,2,3),

('Vivek','Saxena','vivek.saxena@company.com','9876543245','Male','2024-05-10','System Administrator',90000,2,3),

-- Finance
('Preeti','Nair','preeti.nair@company.com','9876543246','Female','2024-01-20','Finance Executive',65000,3,24),

('Ganesh','Rao','ganesh.rao@company.com','9876543247','Male','2024-02-12','Accounts Executive',62000,3,25),

-- Sales
('Kunal','Sharma','kunal.sharma@company.com','9876543248','Male','2024-03-22','Sales Executive',70000,4,5),

-- Human Resources
('Monika','Patel','monika.patel@company.com','9876543249','Female','2024-04-15','HR Coordinator',55000,1,2),

-- Operations
('Arvind','Joshi','arvind.joshi@company.com','9876543250','Male','2024-05-18','Operations Coordinator',60000,6,36);