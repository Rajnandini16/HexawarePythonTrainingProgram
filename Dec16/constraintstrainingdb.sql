-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: constraintstrainingdb
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `constraintstrainingdb`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `constraintstrainingdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `constraintstrainingdb`;

--
-- Table structure for table `alterlab`
--

DROP TABLE IF EXISTS `alterlab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alterlab` (
  `id` int NOT NULL,
  `name` varchar(80) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `salary` decimal(10,2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alterlab`
--

LOCK TABLES `alterlab` WRITE;
/*!40000 ALTER TABLE `alterlab` DISABLE KEYS */;
INSERT INTO `alterlab` VALUES (1,'Rahul','r@lab.test',25,35000.00);
/*!40000 ALTER TABLE `alterlab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `autoidlab`
--

DROP TABLE IF EXISTS `autoidlab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `autoidlab` (
  `eid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`eid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `autoidlab`
--

LOCK TABLES `autoidlab` WRITE;
/*!40000 ALTER TABLE `autoidlab` DISABLE KEYS */;
INSERT INTO `autoidlab` VALUES (1,'Rahul'),(3,'Sneha');
/*!40000 ALTER TABLE `autoidlab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookinglab`
--

DROP TABLE IF EXISTS `bookinglab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookinglab` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `room_no` int NOT NULL,
  `booking_date` date NOT NULL,
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `uq_bl_room_date` (`room_no`,`booking_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookinglab`
--

LOCK TABLES `bookinglab` WRITE;
/*!40000 ALTER TABLE `bookinglab` DISABLE KEYS */;
INSERT INTO `bookinglab` VALUES (1,101,'2026-01-10'),(2,101,'2026-01-11');
/*!40000 ALTER TABLE `bookinglab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checklab`
--

DROP TABLE IF EXISTS `checklab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checklab` (
  `eid` int NOT NULL,
  `age` int NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  PRIMARY KEY (`eid`),
  CONSTRAINT `ck_cl_age` CHECK ((`age` between 18 and 65)),
  CONSTRAINT `ck_cl_salary` CHECK ((`salary` >= 25000))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklab`
--

LOCK TABLES `checklab` WRITE;
/*!40000 ALTER TABLE `checklab` DISABLE KEYS */;
INSERT INTO `checklab` VALUES (1,25,35000.00);
/*!40000 ALTER TABLE `checklab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checknulllab`
--

DROP TABLE IF EXISTS `checknulllab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checknulllab` (
  `id` int NOT NULL,
  `age` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `checknulllab_chk_1` CHECK ((`age` >= 18))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checknulllab`
--

LOCK TABLES `checknulllab` WRITE;
/*!40000 ALTER TABLE `checknulllab` DISABLE KEYS */;
INSERT INTO `checknulllab` VALUES (1,NULL);
/*!40000 ALTER TABLE `checknulllab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coursepractice`
--

DROP TABLE IF EXISTS `coursepractice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coursepractice` (
  `course_id` int NOT NULL,
  `title` varchar(80) NOT NULL,
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coursepractice`
--

LOCK TABLES `coursepractice` WRITE;
/*!40000 ALTER TABLE `coursepractice` DISABLE KEYS */;
INSERT INTO `coursepractice` VALUES (101,'MySQL');
/*!40000 ALTER TABLE `coursepractice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `defaultlab`
--

DROP TABLE IF EXISTS `defaultlab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `defaultlab` (
  `eid` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `designation` varchar(30) NOT NULL DEFAULT 'Trainee',
  `salary` decimal(10,2) NOT NULL DEFAULT '25000.00',
  `city` varchar(50) DEFAULT 'Bengaluru',
  PRIMARY KEY (`eid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `defaultlab`
--

LOCK TABLES `defaultlab` WRITE;
/*!40000 ALTER TABLE `defaultlab` DISABLE KEYS */;
INSERT INTO `defaultlab` VALUES (1,'Rahul','Trainee',25000.00,'Bengaluru');
/*!40000 ALTER TABLE `defaultlab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `dept_id` int NOT NULL,
  `dept_name` varchar(50) NOT NULL,
  PRIMARY KEY (`dept_id`),
  UNIQUE KEY `uq_dept_name` (`dept_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (10,'Engineering'),(40,'Finance'),(30,'Operations'),(20,'QA');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deptcascade`
--

DROP TABLE IF EXISTS `deptcascade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deptcascade` (
  `dept_id` int NOT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deptcascade`
--

LOCK TABLES `deptcascade` WRITE;
/*!40000 ALTER TABLE `deptcascade` DISABLE KEYS */;
INSERT INTO `deptcascade` VALUES (10),(20);
/*!40000 ALTER TABLE `deptcascade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deptnull`
--

DROP TABLE IF EXISTS `deptnull`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deptnull` (
  `dept_id` int NOT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deptnull`
--

LOCK TABLES `deptnull` WRITE;
/*!40000 ALTER TABLE `deptnull` DISABLE KEYS */;
INSERT INTO `deptnull` VALUES (10),(20);
/*!40000 ALTER TABLE `deptnull` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deptrestrict`
--

DROP TABLE IF EXISTS `deptrestrict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deptrestrict` (
  `dept_id` int NOT NULL,
  `dept_name` varchar(50) NOT NULL,
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deptrestrict`
--

LOCK TABLES `deptrestrict` WRITE;
/*!40000 ALTER TABLE `deptrestrict` DISABLE KEYS */;
INSERT INTO `deptrestrict` VALUES (10,'Engineering'),(20,'QA');
/*!40000 ALTER TABLE `deptrestrict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empcascade`
--

DROP TABLE IF EXISTS `empcascade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empcascade` (
  `eid` int NOT NULL,
  `dept_id` int NOT NULL,
  PRIMARY KEY (`eid`),
  KEY `fk_ec_dept` (`dept_id`),
  CONSTRAINT `fk_ec_dept` FOREIGN KEY (`dept_id`) REFERENCES `deptcascade` (`dept_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empcascade`
--

LOCK TABLES `empcascade` WRITE;
/*!40000 ALTER TABLE `empcascade` DISABLE KEYS */;
INSERT INTO `empcascade` VALUES (1,10),(2,10),(3,20);
/*!40000 ALTER TABLE `empcascade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `eid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `age` int NOT NULL,
  `salary` decimal(10,2) NOT NULL DEFAULT '25000.00',
  `designation` varchar(50) NOT NULL DEFAULT 'Trainee',
  `dept_id` int DEFAULT NULL,
  PRIMARY KEY (`eid`),
  UNIQUE KEY `uq_emp_email` (`email`),
  KEY `fk_emp_department` (`dept_id`),
  CONSTRAINT `fk_emp_department` FOREIGN KEY (`dept_id`) REFERENCES `department` (`dept_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_emp_age` CHECK ((`age` between 18 and 65)),
  CONSTRAINT `ck_emp_name` CHECK ((char_length(trim(`name`)) > 0)),
  CONSTRAINT `ck_emp_salary` CHECK ((`salary` >= 25000))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Rahul','rahul@lab.test',25,35000.00,'Developer',10),(2,'Priya','priya@lab.test',28,45000.00,'Tester',20),(3,'Kiran','kiran@lab.test',30,60000.00,'Manager',10),(4,'Sneha','sneha@lab.test',24,25000.00,'Trainee',NULL);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empnull`
--

DROP TABLE IF EXISTS `empnull`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empnull` (
  `eid` int NOT NULL,
  `dept_id` int DEFAULT NULL,
  PRIMARY KEY (`eid`),
  KEY `fk_en_dept` (`dept_id`),
  CONSTRAINT `fk_en_dept` FOREIGN KEY (`dept_id`) REFERENCES `deptnull` (`dept_id`) ON DELETE SET NULL ON UPDATE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empnull`
--

LOCK TABLES `empnull` WRITE;
/*!40000 ALTER TABLE `empnull` DISABLE KEYS */;
INSERT INTO `empnull` VALUES (1,10),(2,10),(3,20);
/*!40000 ALTER TABLE `empnull` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emprestrict`
--

DROP TABLE IF EXISTS `emprestrict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprestrict` (
  `eid` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `dept_id` int DEFAULT NULL,
  PRIMARY KEY (`eid`),
  KEY `fk_er_dept` (`dept_id`),
  CONSTRAINT `fk_er_dept` FOREIGN KEY (`dept_id`) REFERENCES `deptrestrict` (`dept_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprestrict`
--

LOCK TABLES `emprestrict` WRITE;
/*!40000 ALTER TABLE `emprestrict` DISABLE KEYS */;
INSERT INTO `emprestrict` VALUES (1,'Rahul',10),(2,'Priya',20),(3,'Meera',NULL);
/*!40000 ALTER TABLE `emprestrict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollmentlab`
--

DROP TABLE IF EXISTS `enrollmentlab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollmentlab` (
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `enrolled_date` date NOT NULL,
  PRIMARY KEY (`student_id`,`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollmentlab`
--

LOCK TABLES `enrollmentlab` WRITE;
/*!40000 ALTER TABLE `enrollmentlab` DISABLE KEYS */;
INSERT INTO `enrollmentlab` VALUES (1,101,'2026-01-10'),(1,102,'2026-01-10'),(2,101,'2026-01-11');
/*!40000 ALTER TABLE `enrollmentlab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollmentpractice`
--

DROP TABLE IF EXISTS `enrollmentpractice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollmentpractice` (
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  PRIMARY KEY (`student_id`,`course_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `enrollmentpractice_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `studentpractice` (`id`),
  CONSTRAINT `enrollmentpractice_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `coursepractice` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollmentpractice`
--

LOCK TABLES `enrollmentpractice` WRITE;
/*!40000 ALTER TABLE `enrollmentpractice` DISABLE KEYS */;
INSERT INTO `enrollmentpractice` VALUES (1,101),(2,101);
/*!40000 ALTER TABLE `enrollmentpractice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notnulllab`
--

DROP TABLE IF EXISTS `notnulllab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notnulllab` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notnulllab`
--

LOCK TABLES `notnulllab` WRITE;
/*!40000 ALTER TABLE `notnulllab` DISABLE KEYS */;
INSERT INTO `notnulllab` VALUES (1,'Rahul',35000.00,NULL),(4,'',0.00,NULL);
/*!40000 ALTER TABLE `notnulllab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `primarykeylab`
--

DROP TABLE IF EXISTS `primarykeylab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `primarykeylab` (
  `eid` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`eid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `primarykeylab`
--

LOCK TABLES `primarykeylab` WRITE;
/*!40000 ALTER TABLE `primarykeylab` DISABLE KEYS */;
INSERT INTO `primarykeylab` VALUES (1,'Rahul Kumar'),(2,'Priya');
/*!40000 ALTER TABLE `primarykeylab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `studentpractice`
--

DROP TABLE IF EXISTS `studentpractice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `studentpractice` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int NOT NULL,
  `email` varchar(120) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `ck_sp_age` CHECK ((`age` between 18 and 30))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `studentpractice`
--

LOCK TABLES `studentpractice` WRITE;
/*!40000 ALTER TABLE `studentpractice` DISABLE KEYS */;
INSERT INTO `studentpractice` VALUES (1,'Asha',22,'asha@lab.test','Active'),(2,'Ravi',21,'ravi@lab.test','Active');
/*!40000 ALTER TABLE `studentpractice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `triallab`
--

DROP TABLE IF EXISTS `triallab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `triallab` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `triallab`
--

LOCK TABLES `triallab` WRITE;
/*!40000 ALTER TABLE `triallab` DISABLE KEYS */;
/*!40000 ALTER TABLE `triallab` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uniquelab`
--

DROP TABLE IF EXISTS `uniquelab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uniquelab` (
  `eid` int NOT NULL,
  `employee_code` varchar(10) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`eid`),
  UNIQUE KEY `uq_ul_code` (`employee_code`),
  UNIQUE KEY `uq_ul_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uniquelab`
--

LOCK TABLES `uniquelab` WRITE;
/*!40000 ALTER TABLE `uniquelab` DISABLE KEYS */;
INSERT INTO `uniquelab` VALUES (1,'E001','rahul@lab.test'),(2,'E002','priya@lab.test'),(5,'E005',NULL),(6,'E006',NULL);
/*!40000 ALTER TABLE `uniquelab` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-16 21:28:48
