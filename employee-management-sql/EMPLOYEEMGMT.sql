-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: employee_management
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `attendance_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('Present','Absent','Leave') DEFAULT 'Present',
  PRIMARY KEY (`attendance_id`),
  KEY `fk_attendance_employee` (`employee_id`),
  KEY `idx_attendance_date` (`attendance_date`),
  KEY `idx_attendance_status` (`status`),
  CONSTRAINT `fk_attendance_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (1,1,'2024-07-01','Present'),(2,2,'2024-07-01','Present'),(3,3,'2024-07-01','Present'),(4,4,'2024-07-01','Leave'),(5,5,'2024-07-01','Present'),(6,6,'2024-07-01','Present'),(7,7,'2024-07-01','Absent'),(8,8,'2024-07-01','Present'),(9,9,'2024-07-01','Present'),(10,10,'2024-07-01','Present'),(11,11,'2024-07-01','Present'),(12,12,'2024-07-01','Present'),(13,13,'2024-07-01','Absent'),(14,14,'2024-07-01','Present'),(15,15,'2024-07-01','Present'),(16,16,'2024-07-01','Leave'),(17,17,'2024-07-01','Present'),(18,18,'2024-07-01','Present'),(19,19,'2024-07-01','Present'),(20,20,'2024-07-01','Present'),(21,21,'2024-07-01','Present'),(22,22,'2024-07-01','Leave'),(23,23,'2024-07-01','Present'),(24,24,'2024-07-01','Present'),(25,25,'2024-07-01','Present'),(26,26,'2024-07-01','Present'),(27,27,'2024-07-01','Absent'),(28,28,'2024-07-01','Present'),(29,29,'2024-07-01','Present'),(30,30,'2024-07-01','Present'),(31,31,'2024-07-01','Present'),(32,32,'2024-07-01','Present'),(33,33,'2024-07-01','Present'),(34,34,'2024-07-01','Leave'),(35,35,'2024-07-01','Present'),(36,36,'2024-07-01','Present'),(37,37,'2024-07-01','Present'),(38,38,'2024-07-01','Absent'),(39,39,'2024-07-01','Present'),(40,40,'2024-07-01','Present'),(41,41,'2024-07-01','Present'),(42,42,'2024-07-01','Present'),(43,43,'2024-07-01','Present'),(44,44,'2024-07-01','Present'),(45,45,'2024-07-01','Leave'),(46,46,'2024-07-01','Present'),(47,47,'2024-07-01','Present'),(48,48,'2024-07-01','Present'),(49,49,'2024-07-01','Present'),(50,50,'2024-07-01','Present');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Human Resources','Mumbai'),(2,'Information Technology','Pune'),(3,'Finance','Bengaluru'),(4,'Sales','Delhi'),(5,'Marketing','Hyderabad'),(6,'Operations','Chennai');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_department_delete` BEFORE DELETE ON `departments` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `employee_audit`
--

