CREATE DATABASE  IF NOT EXISTS `football_reservation` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `football_reservation`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: football_reservation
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
-- Temporary view structure for view `available_slots_view`
--

DROP TABLE IF EXISTS `available_slots_view`;
/*!50001 DROP VIEW IF EXISTS `available_slots_view`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `available_slots_view` AS SELECT 
 1 AS `Slot_ID`,
 1 AS `Ground_ID`,
 1 AS `Ground_Name`,
 1 AS `Location`,
 1 AS `Surface_Type`,
 1 AS `Capacity`,
 1 AS `Slot_Date`,
 1 AS `Start_Time`,
 1 AS `End_Time`,
 1 AS `Slot_Duration`,
 1 AS `Day_Of_Week`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `cancellation`
--

DROP TABLE IF EXISTS `cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancellation` (
  `Cancel_ID` int NOT NULL AUTO_INCREMENT,
  `Reservation_ID` int NOT NULL,
  `Cancel_Date` date NOT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  `Refund_Amount` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`Cancel_ID`),
  UNIQUE KEY `Reservation_ID` (`Reservation_ID`),
  CONSTRAINT `cancellation_ibfk_1` FOREIGN KEY (`Reservation_ID`) REFERENCES `reservation` (`Reservation_ID`),
  CONSTRAINT `cancellation_chk_1` CHECK ((`Refund_Amount` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancellation`
--

LOCK TABLES `cancellation` WRITE;
/*!40000 ALTER TABLE `cancellation` DISABLE KEYS */;
INSERT INTO `cancellation` VALUES (1,8,'2026-04-14','Heavy rain forecast, match postponed',2000.00);
/*!40000 ALTER TABLE `cancellation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ground`
--

DROP TABLE IF EXISTS `ground`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ground` (
  `Ground_ID` int NOT NULL AUTO_INCREMENT,
  `Ground_Name` varchar(100) NOT NULL,
  `Location` varchar(150) NOT NULL,
  `Capacity` int DEFAULT NULL,
  `Surface_Type` varchar(30) DEFAULT NULL,
  `Status` varchar(20) DEFAULT 'Active',
  PRIMARY KEY (`Ground_ID`),
  CONSTRAINT `ground_chk_1` CHECK ((`Capacity` > 0)),
  CONSTRAINT `ground_chk_2` CHECK ((`Surface_Type` in (_utf8mb4'Grass',_utf8mb4'Turf',_utf8mb4'Artificial')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ground`
--

LOCK TABLES `ground` WRITE;
/*!40000 ALTER TABLE `ground` DISABLE KEYS */;
INSERT INTO `ground` VALUES (1,'Ayub Park Football Arena','Ayub Park, Rawalpindi',22,'Grass','Active'),(2,'F-9 Sports Complex','F-9 Park, Islamabad',18,'Turf','Active'),(3,'Jinnah Sports Stadium','Liaquat Bagh, Rawalpindi',30,'Grass','Active'),(4,'Pindi Football Ground','Saddar, Rawalpindi',14,'Artificial','Active'),(5,'Islamabad Club Pitch','Murree Road, Islamabad',20,'Grass','Under Maintenance'),(6,'Bahria Sports Arena','Bahria Town, Rawalpindi',16,'Turf','Active');
/*!40000 ALTER TABLE `ground` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ground_manager`
--

DROP TABLE IF EXISTS `ground_manager`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ground_manager` (
  `Manager_ID` int NOT NULL AUTO_INCREMENT,
  `Full_Name` varchar(100) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Ground_ID` int NOT NULL,
  `Hire_Date` date NOT NULL,
  PRIMARY KEY (`Manager_ID`),
  UNIQUE KEY `Phone` (`Phone`),
  UNIQUE KEY `Ground_ID` (`Ground_ID`),
  CONSTRAINT `ground_manager_ibfk_1` FOREIGN KEY (`Ground_ID`) REFERENCES `ground` (`Ground_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ground_manager`
--

LOCK TABLES `ground_manager` WRITE;
/*!40000 ALTER TABLE `ground_manager` DISABLE KEYS */;
INSERT INTO `ground_manager` VALUES (1,'Kamran Akmal','03121111111',1,'2023-01-15'),(2,'Shoaib Malik','03122222222',2,'2022-06-20'),(3,'Junaid Jamshed','03123333333',3,'2024-03-10'),(4,'Waseem Akram','03124444444',4,'2023-09-05'),(5,'Rashid Latif','03125555555',5,'2024-01-12'),(6,'Misbah Ul Haq','03126666666',6,'2023-11-30');
/*!40000 ALTER TABLE `ground_manager` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `Payment_ID` int NOT NULL AUTO_INCREMENT,
  `Reservation_ID` int NOT NULL,
  `Amount_Paid` decimal(10,2) NOT NULL,
  `Payment_Date` date NOT NULL,
  `Payment_Method` varchar(30) DEFAULT NULL,
  `Status` varchar(20) DEFAULT 'Pending',
  PRIMARY KEY (`Payment_ID`),
  KEY `Reservation_ID` (`Reservation_ID`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`Reservation_ID`) REFERENCES `reservation` (`Reservation_ID`),
  CONSTRAINT `payment_chk_1` CHECK ((`Amount_Paid` > 0)),
  CONSTRAINT `payment_chk_2` CHECK ((`Payment_Method` in (_utf8mb4'Cash',_utf8mb4'Card',_utf8mb4'EasyPaisa',_utf8mb4'JazzCash',_utf8mb4'Bank Transfer'))),
  CONSTRAINT `payment_chk_3` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Successful',_utf8mb4'Failed',_utf8mb4'Refunded')))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,3000.00,'2026-04-25','EasyPaisa','Successful'),(2,2,3500.00,'2026-04-25','JazzCash','Successful'),(3,3,4000.00,'2026-04-25','Card','Successful'),(4,4,4500.00,'2026-04-26','Bank Transfer','Successful'),(5,5,5000.00,'2026-04-26','Cash','Successful'),(6,7,3000.00,'2026-04-19','EasyPaisa','Successful'),(7,8,2000.00,'2026-04-14','Card','Refunded'),(8,9,4000.00,'2026-04-09','JazzCash','Successful'),(9,10,3500.00,'2026-04-11','Cash','Successful'),(10,11,5000.00,'2026-04-04','Card','Successful'),(11,12,3000.00,'2026-03-31','EasyPaisa','Successful');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player`
--

DROP TABLE IF EXISTS `player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player` (
  `Player_ID` int NOT NULL AUTO_INCREMENT,
  `Full_Name` varchar(100) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `CNIC` varchar(15) NOT NULL,
  `Date_of_Birth` date DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Player_ID`),
  UNIQUE KEY `Phone` (`Phone`),
  UNIQUE KEY `CNIC` (`CNIC`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player`
--

LOCK TABLES `player` WRITE;
/*!40000 ALTER TABLE `player` DISABLE KEYS */;
INSERT INTO `player` VALUES (1,'Ahmed Raza','03001234567','ahmed.raza@gmail.com','37405-1234567-1','2001-05-14','Rawalpindi'),(2,'Bilal Khan','03015551212','bilal.khan@yahoo.com','61101-7654321-3','1999-09-22','Islamabad'),(3,'Hassan Ali','03227778899','hassan.ali@gmail.com','37405-1111222-5','2002-01-08','Rawalpindi'),(4,'Muhammad Usman','03334445566','usman.m@hotmail.com','61101-3334445-7','2000-11-30','Islamabad'),(5,'Zain Ahmed','03451112233','zain.a@gmail.com','37405-9998887-9','2003-03-17','Rawalpindi'),(6,'Fahad Iqbal','03099876543','fahad.iqbal@gmail.com','61101-5556667-2','2001-07-25','Islamabad'),(7,'Ali Hamza','03211223344','ali.hamza@gmail.com','37405-4445556-4','2002-12-05','Rawalpindi'),(8,'Saad Tariq','03455667788','saad.tariq@yahoo.com','61101-2223334-6','2000-04-19','Islamabad'),(9,'Imran Shah','03001112222','imran.shah@gmail.com','37405-7778889-1','2001-08-15','Rawalpindi');
/*!40000 ALTER TABLE `player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `Reservation_ID` int NOT NULL AUTO_INCREMENT,
  `Player_ID` int NOT NULL,
  `Ground_ID` int NOT NULL,
  `Res_Date` date NOT NULL,
  `Start_Time` time NOT NULL,
  `End_Time` time NOT NULL,
  `Status` varchar(20) DEFAULT 'Pending',
  `Total_Amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`Reservation_ID`),
  KEY `Player_ID` (`Player_ID`),
  KEY `Ground_ID` (`Ground_ID`),
  CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`Player_ID`) REFERENCES `player` (`Player_ID`),
  CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`Ground_ID`) REFERENCES `ground` (`Ground_ID`),
  CONSTRAINT `reservation_chk_1` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Confirmed',_utf8mb4'Cancelled',_utf8mb4'Completed'))),
  CONSTRAINT `reservation_chk_2` CHECK ((`Total_Amount` >= 0)),
  CONSTRAINT `reservation_chk_3` CHECK ((`End_Time` > `Start_Time`))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation`
--

LOCK TABLES `reservation` WRITE;
/*!40000 ALTER TABLE `reservation` DISABLE KEYS */;
INSERT INTO `reservation` VALUES (1,1,1,'2026-04-26','08:00:00','10:00:00','Confirmed',3000.00),(2,2,1,'2026-04-26','16:00:00','18:00:00','Confirmed',3500.00),(3,3,2,'2026-04-26','09:00:00','11:00:00','Confirmed',4000.00),(4,1,2,'2026-04-27','18:00:00','20:00:00','Confirmed',4500.00),(5,4,3,'2026-04-27','14:00:00','16:00:00','Completed',5000.00),(6,5,4,'2026-04-28','17:00:00','19:00:00','Pending',2500.00),(7,6,1,'2026-04-20','10:00:00','12:00:00','Completed',3000.00),(8,1,3,'2026-04-15','08:00:00','10:00:00','Cancelled',4500.00),(9,7,2,'2026-04-10','15:00:00','17:00:00','Completed',4000.00),(10,8,6,'2026-04-12','19:00:00','21:00:00','Completed',3500.00),(11,2,3,'2026-04-05','14:00:00','16:00:00','Completed',5000.00),(12,3,1,'2026-04-01','08:00:00','10:00:00','Completed',3000.00),(13,4,3,'2026-04-27','08:00:00','10:00:00','Cancelled',4500.00);
/*!40000 ALTER TABLE `reservation` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_check_slot_before_reservation` BEFORE INSERT ON `reservation` FOR EACH ROW BEGIN
    DECLARE slot_count INT;

    -- Count matching AVAILABLE slots for this ground, date, and time
    SELECT COUNT(*) INTO slot_count
    FROM Slot
    WHERE Ground_ID    = NEW.Ground_ID
      AND Slot_Date    = NEW.Res_Date
      AND Start_Time   = NEW.Start_Time
      AND End_Time     = NEW.End_Time
      AND Is_Available = 'Y';

    -- If no available slot matches, reject the insert
    IF slot_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Booking rejected: slot is unavailable or does not exist.';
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_update_slot_after_reservation` AFTER INSERT ON `reservation` FOR EACH ROW BEGIN
    UPDATE Slot
    SET Is_Available = 'N'
    WHERE Ground_ID  = NEW.Ground_ID
      AND Slot_Date  = NEW.Res_Date
      AND Start_Time = NEW.Start_Time
      AND End_Time   = NEW.End_Time;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_free_slot_on_cancellation` AFTER UPDATE ON `reservation` FOR EACH ROW BEGIN
    IF NEW.Status = 'Cancelled' AND OLD.Status <> 'Cancelled' THEN
        UPDATE Slot
        SET Is_Available = 'Y'
        WHERE Ground_ID  = NEW.Ground_ID
          AND Slot_Date  = NEW.Res_Date
          AND Start_Time = NEW.Start_Time
          AND End_Time   = NEW.End_Time;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `slot`
--

DROP TABLE IF EXISTS `slot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slot` (
  `Slot_ID` int NOT NULL AUTO_INCREMENT,
  `Ground_ID` int NOT NULL,
  `Slot_Date` date NOT NULL,
  `Start_Time` time NOT NULL,
  `End_Time` time NOT NULL,
  `Is_Available` char(1) DEFAULT 'Y',
  PRIMARY KEY (`Slot_ID`),
  KEY `Ground_ID` (`Ground_ID`),
  CONSTRAINT `slot_ibfk_1` FOREIGN KEY (`Ground_ID`) REFERENCES `ground` (`Ground_ID`),
  CONSTRAINT `slot_chk_1` CHECK ((`Is_Available` in (_utf8mb4'Y',_utf8mb4'N'))),
  CONSTRAINT `slot_chk_2` CHECK ((`End_Time` > `Start_Time`))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `slot`
--

LOCK TABLES `slot` WRITE;
/*!40000 ALTER TABLE `slot` DISABLE KEYS */;
INSERT INTO `slot` VALUES (1,1,'2026-04-26','08:00:00','10:00:00','N'),(2,1,'2026-04-26','10:00:00','12:00:00','Y'),(3,1,'2026-04-26','16:00:00','18:00:00','N'),(4,2,'2026-04-26','09:00:00','11:00:00','N'),(5,2,'2026-04-26','15:00:00','17:00:00','Y'),(6,2,'2026-04-27','18:00:00','20:00:00','N'),(7,3,'2026-04-27','08:00:00','10:00:00','Y'),(8,3,'2026-04-27','14:00:00','16:00:00','N'),(9,4,'2026-04-28','17:00:00','19:00:00','N'),(10,6,'2026-04-28','19:00:00','21:00:00','Y');
/*!40000 ALTER TABLE `slot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'football_reservation'
--

--
-- Dumping routines for database 'football_reservation'
--

--
-- Final view structure for view `available_slots_view`
--

/*!50001 DROP VIEW IF EXISTS `available_slots_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `available_slots_view` AS select `s`.`Slot_ID` AS `Slot_ID`,`g`.`Ground_ID` AS `Ground_ID`,`g`.`Ground_Name` AS `Ground_Name`,`g`.`Location` AS `Location`,`g`.`Surface_Type` AS `Surface_Type`,`g`.`Capacity` AS `Capacity`,`s`.`Slot_Date` AS `Slot_Date`,`s`.`Start_Time` AS `Start_Time`,`s`.`End_Time` AS `End_Time`,timediff(`s`.`End_Time`,`s`.`Start_Time`) AS `Slot_Duration`,dayname(`s`.`Slot_Date`) AS `Day_Of_Week` from (`slot` `s` join `ground` `g` on((`s`.`Ground_ID` = `g`.`Ground_ID`))) where ((`s`.`Is_Available` = 'Y') and (`g`.`Status` = 'Active')) */;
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

-- Dump completed on 2026-04-25  1:29:02
