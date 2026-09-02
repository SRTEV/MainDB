-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: diplom
-- ------------------------------------------------------
-- Server version	5.7.44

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
-- Table structure for table `Card`
--

DROP TABLE IF EXISTS `Card`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Card` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `card_number` varchar(255) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `CVV_code` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `card_number` (`card_number`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Card`
--

LOCK TABLES `Card` WRITE;
/*!40000 ALTER TABLE `Card` DISABLE KEYS */;
/*!40000 ALTER TABLE `Card` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Competition`
--

DROP TABLE IF EXISTS `Competition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Competition` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Start_date` date NOT NULL,
  `End_date` date NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Goal_value` int(11) DEFAULT NULL,
  `Vehicle_TypeID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `Vehicle_TypeID` (`Vehicle_TypeID`),
  CONSTRAINT `Competition_ibfk_1` FOREIGN KEY (`Vehicle_TypeID`) REFERENCES `Vehicle_Type` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Competition`
--

LOCK TABLES `Competition` WRITE;
/*!40000 ALTER TABLE `Competition` DISABLE KEYS */;
/*!40000 ALTER TABLE `Competition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Goal_type`
--

DROP TABLE IF EXISTS `Goal_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Goal_type` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) DEFAULT NULL,
  `CompetitionID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Name` (`Name`),
  KEY `CompetitionID` (`CompetitionID`),
  CONSTRAINT `Goal_type_ibfk_1` FOREIGN KEY (`CompetitionID`) REFERENCES `Competition` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Goal_type`
--

LOCK TABLES `Goal_type` WRITE;
/*!40000 ALTER TABLE `Goal_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `Goal_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Notifications`
--

DROP TABLE IF EXISTS `Notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Notifications` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(500) NOT NULL,
  `Status` varchar(255) NOT NULL,
  `UserID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `Notifications_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Notifications`
--

LOCK TABLES `Notifications` WRITE;
/*!40000 ALTER TABLE `Notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `Notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Payment`
--

DROP TABLE IF EXISTS `Payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Payment` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Status` varchar(255) NOT NULL,
  `Amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `Created_At` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `RentalID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `RentalID` (`RentalID`),
  CONSTRAINT `Payment_ibfk_1` FOREIGN KEY (`RentalID`) REFERENCES `Rental` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Payment`
--

LOCK TABLES `Payment` WRITE;
/*!40000 ALTER TABLE `Payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `Payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Rental`
--

DROP TABLE IF EXISTS `Rental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Rental` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Start_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `End_time` timestamp NULL DEFAULT NULL,
  `Distance` decimal(7,2) DEFAULT '0.00',
  `Distance_Start` int(11) NOT NULL,
  `Distance_end` int(11) DEFAULT NULL,
  `UserID` int(11) NOT NULL,
  `VehicleID` int(11) NOT NULL,
  `Rental_PlanID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `UserID` (`UserID`),
  KEY `Rental_PlanID` (`Rental_PlanID`),
  KEY `Rental_ibfk_2` (`VehicleID`),
  CONSTRAINT `Rental_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`ID`),
  CONSTRAINT `Rental_ibfk_2` FOREIGN KEY (`VehicleID`) REFERENCES `Vehicle` (`ID`),
  CONSTRAINT `Rental_ibfk_3` FOREIGN KEY (`Rental_PlanID`) REFERENCES `Rental_Plan` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Rental`
--

LOCK TABLES `Rental` WRITE;
/*!40000 ALTER TABLE `Rental` DISABLE KEYS */;
INSERT INTO `Rental` VALUES (22,'2026-08-15 10:25:35','2026-08-15 10:26:02',0.22,0,NULL,12,1,7),(23,'2026-08-15 10:57:38','2026-08-15 10:57:44',0.00,0,NULL,12,1,7),(24,'2026-08-15 11:00:20','2026-08-15 11:00:52',0.00,0,NULL,12,2,8),(25,'2026-08-15 11:11:05','2026-08-15 11:11:48',0.15,0,NULL,12,2,8),(26,'2026-08-15 11:18:49','2026-08-15 11:18:54',0.15,0,NULL,12,2,8),(27,'2026-08-15 11:28:09','2026-08-15 11:28:11',0.00,0,NULL,12,2,8),(28,'2026-08-15 11:28:35','2026-08-15 11:28:53',0.16,0,NULL,13,2,8),(29,'2026-08-15 11:30:02','2026-08-15 11:30:22',0.16,0,NULL,12,2,8),(30,'2026-08-15 11:40:43','2026-08-15 11:41:05',0.00,0,NULL,12,2,8),(31,'2026-08-23 12:17:11','2026-08-23 12:17:17',0.00,0,NULL,12,2,8);
/*!40000 ALTER TABLE `Rental` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Rental_Plan`
--

DROP TABLE IF EXISTS `Rental_Plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Rental_Plan` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Plan` varchar(255) NOT NULL,
  `Price` decimal(15,2) NOT NULL,
  `Time` int(11) DEFAULT NULL,
  `Description` varchar(15) DEFAULT NULL,
  `Vehicle_TypeID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `Vehicle_TypeID` (`Vehicle_TypeID`),
  CONSTRAINT `Rental_Plan_ibfk_1` FOREIGN KEY (`Vehicle_TypeID`) REFERENCES `Vehicle_Type` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Rental_Plan`
--

LOCK TABLES `Rental_Plan` WRITE;
/*!40000 ALTER TABLE `Rental_Plan` DISABLE KEYS */;
INSERT INTO `Rental_Plan` VALUES (5,'Short Ride',5.00,15,'Perfect ',1),(6,'Hourly Pass',15.00,60,'Enjoy ',1),(7,'Day Pass',40.00,1440,'Fes',1),(8,'Commuter',10.00,30,'daily',2),(9,'Short Ride',250.00,1,'Yeah i`m a rich',1);
/*!40000 ALTER TABLE `Rental_Plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Report`
--

DROP TABLE IF EXISTS `Report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Report` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Email` varchar(255) NOT NULL,
  `Type` varchar(255) NOT NULL,
  `Text` varchar(500) NOT NULL,
  `Created_At` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Status` varchar(255) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `VehicleID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `UserID` (`UserID`),
  KEY `VehicleID` (`VehicleID`),
  CONSTRAINT `Report_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`ID`),
  CONSTRAINT `Report_ibfk_2` FOREIGN KEY (`VehicleID`) REFERENCES `Vehicle` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Report`
--

LOCK TABLES `Report` WRITE;
/*!40000 ALTER TABLE `Report` DISABLE KEYS */;
INSERT INTO `Report` VALUES (1,'admin@admin.com','Problem with vehicles','dsds','2026-07-17 22:27:28','NotReviewed',NULL,NULL),(2,'no-email@example.com','Problem with vehicles','dsfs','2026-07-17 22:57:13','NotReviewed',NULL,2),(3,'no-email@example.com','Problem with vehicles','pomogite!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!','2026-07-17 22:57:38','NotReviewed',NULL,3),(4,'admin@admin.com','Problem with vehicles','zalupa','2026-07-17 23:21:02','NotReviewed',12,2),(5,'admin@admin.com','Problem with vehicles','ZALUPAAAAA','2026-07-17 23:32:30','NotReviewed',12,2),(6,'admin@admin.com','Problem with account','please ban me','2026-07-17 23:34:01','NotReviewed',12,2),(7,'asas@as.s','Other','sa','2026-07-18 15:19:26','NotReviewed',NULL,NULL),(8,'admin@admin.com','Payment issue','please give free ride !!!','2026-07-18 15:36:17','NotReviewed',12,NULL),(9,'admin.com','Problem with account','adad','2026-07-18 15:59:43','NotReviewed',NULL,NULL),(10,'admin@admin.com','Problem with vehicles','sdsd','2026-07-18 14:14:35','NotReviewed',12,NULL),(11,'admin@admin.com','Problem with vehicles','dd','2026-07-18 14:26:45','NotReviewed',12,NULL),(12,'admin@admin.com','Problem with vehicles','dd','2026-07-18 14:28:02','NotReviewed',12,NULL),(13,'admin@admin.com','Problem with vehicles','dd','2026-07-18 14:28:09','NotReviewed',12,NULL),(14,'admin@admin.com','Problem with vehicles','ssa','2026-07-18 14:28:58','NotReviewed',12,NULL),(15,'admin@admin.com','Problem with vehicles','s','2026-07-18 14:29:06','NotReviewed',12,NULL),(16,'admin@admin.com','Problem with vehicles','adad','2026-07-18 14:30:56','NotReviewed',12,NULL),(17,'admin@admin.com','Problem with vehicles','ss','2026-07-18 14:36:04','NotReviewed',12,NULL),(18,'admin@admin.com','Problem with vehicles','ssa','2026-07-18 14:38:12','NotReviewed',12,NULL),(19,'admin@admin.com','Problem with vehicles','xzzx','2026-07-18 14:38:26','NotReviewed',12,NULL),(20,'admin@admin.com','Other','sasa','2026-07-18 14:52:01','NotReviewed',12,NULL),(21,'admin@admin.com','Problem with vehicles','dv','2026-07-18 15:04:00','NotReviewed',12,2),(22,'admin@admin.com','Problem with account','mbkjbkjh','2026-07-18 15:20:15','NotReviewed',12,3),(23,'s101762@pollub.edu.pl','Problem with account','I can\'t login bim bim bam bam it write i`m banned ','2026-07-18 19:00:24','NotReviewed',NULL,NULL),(24,'s101762@pollub.edu.pl','Problem with vehicles','55','2026-07-24 16:57:46','NotReviewed',13,NULL),(25,'admin@admin.com','Problem with vehicles','dd','2026-07-24 16:58:27','NotReviewed',12,NULL),(26,'admin@admin.com','Problem with vehicles','ss','2026-07-25 13:38:31','NotReviewed',12,NULL),(27,'admin@admin.com','Problem with vehicles','s','2026-07-25 14:21:17','NotReviewed',12,NULL),(28,'admin@admin.com','Problem with vehicles','1','2026-07-25 14:36:46','NotReviewed',12,NULL),(29,'admin@admin.com','Problem with vehicles','bim samokat wzorwal sie','2026-08-14 09:56:22','NotReviewed',12,1);
/*!40000 ALTER TABLE `Report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Report_response`
--

DROP TABLE IF EXISTS `Report_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Report_response` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(500) NOT NULL,
  `Response_to` varchar(255) NOT NULL,
  `ReportID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `ReportID` (`ReportID`),
  CONSTRAINT `Report_response_ibfk_1` FOREIGN KEY (`ReportID`) REFERENCES `Report` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Report_response`
--

LOCK TABLES `Report_response` WRITE;
/*!40000 ALTER TABLE `Report_response` DISABLE KEYS */;
/*!40000 ALTER TABLE `Report_response` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Reward_type`
--

DROP TABLE IF EXISTS `Reward_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Reward_type` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Unit` varchar(50) NOT NULL,
  `CompetitionID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Unit` (`Unit`),
  KEY `CompetitionID` (`CompetitionID`),
  CONSTRAINT `Reward_type_ibfk_1` FOREIGN KEY (`CompetitionID`) REFERENCES `Competition` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Reward_type`
--

LOCK TABLES `Reward_type` WRITE;
/*!40000 ALTER TABLE `Reward_type` DISABLE KEYS */;
/*!40000 ALTER TABLE `Reward_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role`
--

DROP TABLE IF EXISTS `Role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Role_name` varchar(50) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Role_name` (`Role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role`
--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` VALUES (1,'User');
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Route_History`
--

DROP TABLE IF EXISTS `Route_History`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Route_History` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `VehicleID` int(11) NOT NULL,
  `RentalID` int(11) DEFAULT NULL,
  `Position_X` decimal(9,6) NOT NULL,
  `Position_Y` decimal(9,6) NOT NULL,
  `Battery_level` tinyint(4) DEFAULT NULL,
  `Speed` decimal(6,2) DEFAULT '0.00',
  `Recorded_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`),
  KEY `VehicleID` (`VehicleID`),
  KEY `RentalID` (`RentalID`),
  CONSTRAINT `Route_History_ibfk_1` FOREIGN KEY (`VehicleID`) REFERENCES `Vehicle` (`ID`),
  CONSTRAINT `Route_History_ibfk_2` FOREIGN KEY (`RentalID`) REFERENCES `Rental` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Route_History`
--

LOCK TABLES `Route_History` WRITE;
/*!40000 ALTER TABLE `Route_History` DISABLE KEYS */;
/*!40000 ALTER TABLE `Route_History` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `Reset_link` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Deleted` tinyint(1) DEFAULT '0',
  `Oustanding_balances` decimal(15,2) NOT NULL DEFAULT '0.00',
  `Is_Blocked` tinyint(1) DEFAULT '0',
  `Blocked_reason` mediumtext COLLATE utf8mb4_unicode_ci,
  `RoleID` int(11) NOT NULL,
  `CardID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `Reset_link` (`Reset_link`),
  KEY `RoleID` (`RoleID`),
  KEY `CardID` (`CardID`),
  CONSTRAINT `User_ibfk_1` FOREIGN KEY (`RoleID`) REFERENCES `Role` (`ID`),
  CONSTRAINT `User_ibfk_2` FOREIGN KEY (`CardID`) REFERENCES `Card` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES (12,'sexyAdmin','$2a$11$bf.rRcK5qPOz1Ub7orDAt.djc31ja4ydHjsok5T0S99xfUZa0zEC2','admin@admin.com','2026-07-10 15:24:07','2026-08-23 12:28:27',NULL,0,2.52,0,'',1,NULL),(13,'student','$2a$11$KbHcl3KVCqSUndOPyAOvTuOIOP6CQLnmSXzA/YHHtyFUinp6hhU0.','s101762@pollub.edu.pl','2026-07-10 15:31:46','2026-08-09 14:55:53',NULL,0,0.00,0,NULL,1,NULL),(14,'Jan Kowalski','$2a$10$eI29y3o9d7s2N0d2s9d7s.rEncl/zQtBQ8AUCpzghiClMglU452mO','kowalski@gmail.com','2026-07-11 15:23:04','2026-07-11 15:23:04',NULL,0,0.00,0,NULL,1,NULL),(15,'','$2a$11$4HmD0AKnakRItJHt7lyrMuMtH52iLVQhAMw7qhj4WnNE4Z5D5eTGm','','2026-07-14 16:58:23','2026-07-14 16:58:23',NULL,0,0.00,NULL,NULL,1,NULL),(16,'Jan Kowalski','$2a$11$GxatGv4e2As/F52d3MdlPuteNvscclvuNgxSFuN.bMYiWTz7r6UAa','k@gmail.com','2026-07-14 17:00:33','2026-07-14 17:59:36','3bc2e5fe-ebf1-48bf-af00-334d0ddcf560',0,0.00,NULL,NULL,1,NULL),(17,'admin','$2a$11$o0wBddbjFR9PgXkOisNuguFugDK0OKcuK79gTF51e5rNBMO1hVeLu','fufik@admin.com','2026-07-14 19:18:30','2026-07-14 19:18:30',NULL,0,0.00,NULL,NULL,1,NULL);
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Users_result`
--

DROP TABLE IF EXISTS `Users_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Users_result` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Rank` int(11) DEFAULT NULL,
  `Score` int(11) DEFAULT NULL,
  `Reward_amount` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  `PaymentID` int(11) DEFAULT NULL,
  `CompetitionID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UserID` (`UserID`),
  UNIQUE KEY `PaymentID` (`PaymentID`),
  KEY `CompetitionID` (`CompetitionID`),
  CONSTRAINT `Users_result_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `User` (`ID`),
  CONSTRAINT `Users_result_ibfk_2` FOREIGN KEY (`PaymentID`) REFERENCES `Payment` (`ID`),
  CONSTRAINT `Users_result_ibfk_3` FOREIGN KEY (`CompetitionID`) REFERENCES `Competition` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Users_result`
--

LOCK TABLES `Users_result` WRITE;
/*!40000 ALTER TABLE `Users_result` DISABLE KEYS */;
/*!40000 ALTER TABLE `Users_result` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Vehicle`
--

DROP TABLE IF EXISTS `Vehicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vehicle` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Battery_level` tinyint(4) DEFAULT NULL,
  `Position_X` decimal(9,6) DEFAULT NULL,
  `Position_Y` decimal(9,6) DEFAULT NULL,
  `QR_code` varchar(255) DEFAULT NULL,
  `Last_activity` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Battery_capacity` int(11) DEFAULT NULL,
  `Electricity_consumption` int(11) DEFAULT NULL,
  `Scan_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Model` varchar(255) DEFAULT NULL,
  `Deleted` tinyint(1) DEFAULT '0',
  `Vehicle_TypeID` int(11) NOT NULL,
  `Vehicle_StatusID` int(11) NOT NULL,
  `In_Zone` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `QR_code` (`QR_code`),
  KEY `Vehicle_TypeID` (`Vehicle_TypeID`),
  KEY `FK_Vehicle_Vehicle_Status` (`Vehicle_StatusID`),
  CONSTRAINT `FK_Vehicle_Vehicle_Status` FOREIGN KEY (`Vehicle_StatusID`) REFERENCES `Vehicle_Status` (`ID`),
  CONSTRAINT `Vehicle_ibfk_1` FOREIGN KEY (`Vehicle_TypeID`) REFERENCES `Vehicle_Type` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vehicle`
--

LOCK TABLES `Vehicle` WRITE;
/*!40000 ALTER TABLE `Vehicle` DISABLE KEYS */;
INSERT INTO `Vehicle` VALUES (1,4,37.421959,-122.084118,'12','2026-07-06 15:16:28',50000,15,'2026-08-15 10:57:38','Xiaomi M365',0,1,1,0),(2,85,37.420535,-122.084133,'13','2026-08-15 11:41:05',5000,15,'2026-08-23 12:17:11','Xiaomi M365',0,2,1,0),(3,40,37.423000,-122.086000,'14','2026-07-07 19:05:47',5000,15,'2026-07-07 19:05:47','Xiaomi M365',0,3,1,0);
/*!40000 ALTER TABLE `Vehicle` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Vehicle_Status`
--

DROP TABLE IF EXISTS `Vehicle_Status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vehicle_Status` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vehicle_Status`
--

LOCK TABLES `Vehicle_Status` WRITE;
/*!40000 ALTER TABLE `Vehicle_Status` DISABLE KEYS */;
INSERT INTO `Vehicle_Status` VALUES (1,'Available'),(2,'Rented'),(3,'NeedCheck'),(4,'InService');
/*!40000 ALTER TABLE `Vehicle_Status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Vehicle_Type`
--

DROP TABLE IF EXISTS `Vehicle_Type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Vehicle_Type` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Vehicle_Type`
--

LOCK TABLES `Vehicle_Type` WRITE;
/*!40000 ALTER TABLE `Vehicle_Type` DISABLE KEYS */;
INSERT INTO `Vehicle_Type` VALUES (1,'Electric Scooter'),(2,'Monowheel'),(3,'Bike');
/*!40000 ALTER TABLE `Vehicle_Type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Zone`
--

DROP TABLE IF EXISTS `Zone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Zone` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(255) NOT NULL,
  `Coordinates` text,
  `Created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `Vehicle_TypeID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `Vehicle_TypeID` (`Vehicle_TypeID`),
  CONSTRAINT `Zone_ibfk_1` FOREIGN KEY (`Vehicle_TypeID`) REFERENCES `Vehicle_Type` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Zone`
--

LOCK TABLES `Zone` WRITE;
/*!40000 ALTER TABLE `Zone` DISABLE KEYS */;
INSERT INTO `Zone` VALUES (1,'Square Test Zone','37.422176, -122.082851;37.422577, -122.081710;37.422293, -122.081608;37.422036, -122.082761','2026-08-01 08:40:53','2026-08-01 08:42:05',1),(2,'Googleplex Scooter Hub West','37.4225,-122.0855; 37.4230,-122.0855; 37.4230,-122.0845; 37.4225,-122.0845','2026-08-01 09:20:18','2026-08-01 09:20:18',1),(3,'Building 40 Strict No-Parking Zone','37.4218,-122.0840; 37.4222,-122.0840; 37.4222,-122.0832; 37.4218,-122.0832','2026-08-01 09:20:18','2026-08-01 09:20:18',1),(4,'Charleston Park Bike Zone','37.4195,-122.0810; 37.4205,-122.0810; 37.4205,-122.0795; 37.4195,-122.0795','2026-08-01 09:20:18','2026-08-01 09:20:18',2),(5,'Shoreline Wildlife Restricted Area','37.4250,-122.0880; 37.4270,-122.0880; 37.4270,-122.0850; 37.4250,-122.0850','2026-08-01 09:20:18','2026-08-01 09:20:18',2),(6,'Amphitheatre Monowheel Zone','37.4235,-122.0805; 37.4245,-122.0805; 37.4245,-122.0790; 37.4235,-122.0790','2026-08-01 09:20:18','2026-08-01 09:20:18',3),(7,'Private Property Restricted Zone','37.4200,-122.0865; 37.4210,-122.0865; 37.4210,-122.0855; 37.4200,-122.0855','2026-08-01 09:20:18','2026-08-01 09:20:18',3);
/*!40000 ALTER TABLE `Zone` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-23 14:37:05
