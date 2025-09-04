-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: sarisi
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `branch`
--

DROP TABLE IF EXISTS `branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch` (
  `address` varchar(32) NOT NULL,
  `landline` varchar(32) DEFAULT NULL,
  `manager` int DEFAULT NULL,
  PRIMARY KEY (`address`),
  KEY `manager` (`manager`),
  CONSTRAINT `branch_ibfk_1` FOREIGN KEY (`manager`) REFERENCES `employee` (`ssn`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch`
--

LOCK TABLES `branch` WRITE;
/*!40000 ALTER TABLE `branch` DISABLE KEYS */;
INSERT INTO `branch` VALUES ('Ramallah','02-2969350',123456789),('Surda','02-2977017',223456789),('Test','02-2977026',223456789);
/*!40000 ALTER TABLE `branch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branchemployee`
--

DROP TABLE IF EXISTS `branchemployee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branchemployee` (
  `employee` int NOT NULL,
  `branch` varchar(32) NOT NULL,
  `salary` double DEFAULT NULL,
  PRIMARY KEY (`employee`,`branch`),
  KEY `branch` (`branch`),
  CONSTRAINT `branchemployee_ibfk_1` FOREIGN KEY (`employee`) REFERENCES `employee` (`ssn`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `branchemployee_ibfk_2` FOREIGN KEY (`branch`) REFERENCES `branch` (`address`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branchemployee`
--

LOCK TABLES `branchemployee` WRITE;
/*!40000 ALTER TABLE `branchemployee` DISABLE KEYS */;
INSERT INTO `branchemployee` VALUES (1203,'Ramallah',2500),(2123450,'Ramallah',2500),(101234567,'Ramallah',3500),(123456789,'Ramallah',3500),(212345678,'Surda',3500),(223456789,'Surda',3500),(234567890,'Surda',3500),(345678901,'Ramallah',3500),(445678901,'Surda',3500),(567890123,'Ramallah',3500),(778901234,'Surda',3500),(889012345,'Ramallah',3500),(990123456,'Surda',3500);
/*!40000 ALTER TABLE `branchemployee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `car`
--

DROP TABLE IF EXISTS `car`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `car` (
  `plateNumber` varchar(32) NOT NULL,
  `purchaseDate` date DEFAULT NULL,
  `warehouse` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`plateNumber`),
  KEY `warehouse` (`warehouse`),
  CONSTRAINT `car_ibfk_1` FOREIGN KEY (`warehouse`) REFERENCES `warehouse` (`address`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `car`
--

LOCK TABLES `car` WRITE;
/*!40000 ALTER TABLE `car` DISABLE KEYS */;
INSERT INTO `car` VALUES ('1121K','2019-08-05','Surda'),('1234H','2022-03-15','Ramallah'),('5678B','2021-06-22','Surda'),('9101H','2020-11-10','Ramallah');
/*!40000 ALTER TABLE `car` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `phone` varchar(32) NOT NULL,
  `address` varchar(32) DEFAULT NULL,
  `customerName` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES ('056-012-3450','Irsal','Huda Fares'),('056-012-3457','Irsal','Jamal Amer'),('056-123-4561','Sinjle','Yousef Sami'),('056-123-4562','Sinjle','Alaa Anwar'),('056-234-5674','Nablus','Omar Sami'),('056-234-5678','Nablus','Fatima Khalil'),('056-234-5679','Nablus','Khalid Rashid'),('056-345-6785','Terah','Kareem Saleh'),('056-345-6786','Terah','Ibrahim Youssef'),('056-345-6789','Terah','Lina Youssef'),('056-456-7890','Ramallah','Sara Tamer'),('056-456-7891','Ramallah','Tarek Yassin'),('056-456-7898','Ramallah','Laila Tariq'),('056-567-8901','Irsal','Reem Ibrahim'),('056-567-8902','Irsal','Dina Adel'),('056-567-8906','Irsal','Riyad Sameer'),('056-678-9012','Sinjle','Nour Hanif'),('056-678-9013','Sinjle','Mariam Wael'),('056-678-9014','Sinjle','Rania Sameer'),('056-789-0124','Nablus','Mariam Adel'),('056-789-0126','Nablus','Rasha Sami'),('056-890-1231','Terah','Farah Zaki'),('056-890-1236','Terah','Tariq Jamal'),('056-901-2343','Ramallah','Lamis Fadel'),('056-901-2348','Ramallah','Zainab Bilal'),('059-012-3452','Ramallah','Hiba Farid'),('059-012-3453','Ramallah','Nadia Waleed'),('059-123-4565','Irsal','Sahar Maher'),('059-123-4567','Irsal','Hassan Omar'),('059-123-4568','Irsal','Ola Nabil'),('059-234-5676','Sinjle','Nada Rafiq'),('059-234-5677','Sinjle','Mona Fadi'),('059-234-5678','Sinjle','Mohammed Ali'),('059-345-6780','Nablus','Nasser Zaki'),('059-345-6784','Nablus','Mira Ameen'),('059-345-6789','Nablus','Ayman Hussein'),('059-456-7890','Terah','Khaled Nader'),('059-456-7893','Terah','Fouad Hani'),('059-456-7895','Terah','Sahar Aziz'),('059-567-8903','Ramallah','Rami Ziad'),('059-567-8905','Ramallah','Ismail Hamid'),('059-678-9015','Irsal','Salma Saeed'),('059-678-9018','Irsal','Ziad Rami'),('059-789-0120','Sinjle','Adel Karim'),('059-789-0127','Sinjle','Yasmin Hadi'),('059-876-5432','Ramallah','Ahmad Salim'),('059-890-1235','Nablus','Ayman Shadi'),('059-890-1239','Nablus','Samir Karam'),('059-901-2341','Terah','Nabil Raed'),('059-901-2349','Terah','Rana Omar');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delievery_order`
--

DROP TABLE IF EXISTS `delievery_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delievery_order` (
  `orderId` int NOT NULL,
  `employee` int DEFAULT NULL,
  `car` varchar(32) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `address` varchar(32) DEFAULT NULL,
  `orderDate` varchar(32) DEFAULT NULL,
  `customer` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`orderId`),
  KEY `employee` (`employee`),
  KEY `car` (`car`),
  CONSTRAINT `delievery_order_ibfk_1` FOREIGN KEY (`employee`) REFERENCES `delivery` (`employee`) ON UPDATE CASCADE,
  CONSTRAINT `delievery_order_ibfk_2` FOREIGN KEY (`car`) REFERENCES `car` (`plateNumber`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delievery_order`
--

LOCK TABLES `delievery_order` WRITE;
/*!40000 ALTER TABLE `delievery_order` DISABLE KEYS */;
INSERT INTO `delievery_order` VALUES (123,112345678,'1121K',258,'Nablus','2024-5-28','Saleem Mohammad'),(124,456789012,'5678B',150,'Ramallah','2024-5-27','Fadi Tamer'),(125,678901234,'9101H',312,'Terah','2024-5-19','Sara Maher'),(126,789012345,'1234H',600,'Sinjle','2024-5-30','Mariam Sameeh'),(127,112345678,'1121K',2430,'Hebron','2024-5-10','Mohammad Ali'),(128,456789012,'5678B',200,'Tulkarm','2024-5-5','AbdulHameed Ziad'),(129,112345678,'1121K',420,'Nablus','2024-5-16','Ali Ali'),(130,789012345,'9101H',300,'Salfeet','2024-6-5','Sammeh'),(131,111111,'1121K',420,'Tulkarm','2024-3-5','Mohammad Kamal'),(132,112345678,'1234H',350,'Ramallah','2024-3-10','Amina Ahmad'),(133,456789012,'5678B',500,'Nablus','2024-3-12','Yousef Zayed'),(134,678901234,'9101H',620,'Jenin','2024-3-15','Hala Fares'),(135,789012345,'1121K',280,'Hebron','2024-3-18','Omar Saeed'),(136,111111,'1234H',400,'Jericho','2024-3-20','Layla Hamdan'),(137,112345678,'5678B',300,'Bethlehem','2024-3-25','Sami Jaber'),(138,456789012,'9101H',550,'Qalqilya','2024-3-28','Mona Nassar'),(139,678901234,'1121K',470,'Salfit','2024-3-30','Hassan Younis'),(140,789012345,'1234H',320,'Tubas','2024-4-2','Fadi Khalil'),(141,111111,'5678B',390,'Tulkarm','2024-4-5','Nadine Rashid'),(142,112345678,'9101H',430,'Ramallah','2024-4-7','Lina Amjad'),(143,456789012,'1121K',360,'Nablus','2024-4-10','Kareem Salah'),(144,678901234,'1234H',490,'Jenin','2024-4-12','Noor Azzam'),(145,789012345,'5678B',310,'Hebron','2024-4-15','Sara Jihad'),(146,111111,'9101H',520,'Jericho','2024-4-18','Hatem Rami'),(147,112345678,'1121K',270,'Bethlehem','2024-4-20','Dana Issa'),(148,456789012,'1234H',580,'Qalqilya','2024-4-23','Fayez Adnan'),(149,678901234,'5678B',460,'Salfit','2024-4-25','Manal Tariq'),(150,789012345,'9101H',340,'Tubas','2024-4-28','Zaid Maher'),(151,111111,'1121K',410,'Tulkarm','2024-5-2','Rana Sameer'),(152,112345678,'1234H',370,'Ramallah','2024-5-4','Bilal Ahmad'),(153,456789012,'5678B',530,'Nablus','2024-5-6','Mira Nabeel'),(154,678901234,'9101H',290,'Jenin','2024-5-8','Yara Said'),(155,789012345,'1121K',540,'Hebron','2024-5-10','Adel Hisham'),(156,111111,'1234H',300,'Jericho','2024-5-12','Lama Rafat'),(157,112345678,'5678B',450,'Bethlehem','2024-5-14','Salma Anwar'),(158,456789012,'9101H',320,'Qalqilya','2024-5-16','Basil Omar'),(159,678901234,'1121K',510,'Salfit','2024-5-18','Rima Wael'),(160,789012345,'1234H',350,'Tubas','2024-5-20','Osama Iyad'),(161,111111,'5678B',490,'Tulkarm','2024-5-22','Dina Khaled'),(162,112345678,'9101H',380,'Ramallah','2024-5-24','Farah Jameel'),(163,456789012,'1121K',470,'Nablus','2024-5-26','Hassan Khalil'),(164,678901234,'1234H',310,'Jenin','2024-5-28','Leila Hamed'),(165,789012345,'5678B',520,'Hebron','2024-5-30','Amal Naser'),(166,111111,'9101H',280,'Jericho','2024-3-2','Karim Fathi'),(167,112345678,'1121K',430,'Bethlehem','2024-3-4','Nour Samer'),(168,456789012,'1234H',360,'Qalqilya','2024-3-6','Sahar Raed'),(169,678901234,'5678B',490,'Salfit','2024-3-8','Tamer Wael'),(170,789012345,'9101H',310,'Tubas','2024-3-11','Lina Tareq');
/*!40000 ALTER TABLE `delievery_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery`
--

DROP TABLE IF EXISTS `delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery` (
  `employee` int NOT NULL,
  `salary` double DEFAULT NULL,
  PRIMARY KEY (`employee`),
  CONSTRAINT `delivery_ibfk_1` FOREIGN KEY (`employee`) REFERENCES `employee` (`ssn`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery`
--

LOCK TABLES `delivery` WRITE;
/*!40000 ALTER TABLE `delivery` DISABLE KEYS */;
INSERT INTO `delivery` VALUES (111111,2300),(112345678,4000),(456789012,4200),(678901234,3700),(789012345,3500);
/*!40000 ALTER TABLE `delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `ssn` int NOT NULL,
  `employeeName` varchar(32) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `address` varchar(32) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `supervisor` int DEFAULT NULL,
  `hiringDate` date DEFAULT NULL,
  PRIMARY KEY (`ssn`),
  KEY `supervisor` (`supervisor`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`supervisor`) REFERENCES `employee` (`ssn`) ON UPDATE CASCADE,
  CONSTRAINT `employee_ibfk_2` FOREIGN KEY (`supervisor`) REFERENCES `employee` (`ssn`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1203,'Ahmad',20,'Sinjle','059-9654',678901234,'2024-06-02'),(111111,'Rahaf Ziadah',20,'Terah','056-999-586',678901234,'2024-06-02'),(2123450,'Ahmad Hamdi',20,'Ramallah','056-958-965',678901234,'2024-06-01'),(101112345,'Zaina Hani',39,'Sinjle','056-101-1234',123456789,'2014-05-15'),(101234567,'Bilal Nassar',36,'Ien Mosbah','059-101-2345',678901234,'2011-03-22'),(112345678,'Mariam Hasan',29,'Nablus','056-112-3456',789012345,'2019-10-20'),(121314567,'Rasha Amjad',34,'Nablus','059-121-3456',567890123,'2013-10-22'),(123456789,'Ahmed Al-Farsi',35,'Ramallah','059-123-4567',NULL,'2019-06-15'),(131415678,'Hussein Kamel',32,'Surda','056-131-4567',678901234,'2012-08-19'),(141516789,'Hind Mustafa',26,'Nablus','059-141-5678',123456789,'2022-12-14'),(151617890,'Mustafa Ali',30,'Ramallah','056-151-6789',234567890,'2021-09-10'),(161718901,'Yara Adnan',36,'Irsal','059-161-7890',345678901,'2020-06-30'),(171819012,'Salem Tawfiq',41,'Terah','056-171-8901',456789012,'2019-03-25'),(181920123,'Lubna Anwar',27,'Surda','059-181-9012',567890123,'2018-11-18'),(192021234,'Othman Bashir',38,'Nablus','056-192-0123',123456789,'2017-05-22'),(202122345,'Reem Fareed',42,'Ramallah','059-202-1234',234567890,'2016-07-29'),(212223456,'Firas Zayed',30,'Irsal','056-212-2345',345678901,'2015-12-16'),(212345678,'Salma Khatib',32,'Surda','056-212-3456',789012345,'2017-12-01'),(222324567,'Abeer Omar',33,'Sinjle','059-222-3456',456789012,'2014-01-20'),(223456789,'Khaled Ibrahim',40,'Nablus','059-223-4567',NULL,'2011-07-22'),(232425678,'Zain Maher',35,'Sinjle','056-232-4567',567890123,'2013-04-27'),(234567890,'Fatima Khalil',28,'Nablus','056-234-5678',123456789,'2015-09-23'),(323456789,'Fadi Qadri',29,'Nablus','059-323-4567',123456789,'2020-01-10'),(334567890,'Noura Abed',31,'Ramallah','056-334-5678',123456789,'2016-10-12'),(345678901,'Hassan Mansour',42,'Sinjle','059-345-6789',123456789,'2013-03-12'),(434567890,'Nadia Ismail',33,'Ramallah','056-434-5678',234567890,'2019-04-18'),(445678901,'Sami Hamed',46,'Irsal','059-445-6789',123456789,'2004-04-05'),(456789012,'Layla Ahmed',50,'Nablus','056-456-7890',345678901,'2012-01-25'),(545678901,'Karim Suleiman',37,'Irsal','059-545-6789',345678901,'2018-07-22'),(556789012,'Dana Qasim',27,'Ien Mosbah','056-556-7890',345678901,'2018-02-15'),(567890123,'Mohammad Saeed',37,'Terah','059-567-8901',345678901,'2012-11-05'),(656789012,'Leila Barakat',28,'Ien Mosbah','056-656-7890',456789012,'2021-05-14'),(667890123,'Rami Taha',38,'Surda','059-667-8901',345678901,'2013-11-09'),(678901234,'Aisha Jibril',45,'Tulkarm','056-678-9012',123456789,'2015-08-19'),(767890123,'Samir Habash',40,'Surda','059-767-8901',567890123,'2017-11-09'),(778901234,'Hiba Kamal',29,'Nablus','056-778-9012',123456789,'2019-06-23'),(789012345,'Omar Rahman',30,'Qalqilya','059-789-0123',567890123,'2017-02-27'),(878901234,'Maha Darwish',31,'Nablus','056-878-9012',123456789,'2016-03-27'),(889012345,'Amir Fares',53,'Ramallah','059-889-0123',567890123,'1996-05-17'),(890123456,'Zainab Yusuf',55,'Irsal','056-890-1234',456789012,'2010-04-30'),(901234567,'Yousef Nader',33,'Salfit','059-901-2345',678901234,'2014-07-14'),(989012345,'Tamer Halabi',35,'Ramallah','059-989-0123',234567890,'2015-02-12'),(990123456,'Lina Yasin',34,'Irsal','056-990-1234',456789012,'2015-08-30');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manager`
--

DROP TABLE IF EXISTS `manager`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manager` (
  `passwd` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manager`
--

LOCK TABLES `manager` WRITE;
/*!40000 ALTER TABLE `manager` DISABLE KEYS */;
INSERT INTO `manager` VALUES ('kareem');
/*!40000 ALTER TABLE `manager` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` int NOT NULL,
  `productName` varchar(32) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (104009921,'plastic scalpel',10,1.5),(104023102,'stapler 26/6',5,6),(104072006,'memostick 75*75 400 paper',4,8),(104079901,'Notes Papers 50',10,3),(104094303,'UHU stick 21g',8,5),(104179905,'blue board eraser',10,1.5),(104180377,'catroon 2 pocket file EAGLE ',2,2.5),(104300719,'UNO boxfile red 8cm',2,7),(104300749,'UNO boxfile red 5cm',6,7),(104330164,'transparent stick',1,4),(104349902,'small scissors',10,0.98),(104349921,'large scissors',10,4.6),(115021003,'pincel',5,2.5),(115042011,'dry pastel chalks',10,14.9),(115049912,'oil pastel disney colors',10,3.8),(115102301,'glass colors',10,7.8),(115174902,'sharpaner circular EISEN/20',6,8),(115189940,'eraser rubber/30 Admiral',5,8),(121009940,'8 admiral crown pens',6,8),(122001512,'Red Pen Box 50',9,38),(122001513,'Blue Pen Box 50',7,38),(122009741,'Pen',6,1),(122009745,'blue pen',10,0.5),(122009746,'Admiral PANDA blue pen',4,2.5),(122009747,'Admiral PANDA red pen',6,9),(122009748,'Admiral PANDA black pen',2,0.8),(122009863,'blue pen',8,17),(123029968,'yellow pencil Orbit Dozen',2,4),(124009915,'yellow marker neon INEPLUS',3,9),(124009916,'blue marker neon INEPLUS',5,2.3),(124009917,'green marker',3,2.5),(124009918,'orange marker',6,3),(125001426,'black flowmaster STA',10,1.1),(125001427,'red flowmaster STA',10,1.1),(125001428,'blue flowmaster STA',10,1.1),(125001429,'green flowmaster STA',10,1.1),(125001455,'white board marker (black)',5,1.3),(125001456,'white board marker (red)',5,1.3),(125001457,'white board marker (blue)',5,1.3),(125001458,'white board marker (green)',5,1.3),(138109903,'Flip copyBook A5',3,1.2),(138109908,'Foolscap paper',4,1),(144600305,'Photo Paper',6,16),(144600901,'copier paper 80 XEROX ream',8,15),(144600902,'scanning papers ream',8,75),(144659911,'colorful cardboard ream',5,6.3),(144659916,'light colored cartoon A5',5,27),(144669921,'white cardboard',5,0.8),(144669931,'colorful cardboard 70 * 100',5,1),(144669985,'biscuit paper 70 * 50',5,2.3),(144819910,'Photo Paper Roll ',5,130),(177010111,'felt paper A4',10,7),(177019609,'circular wood',20,2),(177019931,'mosaic 1kg',5,26),(177030138,'wood burner',2,17),(177030150,'Gypsum 1kg',2,3.4),(177030152,'Gypsum mold middile',2,4.5),(177030192,'colorful sol paper',5,2.8),(177030224,'canvos board 15 * 15',5,5.5),(177030225,'canvos board 20 * 15',5,5.5),(201000670,'Calculator',9,9),(201509901,'Flip chart stand',4,450),(201509951,'Flip Chart Paper',7,25),(214190352,'Tension printer',4,750),(214200188,'Printer ink',4,57),(214710106,'Durecell batteries AAA 8 pack',7,22),(214710110,'Durecell batteries AA /8',3,22),(214719932,'AA 1.5v bettery 4',5,3),(214719933,'AAA 1.5v bettery 4',5,3),(890035575,'wireless mouse',4,65),(890037251,'calculator DELI-M01420',3,28),(890037255,'wood stand',5,3.5);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `ssn` int NOT NULL,
  `supplierName` varchar(32) DEFAULT NULL,
  `company` varchar(32) DEFAULT NULL,
  `address` varchar(32) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`ssn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier`
--

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES (101112113,'Ali Mustafa','Palestine Supplies Co.','Ramallah','059-0123-010'),(111213214,'Nadia Hamad','Salfit Resources','Salfit','059-0123-011'),(202223224,'Sara Ahmed','Kangro','Nablus','059-0123-012'),(303334335,'Omar Hassan','Jericho Goods','Jericho','059-0123-013'),(404445446,'Layla Khalil','Hebron Supplies','Hebron','059-0123-014'),(505556557,'Yousef Saleh','Nablus Traders','Nablus','059-1011-015'),(606667668,'Mona Jibril','lineplus','Ramallah','059-1222-015'),(707778779,'Tariq Saeed','admirad','Ramallah','059-2233-012'),(808889890,'Amina Karim','XEROX','Tulkarm','059-2233-123'),(909990991,'Hassan Nader','STA','Nablus','059-2233-124');
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supplier_warehouse`
--

DROP TABLE IF EXISTS `supplier_warehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_warehouse` (
  `supplier` int NOT NULL,
  `warehouse` varchar(32) NOT NULL,
  `product` int NOT NULL,
  `supplyDate` date DEFAULT NULL,
  PRIMARY KEY (`supplier`,`warehouse`,`product`),
  KEY `warehouse` (`warehouse`),
  KEY `product` (`product`),
  CONSTRAINT `supplier_warehouse_ibfk_1` FOREIGN KEY (`supplier`) REFERENCES `supplier` (`ssn`) ON UPDATE CASCADE,
  CONSTRAINT `supplier_warehouse_ibfk_2` FOREIGN KEY (`warehouse`) REFERENCES `warehouse` (`address`) ON UPDATE CASCADE,
  CONSTRAINT `supplier_warehouse_ibfk_3` FOREIGN KEY (`product`) REFERENCES `product` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supplier_warehouse`
--

LOCK TABLES `supplier_warehouse` WRITE;
/*!40000 ALTER TABLE `supplier_warehouse` DISABLE KEYS */;
INSERT INTO `supplier_warehouse` VALUES (202223224,'Ramallah',104330164,'2024-04-06'),(202223224,'Ramallah',214190352,'2024-04-18'),(303334335,'Surda',104079901,'2024-03-09'),(303334335,'Surda',214710106,'2024-05-16'),(303334335,'Surda',214710110,'2024-05-14'),(404445446,'Ramallah',138109903,'2024-05-06'),(404445446,'Ramallah',144659916,'2024-03-05'),(404445446,'Ramallah',201509951,'2024-03-29'),(404445446,'Surda',104300719,'2024-03-28'),(404445446,'Surda',104300749,'2024-03-30'),(404445446,'Surda',122009741,'2024-02-19'),(404445446,'Surda',122009746,'2024-05-25'),(404445446,'Surda',138109903,'2024-01-26'),(404445446,'Surda',201000670,'2024-04-30'),(505556557,'Ramallah',144659911,'2024-05-01'),(505556557,'Surda',104079901,'2024-02-27'),(606667668,'Ramallah',124009916,'2024-05-24'),(606667668,'Ramallah',124009917,'2024-05-25'),(606667668,'Surda',124009918,'2024-04-12'),(707778779,'Ramallah',104094303,'2024-04-14'),(707778779,'Ramallah',122001512,'2024-03-27'),(707778779,'Ramallah',122001513,'2024-05-10'),(707778779,'Ramallah',122009747,'2024-03-04'),(707778779,'Ramallah',122009748,'2024-04-14'),(707778779,'Ramallah',122009863,'2024-04-06'),(707778779,'Ramallah',123029968,'2024-03-13'),(707778779,'Ramallah',124009915,'2024-01-25'),(707778779,'Surda',104180377,'2024-01-30'),(707778779,'Surda',115189940,'2024-03-31'),(808889890,'Ramallah',144600901,'2024-02-05'),(808889890,'Surda',144600902,'2024-05-06'),(808889890,'Surda',144819910,'2024-05-20'),(909990991,'Ramallah',104072006,'2024-05-24'),(909990991,'Ramallah',201509901,'2024-05-13'),(909990991,'Surda',125001426,'2024-01-21'),(909990991,'Surda',125001427,'2024-03-06'),(909990991,'Surda',125001428,'2024-01-15'),(909990991,'Surda',125001429,'2024-05-12');
/*!40000 ALTER TABLE `supplier_warehouse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouse`
--

DROP TABLE IF EXISTS `warehouse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouse` (
  `address` varchar(32) NOT NULL,
  `landline` varchar(32) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `space` int DEFAULT NULL,
  `manager` int DEFAULT NULL,
  PRIMARY KEY (`address`),
  KEY `manager` (`manager`),
  CONSTRAINT `warehouse_ibfk_1` FOREIGN KEY (`manager`) REFERENCES `employee` (`ssn`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse`
--

LOCK TABLES `warehouse` WRITE;
/*!40000 ALTER TABLE `warehouse` DISABLE KEYS */;
INSERT INTO `warehouse` VALUES ('Ramallah','02-213456',500,300,123456789),('Surda','02-2987015',500,300,223456789);
/*!40000 ALTER TABLE `warehouse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouse_branch`
--

DROP TABLE IF EXISTS `warehouse_branch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouse_branch` (
  `branch` varchar(32) NOT NULL,
  `warehouse` varchar(32) NOT NULL,
  `product` int NOT NULL,
  `moveDate` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`branch`,`warehouse`,`product`),
  KEY `warehouse` (`warehouse`),
  KEY `product` (`product`),
  CONSTRAINT `warehouse_branch_ibfk_1` FOREIGN KEY (`branch`) REFERENCES `branch` (`address`) ON UPDATE CASCADE,
  CONSTRAINT `warehouse_branch_ibfk_2` FOREIGN KEY (`warehouse`) REFERENCES `warehouse` (`address`) ON UPDATE CASCADE,
  CONSTRAINT `warehouse_branch_ibfk_3` FOREIGN KEY (`product`) REFERENCES `product` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse_branch`
--

LOCK TABLES `warehouse_branch` WRITE;
/*!40000 ALTER TABLE `warehouse_branch` DISABLE KEYS */;
INSERT INTO `warehouse_branch` VALUES ('Ramallah','Ramallah',104009921,'2024-5-17'),('Ramallah','Ramallah',104023102,'2024-5-17'),('Ramallah','Ramallah',104072006,'2024-5-17'),('Ramallah','Ramallah',104079901,'2024-5-17'),('Ramallah','Ramallah',104094303,'2024-5-17'),('Ramallah','Ramallah',104179905,'2024-5-17'),('Ramallah','Ramallah',104180377,'2024-5-17'),('Ramallah','Ramallah',104300719,'2024-5-17'),('Ramallah','Ramallah',104300749,'2024-5-17'),('Ramallah','Ramallah',104330164,'2024-5-17'),('Ramallah','Ramallah',104349902,'2024-5-17'),('Ramallah','Ramallah',104349921,'2024-5-17'),('Ramallah','Ramallah',115021003,'2024-5-17'),('Ramallah','Ramallah',115042011,'2024-5-17'),('Ramallah','Ramallah',115049912,'2024-5-17'),('Ramallah','Ramallah',115102301,'2024-5-17'),('Ramallah','Ramallah',115174902,'2024-5-17'),('Ramallah','Ramallah',115189940,'2024-5-17'),('Surda','Surda',121009940,'2024-5-28'),('Surda','Surda',122001512,'2024-5-28'),('Surda','Surda',122001513,'2024-5-28'),('Surda','Surda',122009741,'2024-5-28'),('Surda','Surda',122009745,'2024-5-28'),('Surda','Surda',122009746,'2024-5-28'),('Surda','Surda',122009747,'2024-5-28'),('Surda','Surda',122009748,'2024-5-28'),('Surda','Surda',122009863,'2024-5-28'),('Surda','Surda',123029968,'2024-5-28'),('Surda','Surda',124009915,'2024-5-28'),('Surda','Surda',124009916,'2024-5-28'),('Surda','Surda',124009917,'2024-5-28'),('Surda','Surda',124009918,'2024-5-28'),('Surda','Surda',125001426,'2024-5-28'),('Surda','Surda',125001427,'2024-5-28'),('Surda','Surda',125001428,'2024-5-28'),('Surda','Surda',125001429,'2024-5-28'),('Surda','Surda',125001455,'2024-5-28'),('Surda','Surda',125001456,'2024-5-28'),('Surda','Surda',125001457,'2024-5-28'),('Surda','Surda',125001458,'2024-5-28');
/*!40000 ALTER TABLE `warehouse_branch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouseemployee`
--

DROP TABLE IF EXISTS `warehouseemployee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `warehouseemployee` (
  `employee` int NOT NULL,
  `warehouse` varchar(32) NOT NULL,
  `salary` double DEFAULT NULL,
  PRIMARY KEY (`employee`,`warehouse`),
  KEY `warehouse` (`warehouse`),
  CONSTRAINT `warehouseemployee_ibfk_1` FOREIGN KEY (`employee`) REFERENCES `employee` (`ssn`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `warehouseemployee_ibfk_2` FOREIGN KEY (`warehouse`) REFERENCES `warehouse` (`address`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouseemployee`
--

LOCK TABLES `warehouseemployee` WRITE;
/*!40000 ALTER TABLE `warehouseemployee` DISABLE KEYS */;
INSERT INTO `warehouseemployee` VALUES (101112345,'Surda',4100),(121314567,'Ramallah',4200),(131415678,'Surda',3500),(141516789,'Ramallah',3000),(151617890,'Surda',3100),(161718901,'Ramallah',3200),(171819012,'Surda',3300),(181920123,'Ramallah',3400),(192021234,'Surda',3500),(202122345,'Ramallah',3600),(212223456,'Surda',3700),(222324567,'Ramallah',3800),(223456789,'Ramallah',4600),(232425678,'Surda',3900),(323456789,'Ramallah',3500),(334567890,'Surda',4100),(434567890,'Surda',3700),(545678901,'Ramallah',3600),(556789012,'Ramallah',3700),(656789012,'Surda',3400),(667890123,'Surda',3800),(767890123,'Ramallah',3800),(878901234,'Surda',3300),(901234567,'Surda',4000),(989012345,'Ramallah',3900);
/*!40000 ALTER TABLE `warehouseemployee` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-06-09  1:43:45