DROP TABLE IF EXISTS `employee_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_audit` (
  `audit_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int DEFAULT NULL,
  `action_type` varchar(20) DEFAULT NULL,
  `action_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_audit`
--

LOCK TABLES `employee_audit` WRITE;
/*!40000 ALTER TABLE `employee_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `employee_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_projects`
--

DROP TABLE IF EXISTS `employee_projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_projects` (
  `employee_id` int NOT NULL,
  `project_id` int NOT NULL,
  `assigned_date` date DEFAULT (curdate()),
  PRIMARY KEY (`employee_id`,`project_id`),
  KEY `fk_emp_project_project` (`project_id`),
  KEY `idx_employee_project` (`employee_id`,`project_id`),
  CONSTRAINT `fk_emp_project_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `fk_emp_project_project` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_projects`
--

LOCK TABLES `employee_projects` WRITE;
/*!40000 ALTER TABLE `employee_projects` DISABLE KEYS */;
INSERT INTO `employee_projects` VALUES (1,10,'2024-08-01'),(2,1,'2024-01-01'),(2,9,'2024-03-15'),(3,3,'2024-03-01'),(3,6,'2024-01-15'),(3,8,'2024-07-01'),(4,2,'2024-02-15'),(4,10,'2024-08-01'),(5,4,'2024-04-01'),(5,5,'2024-05-01'),(6,7,'2024-06-01'),(6,9,'2024-03-15'),(7,5,'2024-05-01'),(7,8,'2024-07-01'),(8,1,'2024-01-15'),(9,3,'2024-03-05'),(9,6,'2024-01-20'),(10,3,'2024-03-10'),(10,8,'2024-07-10'),(11,3,'2024-04-01'),(12,3,'2024-04-05'),(13,6,'2024-04-08'),(14,6,'2024-04-12'),(15,8,'2024-07-15'),(16,8,'2024-07-20'),(17,7,'2024-06-10'),(18,10,'2024-08-10'),(19,3,'2024-04-18'),(20,9,'2024-05-01'),(21,1,'2024-02-01'),(22,1,'2024-02-10'),(23,9,'2024-05-15'),(24,2,'2024-03-01'),(25,2,'2024-03-10'),(26,10,'2024-08-15'),(27,4,'2024-04-10'),(28,4,'2024-04-20'),(29,5,'2024-05-15'),(30,5,'2024-05-20'),(31,7,'2024-06-15'),(32,7,'2024-06-20'),(33,9,'2024-05-25'),(34,9,'2024-06-01'),(35,7,'2024-07-01'),(36,5,'2024-05-10'),(37,8,'2024-08-01'),(38,5,'2024-06-01'),(39,8,'2024-08-15'),(40,10,'2024-09-01'),(41,3,'2024-09-10'),(42,6,'2024-09-12'),(43,10,'2024-09-15'),(44,10,'2024-09-18'),(45,8,'2024-09-20'),(46,2,'2024-09-25'),(47,2,'2024-09-28'),(48,4,'2024-10-01'),(49,1,'2024-10-05'),(50,5,'2024-10-10');
/*!40000 ALTER TABLE `employee_projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `hire_date` date NOT NULL,
  `job_title` varchar(100) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `department_id` int NOT NULL,
  `manager_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`),
  KEY `fk_manager` (`manager_id`),
  KEY `idx_employee_email` (`email`),
  KEY `idx_department` (`department_id`),
  KEY `idx_salary` (`salary`),
  KEY `idx_hire_date` (`hire_date`),
  KEY `idx_department_salary` (`department_id`,`salary`),
  CONSTRAINT `fk_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `fk_manager` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`employee_id`),
  CONSTRAINT `employees_chk_1` CHECK ((`salary` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Rajesh','Sharma','rajesh.sharma@company.com','9876543201','Male','2017-01-10','Chief Executive Officer',250000.00,2,NULL,'2026-07-05 12:04:32'),(2,'Priya','Mehta','priya.mehta@company.com','9876543202','Female','2018-03-15','HR Manager',150000.00,1,1,'2026-07-05 12:04:32'),(3,'Amit','Patel','amit.patel@company.com','9876543203','Male','2018-04-20','IT Manager',180000.00,2,1,'2026-07-05 12:04:32'),(4,'Sneha','Kulkarni','sneha.kulkarni@company.com','9876543204','Female','2018-06-18','Finance Manager',170000.00,3,1,'2026-07-05 12:04:32'),(5,'Rahul','Verma','rahul.verma@company.com','9876543205','Male','2019-01-12','Sales Manager',165000.00,4,1,'2026-07-05 12:04:32'),(6,'Neha','Joshi','neha.joshi@company.com','9876543206','Female','2019-02-08','Marketing Manager',160000.00,5,1,'2026-07-05 12:04:32'),(7,'Vikram','Singh','vikram.singh@company.com','9876543207','Male','2019-03-22','Operations Manager',155000.00,6,1,'2026-07-05 12:04:32'),(8,'Anita','Desai','anita.desai@company.com','9876543208','Female','2020-01-15','Senior HR Executive',85000.00,1,2,'2026-07-05 12:04:32'),(9,'Karan','Malhotra','karan.malhotra@company.com','9876543209','Male','2020-02-20','Senior Software Engineer',120000.00,2,3,'2026-07-05 12:04:32'),(10,'Pooja','Nair','pooja.nair@company.com','9876543210','Female','2020-05-18','Senior Software Engineer',123000.00,2,3,'2026-07-05 12:04:32'),(11,'Arjun','Rao','arjun.rao@company.com','9876543211','Male','2021-01-15','Software Engineer',90000.00,2,3,'2026-07-05 12:05:21'),(12,'Meera','Iyer','meera.iyer@company.com','9876543212','Female','2021-03-20','Software Engineer',94000.00,2,3,'2026-07-05 12:05:21'),(13,'Rohit','Gupta','rohit.gupta@company.com','9876543213','Male','2021-05-18','Software Engineer',88000.00,2,3,'2026-07-05 12:05:21'),(14,'Nisha','Kapoor','nisha.kapoor@company.com','9876543214','Female','2021-08-10','QA Engineer',83000.00,2,3,'2026-07-05 12:05:21'),(15,'Aditya','Joshi','aditya.joshi@company.com','9876543215','Male','2022-01-12','QA Engineer',85000.00,2,3,'2026-07-05 12:05:21'),(16,'Sakshi','Patil','sakshi.patil@company.com','9876543216','Female','2022-04-25','DevOps Engineer',101000.00,2,3,'2026-07-05 12:05:21'),(17,'Yash','Deshmukh','yash.deshmukh@company.com','9876543217','Male','2022-06-18','UI/UX Designer',85000.00,2,3,'2026-07-05 12:05:21'),(18,'Ritika','Bose','ritika.bose@company.com','9876543218','Female','2022-09-15','Business Analyst',95000.00,2,3,'2026-07-05 12:05:21'),(19,'Harsh','Jain','harsh.jain@company.com','9876543219','Male','2023-02-14','Junior Software Engineer',65000.00,2,9,'2026-07-05 12:05:21'),(20,'Kavya','Reddy','kavya.reddy@company.com','9876543220','Female','2023-04-05','Junior Software Engineer',64000.00,2,10,'2026-07-05 12:05:21'),(21,'Deepa','Menon','deepa.menon@company.com','9876543221','Female','2021-02-10','HR Executive',65000.00,1,2,'2026-07-05 12:06:08'),(22,'Rohan','Kulkarni','rohan.kulkarni@company.com','9876543222','Male','2022-01-15','HR Executive',62000.00,1,2,'2026-07-05 12:06:08'),(23,'Asha','Patil','asha.patil@company.com','9876543223','Female','2023-03-12','HR Associate',50000.00,1,8,'2026-07-05 12:06:08'),(24,'Suresh','Iyer','suresh.iyer@company.com','9876543224','Male','2020-07-18','Senior Accountant',90000.00,3,4,'2026-07-05 12:06:08'),(25,'Divya','Shah','divya.shah@company.com','9876543225','Female','2021-09-22','Accountant',70000.00,3,4,'2026-07-05 12:06:08'),(26,'Manoj','Naik','manoj.naik@company.com','9876543226','Male','2023-01-10','Junior Accountant',55000.00,3,24,'2026-07-05 12:06:08'),(27,'Ankit','Agarwal','ankit.agarwal@company.com','9876543227','Male','2021-06-15','Sales Executive',75000.00,4,5,'2026-07-05 12:06:08'),(28,'Simran','Kaur','simran.kaur@company.com','9876543228','Female','2022-02-20','Sales Executive',72000.00,4,5,'2026-07-05 12:06:08'),(29,'Mohit','Bansal','mohit.bansal@company.com','9876543229','Male','2023-04-18','Sales Associate',52000.00,4,27,'2026-07-05 12:06:08'),(30,'Pallavi','Joshi','pallavi.joshi@company.com','9876543230','Female','2023-07-05','Sales Associate',50000.00,4,28,'2026-07-05 12:06:08'),(31,'Riya','Malhotra','riya.malhotra@company.com','9876543231','Female','2021-04-12','Marketing Executive',76000.00,5,6,'2026-07-05 12:06:53'),(32,'Akash','Gupta','akash.gupta@company.com','9876543232','Male','2022-06-15','Digital Marketing Specialist',82000.00,5,6,'2026-07-05 12:06:53'),(33,'Shruti','Kulkarni','shruti.kulkarni@company.com','9876543233','Female','2023-02-10','Content Writer',58000.00,5,31,'2026-07-05 12:06:53'),(34,'Nitin','Verma','nitin.verma@company.com','9876543234','Male','2023-05-18','SEO Specialist',60000.00,5,32,'2026-07-05 12:06:53'),(35,'Ishita','Sharma','ishita.sharma@company.com','9876543235','Female','2024-01-15','Marketing Associate',48000.00,5,31,'2026-07-05 12:06:53'),(36,'Sanjay','Patil','sanjay.patil@company.com','9876543236','Male','2021-03-20','Operations Executive',72000.00,6,7,'2026-07-05 12:06:53'),(37,'Komal','Desai','komal.desai@company.com','9876543237','Female','2022-01-18','Operations Executive',70000.00,6,7,'2026-07-05 12:06:53'),(38,'Ajay','Nair','ajay.nair@company.com','9876543238','Male','2023-04-08','Logistics Coordinator',58000.00,6,36,'2026-07-05 12:06:53'),(39,'Bhavna','Joshi','bhavna.joshi@company.com','9876543239','Female','2023-08-22','Operations Associate',55000.00,6,37,'2026-07-05 12:06:53'),(40,'Tushar','Reddy','tushar.reddy@company.com','9876543240','Male','2024-02-12','Inventory Coordinator',52000.00,6,36,'2026-07-05 12:06:53'),(41,'Naveen','Kumar','naveen.kumar@company.com','9876543241','Male','2024-01-08','Junior Software Engineer',62000.00,2,9,'2026-07-05 12:07:32'),(42,'Aditi','Mishra','aditi.mishra@company.com','9876543242','Female','2024-02-14','Junior QA Engineer',60000.00,2,14,'2026-07-05 12:07:32'),(43,'Kishore','Patel','kishore.patel@company.com','9876543243','Male','2024-03-18','Database Administrator',95000.00,2,3,'2026-07-05 12:07:32'),(44,'Sonal','Gupta','sonal.gupta@company.com','9876543244','Female','2024-04-05','Data Analyst',85000.00,2,3,'2026-07-05 12:07:32'),(45,'Vivek','Saxena','vivek.saxena@company.com','9876543245','Male','2024-05-10','System Administrator',90000.00,2,3,'2026-07-05 12:07:32'),(46,'Preeti','Nair','preeti.nair@company.com','9876543246','Female','2024-01-20','Finance Executive',65000.00,3,24,'2026-07-05 12:07:32'),(47,'Ganesh','Rao','ganesh.rao@company.com','9876543247','Male','2024-02-12','Accounts Executive',62000.00,3,25,'2026-07-05 12:07:32'),(48,'Kunal','Sharma','kunal.sharma@company.com','9876543248','Male','2024-03-22','Sales Executive',70000.00,4,5,'2026-07-05 12:07:32'),(49,'Monika','Patel','monika.patel@company.com','9876543249','Female','2024-04-15','HR Coordinator',55000.00,1,2,'2026-07-05 12:07:32'),(50,'Arvind','Joshi','arvind.joshi@company.com','9876543250','Male','2024-05-18','Operations Coordinator',60000.00,6,36,'2026-07-05 12:07:32');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_salary` BEFORE INSERT ON `employees` FOR EACH ROW BEGIN

IF NEW.salary<0 THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Salary cannot be negative';

END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_unique_email` BEFORE INSERT ON `employees` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validate_hiredate` BEFORE INSERT ON `employees` FOR EACH ROW BEGIN

IF NEW.hire_date>CURDATE() THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Future hire date not allowed';

END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_employee_insert` AFTER INSERT ON `employees` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_salary_update` AFTER UPDATE ON `employees` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_department_change` AFTER UPDATE ON `employees` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_employee_delete` AFTER DELETE ON `employees` FOR EACH ROW BEGIN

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

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `projects` (
  `project_id` int NOT NULL AUTO_INCREMENT,
  `project_name` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `budget` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`project_id`),
  KEY `idx_project_name` (`project_name`),
  CONSTRAINT `projects_chk_1` CHECK ((`budget` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,'HR Management System','2024-01-01','2024-06-30',1500000.00),(2,'Payroll Automation','2024-02-15','2024-08-31',1200000.00),(3,'E-Commerce Platform','2024-03-01','2024-12-31',5000000.00),(4,'CRM Upgrade','2024-04-01','2024-10-31',2500000.00),(5,'Inventory Management','2024-05-01','2024-11-30',1800000.00),(6,'Mobile Banking App','2024-01-15','2024-12-15',8000000.00),(7,'AI Chatbot','2024-06-01','2025-01-31',3000000.00),(8,'Cloud Migration','2024-07-01','2025-03-31',7000000.00),(9,'Employee Portal','2024-03-15','2024-09-30',1000000.00),(10,'Data Warehouse','2024-08-01','2025-06-30',9000000.00);
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary_history`
--

DROP TABLE IF EXISTS `salary_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `old_salary` decimal(10,2) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `changed_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`history_id`),
  KEY `idx_salary_history` (`employee_id`),
  CONSTRAINT `fk_salary_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary_history`
--

LOCK TABLES `salary_history` WRITE;
/*!40000 ALTER TABLE `salary_history` DISABLE KEYS */;
INSERT INTO `salary_history` VALUES (1,2,130000.00,150000.00,'2023-12-31 18:30:00'),(2,3,160000.00,180000.00,'2023-12-31 18:30:00'),(3,4,150000.00,170000.00,'2023-12-31 18:30:00'),(4,5,145000.00,165000.00,'2023-12-31 18:30:00'),(5,6,140000.00,160000.00,'2023-12-31 18:30:00'),(6,9,100000.00,120000.00,'2024-02-29 18:30:00'),(7,10,98000.00,118000.00,'2024-02-29 18:30:00'),(8,11,80000.00,90000.00,'2024-05-31 18:30:00'),(9,12,82000.00,92000.00,'2024-05-31 18:30:00'),(10,13,78000.00,88000.00,'2024-05-31 18:30:00'),(11,14,70000.00,80000.00,'2024-06-30 18:30:00'),(12,15,72000.00,82000.00,'2024-06-30 18:30:00'),(13,16,85000.00,98000.00,'2024-07-31 18:30:00'),(14,17,75000.00,85000.00,'2024-07-31 18:30:00'),(15,18,85000.00,95000.00,'2024-08-14 18:30:00'),(16,21,55000.00,65000.00,'2024-08-31 18:30:00'),(17,22,52000.00,62000.00,'2024-08-31 18:30:00'),(18,24,80000.00,90000.00,'2024-09-30 18:30:00'),(19,25,60000.00,70000.00,'2024-09-30 18:30:00'),(20,26,45000.00,55000.00,'2024-09-30 18:30:00'),(21,10,118000.00,123000.00,'2026-07-04 18:30:00'),(23,12,92000.00,94000.00,'2026-07-04 18:30:00'),(25,14,80000.00,83000.00,'2026-07-04 18:30:00'),(26,15,82000.00,85000.00,'2026-07-04 18:30:00'),(27,16,98000.00,101000.00,'2026-07-04 18:30:00');
/*!40000 ALTER TABLE `salary_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_attendance`
--

DROP TABLE IF EXISTS `vw_attendance`;
/*!50001 DROP VIEW IF EXISTS `vw_attendance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_attendance` AS SELECT 
 1 AS `employee_name`,
 1 AS `attendance_date`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_current_salary`
--

DROP TABLE IF EXISTS `vw_current_salary`;
/*!50001 DROP VIEW IF EXISTS `vw_current_salary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_current_salary` AS SELECT 
 1 AS `employee_id`,
 1 AS `employee_name`,
 1 AS `salary`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_department_salary`
--

DROP TABLE IF EXISTS `vw_department_salary`;
/*!50001 DROP VIEW IF EXISTS `vw_department_salary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_department_salary` AS SELECT 
 1 AS `department_name`,
 1 AS `total_employees`,
 1 AS `average_salary`,
 1 AS `total_salary`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_employee_details`
--

DROP TABLE IF EXISTS `vw_employee_details`;
/*!50001 DROP VIEW IF EXISTS `vw_employee_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_employee_details` AS SELECT 
 1 AS `employee_id`,
 1 AS `employee_name`,
 1 AS `department_name`,
 1 AS `job_title`,
 1 AS `salary`,
 1 AS `hire_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_employee_projects`
--

DROP TABLE IF EXISTS `vw_employee_projects`;
/*!50001 DROP VIEW IF EXISTS `vw_employee_projects`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_employee_projects` AS SELECT 
 1 AS `employee_name`,
 1 AS `project_name`,
 1 AS `budget`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_high_salary_employees`
--

DROP TABLE IF EXISTS `vw_high_salary_employees`;
/*!50001 DROP VIEW IF EXISTS `vw_high_salary_employees`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_high_salary_employees` AS SELECT 
 1 AS `employee_id`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `salary`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_manager_report`
--

DROP TABLE IF EXISTS `vw_manager_report`;
/*!50001 DROP VIEW IF EXISTS `vw_manager_report`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_manager_report` AS SELECT 
 1 AS `employee`,
 1 AS `manager`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_project_summary`
--

DROP TABLE IF EXISTS `vw_project_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_project_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_project_summary` AS SELECT 
 1 AS `project_name`,
 1 AS `total_employees`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'employee_management'
--

--
-- Dumping routines for database 'employee_management'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_annual_salary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_annual_salary`(
    monthly_salary DECIMAL(10,2)
) RETURNS decimal(12,2)
    DETERMINISTIC
BEGIN

    RETURN monthly_salary * 12;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_attendance_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_attendance_status`(
status VARCHAR(20)
) RETURNS varchar(50) CHARSET utf8mb4
    DETERMINISTIC
BEGIN

IF status='Present' THEN
RETURN 'Available';

ELSEIF status='Leave' THEN
RETURN 'On Leave';

ELSE
RETURN 'Absent';

END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_bonus` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_bonus`(
salary DECIMAL(10,2)
) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN

RETURN salary * 0.10;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_department_name` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_department_name`(
dept_id INT
) RETURNS varchar(100) CHARSET utf8mb4
    READS SQL DATA
BEGIN

DECLARE dept VARCHAR(100);

SELECT department_name
INTO dept
FROM departments
WHERE department_id=dept_id;

RETURN dept;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_experience` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_experience`(
hireDate DATE
) RETURNS int
    DETERMINISTIC
BEGIN

RETURN TIMESTAMPDIFF(YEAR,hireDate,CURDATE());

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_full_name` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_full_name`(
fname VARCHAR(50),
lname VARCHAR(50)
) RETURNS varchar(120) CHARSET utf8mb4
    DETERMINISTIC
BEGIN

RETURN CONCAT(fname,' ',lname);

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_remaining_budget` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_remaining_budget`(
budget DECIMAL(12,2),
spent DECIMAL(12,2)
) RETURNS decimal(12,2)
    DETERMINISTIC
BEGIN

RETURN budget-spent;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_salary_grade` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_salary_grade`(
salary DECIMAL(10,2)
) RETURNS varchar(20) CHARSET utf8mb4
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

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_add_department` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_add_department`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_department` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_department`(
    IN p_department_id INT
)
BEGIN
    DELETE
    FROM departments
    WHERE department_id = p_department_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_department_employee_count` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_department_employee_count`(
    IN p_department_id INT
)
BEGIN
    SELECT
        COUNT(*) AS total_employees
    FROM employees
    WHERE department_id = p_department_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_all_employees` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_all_employees`()
BEGIN
    SELECT *
    FROM employees;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_employee` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_employee`(
    IN p_employee_id INT
)
BEGIN
    SELECT *
    FROM employees
    WHERE employee_id = p_employee_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_employees_by_department` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_employees_by_department`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_salary_above` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_salary_above`(
    IN p_salary DECIMAL(10,2)
)
BEGIN
    SELECT
        employee_id,
        first_name,
        salary
    FROM employees
    WHERE salary > p_salary;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_salary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_salary`(
    IN p_employee_id INT,
    IN p_new_salary DECIMAL(10,2)
)
BEGIN
    UPDATE employees
    SET salary = p_new_salary
    WHERE employee_id = p_employee_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_attendance`
--

/*!50001 DROP VIEW IF EXISTS `vw_attendance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_attendance` AS select concat(`e`.`first_name`,' ',`e`.`last_name`) AS `employee_name`,`a`.`attendance_date` AS `attendance_date`,`a`.`status` AS `status` from (`attendance` `a` join `employees` `e` on((`a`.`employee_id` = `e`.`employee_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_current_salary`
--

/*!50001 DROP VIEW IF EXISTS `vw_current_salary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_current_salary` AS select `employees`.`employee_id` AS `employee_id`,concat(`employees`.`first_name`,' ',`employees`.`last_name`) AS `employee_name`,`employees`.`salary` AS `salary` from `employees` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_department_salary`
--

/*!50001 DROP VIEW IF EXISTS `vw_department_salary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_department_salary` AS select `d`.`department_name` AS `department_name`,count(`e`.`employee_id`) AS `total_employees`,round(avg(`e`.`salary`),2) AS `average_salary`,sum(`e`.`salary`) AS `total_salary` from (`departments` `d` left join `employees` `e` on((`d`.`department_id` = `e`.`department_id`))) group by `d`.`department_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_employee_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_employee_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_employee_details` AS select `e`.`employee_id` AS `employee_id`,concat(`e`.`first_name`,' ',`e`.`last_name`) AS `employee_name`,`d`.`department_name` AS `department_name`,`e`.`job_title` AS `job_title`,`e`.`salary` AS `salary`,`e`.`hire_date` AS `hire_date` from (`employees` `e` join `departments` `d` on((`e`.`department_id` = `d`.`department_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_employee_projects`
--

/*!50001 DROP VIEW IF EXISTS `vw_employee_projects`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_employee_projects` AS select concat(`e`.`first_name`,' ',`e`.`last_name`) AS `employee_name`,`p`.`project_name` AS `project_name`,`p`.`budget` AS `budget` from ((`employees` `e` join `employee_projects` `ep` on((`e`.`employee_id` = `ep`.`employee_id`))) join `projects` `p` on((`ep`.`project_id` = `p`.`project_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_high_salary_employees`
--

/*!50001 DROP VIEW IF EXISTS `vw_high_salary_employees`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_high_salary_employees` AS select `employees`.`employee_id` AS `employee_id`,`employees`.`first_name` AS `first_name`,`employees`.`last_name` AS `last_name`,`employees`.`salary` AS `salary` from `employees` where (`employees`.`salary` > 100000) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_manager_report`
--

/*!50001 DROP VIEW IF EXISTS `vw_manager_report`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_manager_report` AS select concat(`e`.`first_name`,' ',`e`.`last_name`) AS `employee`,concat(`m`.`first_name`,' ',`m`.`last_name`) AS `manager` from (`employees` `e` left join `employees` `m` on((`e`.`manager_id` = `m`.`employee_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_project_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_project_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_project_summary` AS select `p`.`project_name` AS `project_name`,count(`ep`.`employee_id`) AS `total_employees` from (`projects` `p` left join `employee_projects` `ep` on((`p`.`project_id` = `ep`.`project_id`))) group by `p`.`project_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-16 19:15:38
