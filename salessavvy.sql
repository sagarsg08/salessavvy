-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: salessavvy
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `cart_item_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_item_id`),
  UNIQUE KEY `uk_cart` (`user_id`,`product_id`),
  KEY `fk_cart_product` (`product_id`),
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (3,1,1,3,'2026-07-24 18:23:25');
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','Electronic Products','2026-07-23 16:58:55','2026-07-23 16:58:55');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jwt_tokens`
--

DROP TABLE IF EXISTS `jwt_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jwt_tokens` (
  `token_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `token` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` timestamp NOT NULL,
  `expiry_date` datetime(6) NOT NULL,
  `is_revoked` bit(1) DEFAULT NULL,
  PRIMARY KEY (`token_id`),
  KEY `fk_token_user` (`user_id`),
  CONSTRAINT `fk_token_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jwt_tokens`
--

LOCK TABLES `jwt_tokens` WRITE;
/*!40000 ALTER TABLE `jwt_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `jwt_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price_per_unit` decimal(38,2) DEFAULT NULL,
  `total_price` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `fk_orderitem_order` (`order_id`),
  KEY `fk_orderitem_product` (`product_id`),
  CONSTRAINT `fk_orderitem_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_orderitem_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,'549e195a-683f-456d-8b5f-1defcc5cdb02',1,2,89999.00,179998.00),(2,'073025ef-448d-4d9c-8126-9db126980851',1,2,89999.00,179998.00),(3,'2be44c8b-3e0c-4435-86b5-2f2df664d348',1,1,89999.00,89999.00),(4,'f042cc22-1bfc-4e5b-9309-a4e888cbe2e8',1,1,89999.00,89999.00),(5,'84006054-b431-44e7-b378-b1193eb448f2',1,1,89999.00,89999.00),(6,'ab9372d7-8af1-4009-91c8-02ad7adf9a65',1,1,89999.00,89999.00),(7,'00bdacd4-9d5b-464b-9afd-d212cf7525c5',1,1,89999.00,89999.00),(8,'4fcd34b7-319a-4e98-afe5-9606d3751d79',1,1,89999.00,89999.00),(9,'907e3111-7aa4-4607-aebc-efe9e9c7a34e',1,1,100.00,100.00),(10,'f5d656bb-ab8f-4344-a0b2-6cc8d119f78a',1,1,100.00,100.00),(11,'ca839fea-6aac-48a9-bc2d-48832a162711',1,1,100.00,100.00),(12,'fbe1c866-0737-42e7-bd6e-516945434e5f',1,1,100.00,100.00),(13,'2de48556-9dd7-48ec-9e97-5eda04f901c1',1,1,100.00,100.00),(14,'d863cf42-e68d-425b-b3d1-aa583f9a978d',1,1,100.00,100.00),(15,'0d549bae-3422-4a18-8835-3c270172871f',2,1,15999.00,15999.00),(16,'736040e8-c14a-42b6-87d3-2b3356300b69',2,2,15999.00,31998.00),(17,'736040e8-c14a-42b6-87d3-2b3356300b69',8,1,1999.00,1999.00),(18,'a2da80c2-5908-44e4-a055-a954e680b770',4,1,109999.00,109999.00),(19,'08ea6adf-c097-4da3-923e-e0d02406b00a',2,1,15999.00,15999.00),(20,'14093cb5-c4f5-4850-a40b-d455f9c8bb06',1,1,100.00,100.00),(21,'565402cb-dea4-46b1-be10-7c8c9f3a5912',3,1,15999.00,15999.00),(22,'f5b5fd80-02ba-440c-af40-74c0a62b89b8',2,1,15999.00,15999.00),(23,'f5b5fd80-02ba-440c-af40-74c0a62b89b8',8,1,1999.00,1999.00),(24,'a21871d4-9633-4765-9c32-575e7f0f6b60',3,1,15999.00,15999.00),(25,'a21871d4-9633-4765-9c32-575e7f0f6b60',8,1,1999.00,1999.00),(26,'b2956f80-c643-400c-ba4f-bdc53bd41614',3,1,15999.00,15999.00),(27,'b2956f80-c643-400c-ba4f-bdc53bd41614',8,1,1999.00,1999.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` varchar(50) NOT NULL,
  `user_id` int NOT NULL,
  `total_amount` decimal(38,2) DEFAULT NULL,
  `status` enum('PENDING','CONFIRMED','SHIPPED','PAID','FAILED','DELIVERED','CANCELLED') DEFAULT 'PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  KEY `fk_order_user` (`user_id`),
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('00bdacd4-9d5b-464b-9afd-d212cf7525c5',3,89999.00,'PENDING','2026-07-25 10:42:35','2026-07-25 10:42:35'),('073025ef-448d-4d9c-8126-9db126980851',3,179998.00,'PENDING','2026-07-25 06:59:30','2026-07-25 06:59:30'),('08ea6adf-c097-4da3-923e-e0d02406b00a',5,15999.00,'PAID','2026-07-26 15:17:57','2026-07-26 15:18:24'),('0d549bae-3422-4a18-8835-3c270172871f',3,15999.00,'PAID','2026-07-25 19:26:16','2026-07-25 19:26:54'),('14093cb5-c4f5-4850-a40b-d455f9c8bb06',3,100.00,'PAID','2026-08-04 08:15:53','2026-08-04 08:16:30'),('2be44c8b-3e0c-4435-86b5-2f2df664d348',3,89999.00,'PENDING','2026-07-25 07:29:41','2026-07-25 07:29:41'),('2de48556-9dd7-48ec-9e97-5eda04f901c1',3,100.00,'PAID','2026-07-25 18:06:19','2026-07-25 18:07:15'),('4fcd34b7-319a-4e98-afe5-9606d3751d79',3,89999.00,'PENDING','2026-07-25 11:02:24','2026-07-25 11:02:24'),('549e195a-683f-456d-8b5f-1defcc5cdb02',1,179998.00,'PENDING','2026-07-23 18:16:34','2026-07-23 18:16:34'),('565402cb-dea4-46b1-be10-7c8c9f3a5912',6,15999.00,'PAID','2026-08-05 13:58:31','2026-08-05 13:59:01'),('736040e8-c14a-42b6-87d3-2b3356300b69',2,33997.00,'PAID','2026-07-26 09:47:27','2026-07-26 09:48:00'),('84006054-b431-44e7-b378-b1193eb448f2',3,89999.00,'PENDING','2026-07-25 10:35:23','2026-07-25 10:35:23'),('9050d7ac-6080-4b7d-99b2-3535d8edaa1d',1,89999.00,'PENDING','2026-07-23 17:35:20','2026-07-23 17:35:20'),('907e3111-7aa4-4607-aebc-efe9e9c7a34e',3,100.00,'PENDING','2026-07-25 11:11:36','2026-07-25 11:11:36'),('a21871d4-9633-4765-9c32-575e7f0f6b60',9,17998.00,'PENDING','2026-08-11 18:18:39','2026-08-11 18:18:39'),('a2da80c2-5908-44e4-a055-a954e680b770',5,109999.00,'PENDING','2026-07-26 15:17:11','2026-07-26 15:17:11'),('ab9372d7-8af1-4009-91c8-02ad7adf9a65',3,89999.00,'PENDING','2026-07-25 10:38:33','2026-07-25 10:38:33'),('b2956f80-c643-400c-ba4f-bdc53bd41614',9,17998.00,'PAID','2026-08-11 18:19:34','2026-08-11 18:20:00'),('ca839fea-6aac-48a9-bc2d-48832a162711',3,100.00,'PAID','2026-07-25 16:02:18','2026-07-25 16:02:54'),('d863cf42-e68d-425b-b3d1-aa583f9a978d',3,100.00,'PAID','2026-07-25 18:15:29','2026-07-25 18:16:05'),('f042cc22-1bfc-4e5b-9309-a4e888cbe2e8',3,89999.00,'PENDING','2026-07-25 08:42:53','2026-07-25 08:42:53'),('f5b5fd80-02ba-440c-af40-74c0a62b89b8',8,17998.00,'PAID','2026-08-05 16:42:48','2026-08-05 16:43:24'),('f5d656bb-ab8f-4344-a0b2-6cc8d119f78a',3,100.00,'PENDING','2026-07-25 11:13:47','2026-07-25 11:13:47'),('fbe1c866-0737-42e7-bd6e-516945434e5f',3,100.00,'PAID','2026-07-25 16:35:39','2026-07-25 16:36:11');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `amount` decimal(38,2) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `razorpay_order_id` varchar(255) DEFAULT NULL,
  `razorpay_payment_id` varchar(255) DEFAULT NULL,
  `razorpay_signature` varchar(255) DEFAULT NULL,
  `status` enum('FAILED','PENDING','REFUNDED','SUCCESS') DEFAULT NULL,
  `order_id` varchar(255) NOT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `UK8vo36cen604as7etdfwmyjsxt` (`order_id`),
  UNIQUE KEY `UKc3w49re3w3eiexjdnm9khcsd8` (`razorpay_order_id`),
  CONSTRAINT `FK81gagumt0r8y3rmudcgpbk42l` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,179998.00,'2026-07-24 00:09:31.018418','order_TH2v3txsTQScee',NULL,NULL,'PENDING','549e195a-683f-456d-8b5f-1defcc5cdb02'),(3,89999.00,'2026-07-25 16:32:26.773251','order_THiCOj71NFAnPg',NULL,NULL,'PENDING','4fcd34b7-319a-4e98-afe5-9606d3751d79'),(4,100.00,'2026-07-25 16:41:36.944913','order_THiM5KRCjqVBjk','pay_THiMCwSbbgQdBL','9050fa31ca5dee7116a23c5ed68f92aa8448eb238e7accd5cd0ff69beb999818','SUCCESS','907e3111-7aa4-4607-aebc-efe9e9c7a34e'),(5,100.00,'2026-07-25 16:43:47.308846','order_THiONdaDHHC1Xd','pay_THiOUuXqnc7OP1','2b0b245b0bbea1f8436f47bddb70d7df9a53679b7453f41d205589006906b82e','SUCCESS','f5d656bb-ab8f-4344-a0b2-6cc8d119f78a'),(6,100.00,'2026-07-25 21:32:18.917242','order_THnJAKwrYvKL5A','pay_THnJU8EhPm7VnV','90217db0662770c0abf8930ab9c8391f14fb0622626e3c99e98fa58859335c59','SUCCESS','ca839fea-6aac-48a9-bc2d-48832a162711'),(7,100.00,'2026-07-25 22:05:42.833490','order_THnsRiFlFuOGdq','pay_THnsdnmPh23irN','48298b52f54533b3401cd9c72937243db0a964a19f47baad8d8ba4cbbf4c6ad6','SUCCESS','fbe1c866-0737-42e7-bd6e-516945434e5f'),(8,100.00,'2026-07-25 23:36:21.019804','order_THpQBlri1sjjC6','pay_THpQqaqmhSIyt0','a4d2cb7757f62ae4284fea7c71a2b9136fe8121742e346e6e06dc687af0a9d1f','SUCCESS','2de48556-9dd7-48ec-9e97-5eda04f901c1'),(9,100.00,'2026-07-25 23:45:30.639813','order_THpZrrv6IJugQz','pay_THpa1ybs7APZjE','2754b3422a1e9c60d4a08acd41e2c69f5775fdd63433620a6cc7a9f1bcfd80a2','SUCCESS','d863cf42-e68d-425b-b3d1-aa583f9a978d'),(10,15999.00,'2026-07-26 00:56:19.298394','order_THqmfRP55IdvNW','pay_THqmvxKKs5fKwp','02a724bc751ce7d4c6336f3bfceca02fdde2cd6eb44b5f1e926f54201832f44e','SUCCESS','0d549bae-3422-4a18-8835-3c270172871f'),(11,33997.00,'2026-07-26 15:17:29.309456','order_TI5SNRPKNLBG6K','pay_TI5Sby01hWO4Jo','015270564a977d0c9d25b9fc093d9b2452c1749a575261bf450c72856ea0cd1f','SUCCESS','736040e8-c14a-42b6-87d3-2b3356300b69'),(12,109999.00,'2026-07-26 20:47:14.130538','order_TIB4i1nKtLkwbp',NULL,NULL,'PENDING','a2da80c2-5908-44e4-a055-a954e680b770'),(13,15999.00,'2026-07-26 20:47:57.398711','order_TIB5TDjv9aAttC','pay_TIB5ckxnQVMxnG','b99eedf202d0c9d35f441facf73139b65a7ef2b9de4cbc554b31938ed288590e','SUCCESS','08ea6adf-c097-4da3-923e-e0d02406b00a'),(14,100.00,'2026-08-04 13:45:57.308531','order_TLchkSJQLFGsGA','pay_TLci0gjNRlvdoO','735f768b8527526d4405b6e061fbc9fcb7ea7a91c0c06730daa9fd0c3f82dc3f','SUCCESS','14093cb5-c4f5-4850-a40b-d455f9c8bb06'),(15,15999.00,'2026-08-05 19:28:32.505633','order_TM74ovpuzRza20','pay_TM7526gJrzUaQx','9dcf2b33e6291d9f2fd65b3f9a5e4e5d2a77eff66529bc5fc7648792362f829c','SUCCESS','565402cb-dea4-46b1-be10-7c8c9f3a5912'),(16,17998.00,'2026-08-05 22:12:50.220663','order_TM9sMnEVF8I8uX','pay_TM9shpNwd5nPoU','33f7a9b5ed76c0ada963bf0fa64a67400d5f6a4b80b5a1248ea8c30bbb595522','SUCCESS','f5b5fd80-02ba-440c-af40-74c0a62b89b8'),(17,17998.00,'2026-08-11 23:48:40.067111','order_TOYib5yY2rFUfw',NULL,NULL,'PENDING','a21871d4-9633-4765-9c32-575e7f0f6b60'),(18,17998.00,'2026-08-11 23:49:34.896817','order_TOYjYn584sYtsx','pay_TOYjfqtT8cyHot','f728fb882586cf25ef9d9dc5e1b2a62336950423463b037ab08aeaa1fc4a0365','SUCCESS','b2956f80-c643-400c-ba4f-bdc53bd41614');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`image_id`),
  KEY `fk_product_image` (`product_id`),
  CONSTRAINT `fk_product_image` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `image_url` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `fk_product_category` (`category_id`),
  CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'iPhone 16','Apple Smartphone','Apple',100.00,3,1,1,'2026-07-23 17:08:41','2026-08-04 08:15:53','59b4f80d-fc82-4e39-9e7c-8d3add117f81_images (1).jpeg'),(2,'Samsung F16 5g','Latest Samsung smartphone','Samsung',15999.00,15,1,1,'2026-07-25 19:02:37','2026-08-05 16:42:48','34da22b8-3c2f-4db2-bb1d-540a31d81771_f16.webp'),(3,'Samsung F16 5g','Latest Samsung smartphone','Samsung',15999.00,17,1,1,'2026-07-25 19:04:11','2026-08-11 18:19:34','a464ea62-9866-424d-9ab1-cb6247f88fef_images (2).jpeg'),(4,'Apple iPhone 17 pro','Latest Apple smartphone','Apple',109999.00,14,1,NULL,'2026-07-26 06:18:05','2026-07-26 15:17:11','1cdde3f4-0da3-4327-99d0-4e022c1b2add_!7 pro.webp'),(5,'Apple iPhone 16','Latest Apple smartphone','Apple',89999.00,20,1,NULL,'2026-07-26 09:29:22','2026-07-26 09:34:06','a867678d-2d9b-4a5f-a567-2fa5299702ea_03212937-6e41-41af-8433-b165b665189e_images.jpeg'),(6,'Samsung galaxy s26 ultra','Latest samsung smartphone','Apsamsungple',129999.00,22,1,NULL,'2026-07-26 09:30:11','2026-07-26 09:32:37','331f0a10-05e8-40a2-97c6-721515d37ae3_images (3).jpeg'),(8,'US polo Tshirt','Latest Tshirt','US Polo',1999.00,16,1,NULL,'2026-07-26 09:37:35','2026-08-11 18:19:34','67b7a26a-c9cf-4ae2-9d65-2a278e00266b_images (5).jpeg');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('ADMIN','CUSTOMER') NOT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'sagar','sagar@gmail.com','$2a$10$nyqvWuTrOcDh5Ez7aVDbpezZWNglJa.YBM8z7GrU4aD5pX33RRVQe','CUSTOMER','9876543210','Mysuru','2026-07-21 18:45:09','2026-07-21 18:45:09'),(2,'Shravana','shravana@gmail.com','$2a$10$XE90io1Wybr7keyFuVY9GecXdiDIjz1xnymeXPtGBa8e7/7IbB8.2','ADMIN','9876543210','Mysuru','2026-07-24 15:53:11','2026-07-24 15:53:11'),(3,'Charan','charancc@gmail.com','$2a$10$E7KgOUzodbV0NOrPP6L48eAGHbSH6xnJ0FWhyceZYDI5W1IdUsZxu','CUSTOMER',NULL,NULL,'2026-07-25 05:18:35','2026-07-25 05:18:35'),(4,'Sandeep','sandeepss@gmail.com','$2a$10$1qLZDz2jrlSwBMjaAbGO3enQBixp.teJFw.lqzyy5MJH2Fryh208e','CUSTOMER',NULL,NULL,'2026-07-25 18:05:14','2026-07-25 18:05:14'),(5,'keerthi','keerthi@gmail.com','$2a$10$bcdzomiwjDMwUuqg4bRo/O2DWX6AnTt8gIhrmWUAY.we1muWnO2Ku','CUSTOMER',NULL,NULL,'2026-07-26 15:16:24','2026-07-26 15:16:24'),(6,'Khushi','khushi123@gmail.com','$2a$10$INDhjAYZJDd0Jhtr/2.sQOLXMEMIb/41qI7ZIM80dGUMTWXILAoXu','CUSTOMER',NULL,NULL,'2026-08-05 13:56:38','2026-08-05 13:56:38'),(8,'Roshini','roshinimk@gmail.com','$2a$10$Jeud1B20wJNFmrvYEFPsqejDZdYpw8oaZ9wLN6/lCnMXObZDjubne','CUSTOMER',NULL,NULL,'2026-08-05 16:39:36','2026-08-05 16:39:36'),(9,'pramod','pramod123@gmail.com','$2a$10$56IGqL1Kll3FTm27yu9iceM0o0MwnXC6y.bggtFpohZ20V7YgMFcC','CUSTOMER',NULL,NULL,'2026-08-11 18:16:33','2026-08-11 18:16:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-19 13:42:53
