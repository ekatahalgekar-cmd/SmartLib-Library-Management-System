-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: smartlib
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `book_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `author` varchar(100) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`book_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'The C Programming Language','Brian W. Kernighan','Programming',7),(2,'Let Us C','Yashavant Kanetkar','Programming',6),(3,'Python Crash Course','Eric Matthes','Programming',5),(4,'Head First Java','Kathy Sierra','Java Programming',3),(5,'Database System Concepts','Abraham Silberschatz','Database Management',4),(6,'Computer Networks','Andrew S. Tanenbaum','Networking',5),(7,'Operating System Concepts','Abraham Silberschatz','Operating Systems',1),(8,'Artificial Intelligence: A Modern Approach','Stuart Russell','Artificial Intelligence',2),(9,'Introduction to Software Engineering','Ian Sommerville','Software Engineering',4),(10,'Data Structures and Algorithms in C','Reema Thareja','Data Structures',5),(13,'The Database Management System','Rekha Raman','SQL',6),(16,'Computer Organization and Architecture','William Stallings','Computer Science',6),(17,'The Object-Oriented Programming','maria G','Programming',8),(18,'Cloud Computing','Laxmi Priya','Programming',5);
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fines`
--

DROP TABLE IF EXISTS `fines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fines` (
  `fine_id` int NOT NULL AUTO_INCREMENT,
  `issue_id` int NOT NULL,
  `member_id` int NOT NULL,
  `fine_amount` decimal(10,2) DEFAULT '100.00',
  `payment_status` enum('Unpaid','Paid') DEFAULT 'Unpaid',
  `fine_date` date NOT NULL,
  PRIMARY KEY (`fine_id`),
  UNIQUE KEY `issue_id` (`issue_id`),
  KEY `member_id` (`member_id`),
  CONSTRAINT `fines_ibfk_1` FOREIGN KEY (`issue_id`) REFERENCES `issued_books` (`issue_id`),
  CONSTRAINT `fines_ibfk_2` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fines`
--

LOCK TABLES `fines` WRITE;
/*!40000 ALTER TABLE `fines` DISABLE KEYS */;
INSERT INTO `fines` VALUES (1,13,16,100.00,'Paid','2026-11-19'),(2,15,1,100.00,'Unpaid','2026-11-19'),(3,16,13,100.00,'Paid','2026-11-19'),(4,14,9,100.00,'Paid','2026-11-19'),(5,17,9,100.00,'Unpaid','2026-11-19');
/*!40000 ALTER TABLE `fines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `issued_books`
--

DROP TABLE IF EXISTS `issued_books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issued_books` (
  `issue_id` int NOT NULL AUTO_INCREMENT,
  `book_id` int NOT NULL,
  `member_id` int NOT NULL,
  `issue_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `fine_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`issue_id`),
  KEY `book_id` (`book_id`),
  KEY `member_id` (`member_id`),
  CONSTRAINT `issued_books_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`),
  CONSTRAINT `issued_books_ibfk_2` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `issued_books`
--

LOCK TABLES `issued_books` WRITE;
/*!40000 ALTER TABLE `issued_books` DISABLE KEYS */;
INSERT INTO `issued_books` VALUES (1,1,1,'2026-10-16','2026-10-25','2026-10-17',0.00),(2,1,1,'2026-10-17','2026-10-24','2026-11-12',0.00),(3,4,14,'2026-10-19','2026-10-26','2026-10-19',0.00),(4,10,9,'2026-10-19','2026-10-30','2026-11-13',0.00),(5,10,14,'2026-10-19','2026-10-23','2026-10-19',0.00),(6,7,1,'2026-10-19','2026-10-28','2026-10-19',0.00),(7,4,1,'2026-10-19','2026-10-28','2026-11-10',0.00),(8,3,1,'2026-10-19','2026-10-20','2026-10-19',0.00),(9,4,15,'2026-11-12','2026-11-16','2026-11-12',0.00),(10,10,17,'2026-11-13','2026-11-27','2026-11-15',0.00),(11,4,15,'2026-11-14','2026-11-24',NULL,100.00),(12,7,18,'2026-11-15','2026-11-30',NULL,0.00),(13,16,16,'2026-11-15','2026-11-18',NULL,100.00),(14,6,9,'2026-11-19','2026-11-18',NULL,100.00),(15,2,1,'2026-11-19','2026-11-17',NULL,100.00),(16,1,13,'2026-11-19','2026-11-13',NULL,100.00),(17,5,9,'2026-11-19','2026-11-15',NULL,100.00);
/*!40000 ALTER TABLE `issued_books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `librarian`
--

DROP TABLE IF EXISTS `librarian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `librarian` (
  `librarian_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `notifications_enabled` tinyint(1) DEFAULT '1',
  `theme_preference` varchar(10) DEFAULT 'light',
  `full_name` varchar(100) DEFAULT 'Librarian',
  PRIMARY KEY (`librarian_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `librarian`
--

LOCK TABLES `librarian` WRITE;
/*!40000 ALTER TABLE `librarian` DISABLE KEYS */;
INSERT INTO `librarian` VALUES (1,'librarian','scrypt:32768:8:1$T16YA20xpKgzLTzh$73d0dd8a07ddce5023186358ee531971909413618e6ef902b2c8b242d787060907655d14ab258d3dd2edc6f6c51179ce299a9d9dfe1eb78e3d0c091a87a82884',0,'light','Librarian');
/*!40000 ALTER TABLE `librarian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `member_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`member_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `members`
--

LOCK TABLES `members` WRITE;
/*!40000 ALTER TABLE `members` DISABLE KEYS */;
INSERT INTO `members` VALUES (1,'Rahul Kumar','rahul.test@example.com','9876543210'),(9,'Amrita rao','amritarao@gmail.com','7892161142'),(13,'Riya Jha','riyajha@gmail.com','7654560986'),(14,'jiya seni','jiyaseni123@gmail.com','6743210987'),(15,'ekata halgekar','ekatahalgekar@gmail.com','9481054314'),(16,'Ananya Sharma','ananya.sharma@gmail.com','9876543210'),(17,'Anchal Baadkar','anchalbaadkar123@gmail.com','7743218743'),(18,'Maira Furtado','mairafurtado02@gmail.com','8961254082');
/*!40000 ALTER TABLE `members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_sessions`
--

DROP TABLE IF EXISTS `student_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_sessions` (
  `member_id` int NOT NULL,
  `last_seen` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`member_id`),
  CONSTRAINT `student_sessions_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_sessions`
--

LOCK TABLES `student_sessions` WRITE;
/*!40000 ALTER TABLE `student_sessions` DISABLE KEYS */;
INSERT INTO `student_sessions` VALUES (1,'2026-11-19 20:44:43'),(9,'2026-11-28 14:06:04'),(13,'2026-11-19 20:50:39'),(15,'2026-11-18 23:10:03'),(16,'2026-11-19 20:40:29');
/*!40000 ALTER TABLE `student_sessions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 20:39:06
