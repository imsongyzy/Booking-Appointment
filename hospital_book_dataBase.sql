-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital_appointment
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patient_id` bigint NOT NULL,
  `doctor_id` bigint NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `status` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `doctor_id_idx` (`doctor_id`),
  KEY `fk_appointment_patient_idx` (`patient_id`),
  CONSTRAINT `fk_appointment_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_appointment_patient` FOREIGN KEY (`patient_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,1,3,'2026-05-02','20:00:00','CANCELLED'),(5,10,3,'2026-05-09','10:00:00','CANCELLED'),(6,10,1,'2026-05-12','13:00:00','CANCELLED'),(7,21,1,'2026-05-11','13:00:00','PENDING'),(8,21,3,'2026-05-14','10:00:00','CANCELLED'),(9,21,3,'2026-05-28','15:00:00','CONFIRMED'),(10,22,1,'2026-05-22','13:00:00','CONFIRMED'),(11,10,3,'2026-05-23','09:00:00','CONFIRMED'),(12,23,3,'2026-05-18','10:00:00','CONFIRMED'),(13,25,4,'2026-05-19','10:00:00','CONFIRMED'),(14,22,4,'2026-05-19','10:00:00','CANCELLED'),(15,22,1,'2026-05-17','14:00:00','CONFIRMED'),(16,22,4,'2026-05-17','16:00:00','COMPLETED'),(17,10,4,'2026-05-17','14:00:00','CANCELLED'),(18,25,4,'2026-05-17','15:00:00','COMPLETED'),(19,12,4,'2026-05-18','11:00:00','CONFIRMED'),(20,13,4,'2026-05-17','14:00:00','CONFIRMED'),(21,21,4,'2026-05-17','16:00:00','CONFIRMED'),(22,22,5,'2026-05-20','14:00:00','PENDING'),(23,22,4,'2026-05-18','09:00:00','CONFIRMED'),(24,22,5,'2026-05-20','16:00:00','PENDING'),(25,22,4,'2026-05-20','15:00:00','COMPLETED'),(26,28,6,'2026-05-20','11:00:00','PENDING'),(27,22,6,'2026-05-21','10:00:00','COMPLETED');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Orthopedics','teeth and cleaning'),(2,'Pediatrics','ayy ayy syy'),(3,'Neurlogy','br nyr pr pok'),(4,'Cardiology','Br nyr');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `userId` bigint NOT NULL,
  `specialization` varchar(45) DEFAULT NULL,
  `departmentId` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `userId_idx` (`userId`),
  KEY `departmentId_idx` (`departmentId`),
  CONSTRAINT `departmentId` FOREIGN KEY (`departmentId`) REFERENCES `department` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `userId` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (1,'David',2,'Cardiology',1),(3,'Taylor Swift',9,'Cardiology',1),(4,'Mochi',24,'Radiology',1),(5,'Hanni (NewJeans)',26,'Emergency Medicine',1),(6,'Posty',27,'Dermatology',1),(7,'Martin',29,'Cardiology',2);
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `name` varchar(45) DEFAULT NULL,
  `email` varchar(45) NOT NULL,
  `gender` varchar(45) DEFAULT NULL,
  `age` int NOT NULL,
  `address` varchar(45) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `registrationDate` date DEFAULT NULL,
  `bloodGroup` varchar(45) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email_UNIQUE` (`email`),
  KEY `fk_userId_idx` (`user_id`),
  CONSTRAINT `fk_patient_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES (4,20,'young thug','thug@gmail.com','',32,'Brooklyn','09784667231','2026-04-30','O+','2026-05-07'),(5,21,'Sabrina Capanter','sabrina@gmail.com','Female',29,'Canada','09789976121','2026-05-07','A+','2026-04-26'),(6,22,'Yuchi Ban','yuchi@gmail.com','Male',29,'Osaka','09578473811','2026-05-13','O+','2026-05-08'),(7,23,'Thiha Aung','thiha@gmail.com','Male',20,'Kawlin','09478367281','2026-05-16','B+','2006-10-06'),(8,25,'nayeon','nayeon@gmail.com','Female',28,'Seoul','09574832332','2026-05-17','B+','1996-11-13');
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `role` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'song','songdawson@gmail.com','0071','ADMIN'),(2,'david','david@gmail.com','1234','DOCTOR'),(3,'carti','carti@gmail.com','1234','DOCTOR'),(6,'Dr Dagon','dagon@gmail.com','1234','DOCTOR'),(7,'Taylor Swift','taylor@gmai.com','1234','DOCTOR'),(8,'Taylor Swift','taylor@gmai.com','1234','DOCTOR'),(9,'Taylor Swift','taylor@gmai.com','1234','DOCTOR'),(10,'Travis Scott','travis@gmail.com','1234','PATIENT'),(11,'Travis Scott','travis@gmail.com','1234','PATIENT'),(12,'kanye west','ye@gmail.com','1234','PATIENT'),(13,'keshi','keshi@gmail.com','1234','PATIENT'),(14,'destory loney','destory@gmail.com','1234','PATIENT'),(19,'Rosary','rosary@gmail.com','1234','PATIENT'),(20,'young thug','thug@gmail.com','1234','PATIENT'),(21,'Sabrina Capanter','sabrina@gmail.com','1234','PATIENT'),(22,'Yuchi Ban','yuchi@gmail.com','1234','PATIENT'),(23,'Thiha Aung','thiha@gmail.com','1234','PATIENT'),(24,'Mochi','mochi@gmail.com','0071','DOCTOR'),(25,'nayeon','nayeon@gmail.com','1234','PATIENT'),(26,'Dr Hanni (NewJeans)','hanni@gmail.com','1234','DOCTOR'),(27,'Dr Posty','posty@gmail.com','1234','DOCTOR'),(28,'Ko Ah Yoe','ahyoe@gmail.com','1234','PATIENT'),(29,'Martin','martin@gmail.com','0071','DOCTOR');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-24 20:29:23
