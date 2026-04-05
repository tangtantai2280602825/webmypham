-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: webmypham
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
-- Table structure for table `chi_tiet_don_hang`
--

DROP TABLE IF EXISTS `chi_tiet_don_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chi_tiet_don_hang` (
  `ma_chi_tiet_don_hang` int NOT NULL AUTO_INCREMENT,
  `ma_don_hang` int DEFAULT NULL,
  `ma_san_pham` int DEFAULT NULL,
  `so_luong` int DEFAULT NULL,
  `gia` float DEFAULT NULL,
  `ten_san_pham` varchar(255) DEFAULT NULL,
  `anh_sanpham` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ma_chi_tiet_don_hang`),
  KEY `ma_don_hang` (`ma_don_hang`),
  KEY `ma_san_pham` (`ma_san_pham`),
  CONSTRAINT `chi_tiet_don_hang_ibfk_1` FOREIGN KEY (`ma_don_hang`) REFERENCES `don_hang` (`ma_don_hang`),
  CONSTRAINT `chi_tiet_don_hang_ibfk_2` FOREIGN KEY (`ma_san_pham`) REFERENCES `san_pham` (`ma_san_pham`)
) ENGINE=InnoDB AUTO_INCREMENT=156 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_don_hang`
--

LOCK TABLES `chi_tiet_don_hang` WRITE;
/*!40000 ALTER TABLE `chi_tiet_don_hang` DISABLE KEYS */;
INSERT INTO `chi_tiet_don_hang` VALUES (151,148,30,1,259000,'Son lì Ruby Kiss','/images/son1.jpg'),(152,148,31,1,199000,'Son dưỡng Moist Touch','/images/son2.jpg'),(153,148,32,1,289000,'Son kem Velvet Matte','/images/son3.jpg'),(154,148,39,1,299000,'Phấn phủ Oil Control Powder','/images/phanphu1.jpg'),(155,148,40,1,349000,'Phấn phủ khoáng Natural Veil','/images/phanphu2.jpg');
/*!40000 ALTER TABLE `chi_tiet_don_hang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `danh_muc_san_pham`
--

DROP TABLE IF EXISTS `danh_muc_san_pham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `danh_muc_san_pham` (
  `ma_danh_muc` int NOT NULL AUTO_INCREMENT,
  `ten_danh_muc` varchar(255) NOT NULL,
  PRIMARY KEY (`ma_danh_muc`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `danh_muc_san_pham`
--

LOCK TABLES `danh_muc_san_pham` WRITE;
/*!40000 ALTER TABLE `danh_muc_san_pham` DISABLE KEYS */;
INSERT INTO `danh_muc_san_pham` VALUES (1,'Son'),(2,'Phấn phủ'),(3,'Tẩy trang'),(4,'Cọ'),(5,'Kẻ mắt');
/*!40000 ALTER TABLE `danh_muc_san_pham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `don_hang`
--

DROP TABLE IF EXISTS `don_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `don_hang` (
  `ma_don_hang` int NOT NULL AUTO_INCREMENT,
  `ma_khach_hang` int DEFAULT NULL,
  `ngay_dat_hang` date DEFAULT NULL,
  `tong_tien` float DEFAULT NULL,
  `trang_thai` int DEFAULT NULL,
  `ten_khach` varchar(255) DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  `ghi_chu` varchar(255) DEFAULT NULL,
  `sdt` varchar(10) DEFAULT NULL,
  `ma_nhan_vien` int DEFAULT NULL,
  `loai_thanh_toan` varchar(45) DEFAULT NULL,
  `trang_thai_thanh_toan` int DEFAULT NULL,
  PRIMARY KEY (`ma_don_hang`),
  KEY `ma_khach_hang` (`ma_khach_hang`),
  CONSTRAINT `don_hang_ibfk_1` FOREIGN KEY (`ma_khach_hang`) REFERENCES `khach_hang` (`ma_khach_hang`)
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `don_hang`
--

LOCK TABLES `don_hang` WRITE;
/*!40000 ALTER TABLE `don_hang` DISABLE KEYS */;
INSERT INTO `don_hang` VALUES (148,4,'2025-10-21',1395000,1,'Đinh Việt Hùng','tổ 11 , phường Hoàng Diệu , thành phố Thái Bình, Phường Dịch Vọng, Hoàn Kiếm, Hà Nội','Sản phẩm giao cẩn thận ạ','0343493518',NULL,'BuyLate',1);
/*!40000 ALTER TABLE `don_hang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoa_don_nhap`
--

DROP TABLE IF EXISTS `hoa_don_nhap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoa_don_nhap` (
  `ma_hoa_don` int NOT NULL AUTO_INCREMENT,
  `ngay_nhap` date NOT NULL,
  `tong_tien` float DEFAULT NULL,
  `ten_ncc` varchar(250) NOT NULL,
  `sdt` varchar(10) DEFAULT NULL,
  `ma_nhan_vien` int NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ma_hoa_don`),
  KEY `ma_nhan_vien` (`ma_nhan_vien`),
  CONSTRAINT `hoa_don_nhap_ibfk_1` FOREIGN KEY (`ma_nhan_vien`) REFERENCES `nhan_vien` (`ma_nhan_vien`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoa_don_nhap`
--

LOCK TABLES `hoa_don_nhap` WRITE;
/*!40000 ALTER TABLE `hoa_don_nhap` DISABLE KEYS */;
INSERT INTO `hoa_don_nhap` VALUES (1,'2024-05-12',500000000,'Huy Anh','0904772597',2,'tande9@gmail.com','Hưng Yên'),(2,'2024-01-11',500000000,'Kim Hằng','0930303030',1,'hungnhan1@gmail.com','Thái Bình'),(3,'2024-01-13',1000000000,'Trường Tín','0393939393',3,'haihavietnam@gmail.com','Thái Bình'),(5,'2024-06-16',500000000,'Funiki','0912345678',1,'nhacungcapa@example.com','Đông Hưng'),(6,'2023-12-12',650000000,'Trường An','0343493518',1,'truonghai2730@gmail.com','Hưng Hà');
/*!40000 ALTER TABLE `hoa_don_nhap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `khach_hang`
--

DROP TABLE IF EXISTS `khach_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `khach_hang` (
  `ma_khach_hang` int NOT NULL AUTO_INCREMENT,
  `ten_khach_hang` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  `so_dien_thoai` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`ma_khach_hang`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khach_hang`
--

LOCK TABLES `khach_hang` WRITE;
/*!40000 ALTER TABLE `khach_hang` DISABLE KEYS */;
INSERT INTO `khach_hang` VALUES (1,'Nguyễn Văn Ánhh','nguyenvana@example.com','123 Đường ABC, Quận XYZ, TP HCM','0901234567'),(2,'Trần Thị Ánh','tranthib@example.com','456 Đường XYZ, Quận ABC, TP HCM','0909876543'),(3,'Lê Hoàng Cương','lehoangc@example.com','789 Đường XYZ, Quận XYZ, TP HCM','0902468135'),(4,'Phạm Thị Dung','phamthid@example.com','321 Đường ABC, Quận XYZ, TP HCM','0903692581'),(5,'Võ Văn Thành','vovane@example.com','987 Đường ABC, Quận ABC, TP HCM','0907539512'),(6,'Hà Văn Cường','chithanh@gmail.com','912 Đường Hải long , Quận 1','0092929292'),(7,'Nguyễn Đức Thọ','Thotran@gmail.com',NULL,'0292992929'),(11,'Dinh Viet Hung','HuyHai299@gmail.com','Hà Nội','0904772587');
/*!40000 ALTER TABLE `khach_hang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kho_hang`
--

DROP TABLE IF EXISTS `kho_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kho_hang` (
  `ma_kho_hang` int NOT NULL AUTO_INCREMENT,
  `ten_san_pham` varchar(250) DEFAULT NULL,
  `so_luong` int DEFAULT NULL,
  `ngay_mua` date DEFAULT NULL,
  PRIMARY KEY (`ma_kho_hang`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kho_hang`
--

LOCK TABLES `kho_hang` WRITE;
/*!40000 ALTER TABLE `kho_hang` DISABLE KEYS */;
INSERT INTO `kho_hang` VALUES (6,'Son lì Ruby Kiss',25,'2025-09-13'),(7,'Son dưỡng Moist Touch',15,'2025-09-02'),(8,'Phấn phủ Oil Control Powder',25,'2025-09-03'),(9,'Phấn phủ khoáng Natural Veil',30,'2025-09-04'),(10,'Phấn phủ Air Touch Compact',18,'2025-09-05'),(11,'Dầu tẩy trang Deep Clean Oil',22,'2025-09-06'),(12,'Tẩy trang mắt môi Gentle Eye',40,'2025-09-07'),(13,'Cọ phủ phấn Large Powder Brush',35,'2025-09-08'),(14,'Cọ tán phấn má Blush Brush',10,'2025-09-09'),(15,'Chì kẻ mắt Soft Pencil',12,'2025-09-10');
/*!40000 ALTER TABLE `kho_hang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhan_vien`
--

DROP TABLE IF EXISTS `nhan_vien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nhan_vien` (
  `ma_nhan_vien` int NOT NULL AUTO_INCREMENT,
  `ten_nhan_vien` varchar(255) NOT NULL,
  `gioi_tinh` enum('Nam','Nữ','Khác') DEFAULT NULL,
  `ngay_sinh` date DEFAULT NULL,
  `dia_chi` varchar(255) DEFAULT NULL,
  `sdt` varchar(20) DEFAULT NULL,
  `cmnd` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `anh_nhanvien` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`ma_nhan_vien`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhan_vien`
--

LOCK TABLES `nhan_vien` WRITE;
/*!40000 ALTER TABLE `nhan_vien` DISABLE KEYS */;
INSERT INTO `nhan_vien` VALUES (1,'Nguyễn Văn Anhh','Nam','2004-07-14','Hà Nội','0123456789','012345678912','/images/Screenshot 2024-06-13 150940.png'),(2,'Trần Thị Bình','Nữ','2000-02-12','Hồ Chí Minh','0987654321','012345678912','/images/Screenshot 2024-06-16 200819.png'),(3,'Lê Văn Cương','Nam','1998-12-12','Đà Nẵng','0369874123','012345678912','/images/Screenshot 2024-06-13 154538.png'),(4,'Phạm Thị Trà Giang','Nữ','1995-12-12','Nha Trang','0932145786','012345678912','/images/Screenshot 2024-06-16 200652.png'),(5,'Hoàng Văn Minh','Nam','2000-06-14','Hải Phòng','0845263791','012345678912','/images/Screenshot 2024-06-13 154538.png'),(9,'Đinh Văn Hải','Nam','2025-04-14','Hưng Yên','0929292929','0929292929','/images/Screenshot 2024-06-13 154538.png');
/*!40000 ALTER TABLE `nhan_vien` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `san_pham`
--

DROP TABLE IF EXISTS `san_pham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `san_pham` (
  `ma_san_pham` int NOT NULL AUTO_INCREMENT,
  `ten_san_pham` varchar(255) NOT NULL,
  `gia` float DEFAULT NULL,
  `mo_ta` text,
  `anh_sanpham` varchar(350) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `ma_danh_muc` int DEFAULT NULL,
  `anhhover1` varchar(255) DEFAULT NULL,
  `anhhover2` varchar(255) DEFAULT NULL,
  `sale` varchar(15) DEFAULT NULL,
  `thongbao` varchar(255) DEFAULT NULL,
  `kich_thuoc` varchar(50) DEFAULT NULL,
  `soluong` int DEFAULT NULL,
  `mau_sac` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`ma_san_pham`),
  KEY `ma_danh_muc` (`ma_danh_muc`),
  CONSTRAINT `san_pham_ibfk_1` FOREIGN KEY (`ma_danh_muc`) REFERENCES `danh_muc_san_pham` (`ma_danh_muc`)
) ENGINE=InnoDB AUTO_INCREMENT=95 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `san_pham`
--

LOCK TABLES `san_pham` WRITE;
/*!40000 ALTER TABLE `san_pham` DISABLE KEYS */;
INSERT INTO `san_pham` VALUES (30,'Son lì Ruby Kiss',259000,'Son lì màu đỏ ruby bền màu, không khô môi.','/images/son1.jpg',1,'/images/son1.jpg','/images/son1.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Đỏ'),(31,'Son dưỡng Moist Touch',199000,'Giữ ẩm, lên màu nhẹ, phù hợp dùng hàng ngày.','/images/son2.jpg',1,'/images/son2.jpg','/images/son2.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Đỏ'),(32,'Son kem Velvet Matte',289000,'Chất son mịn mượt, finish lì tự nhiên.','/images/son3.jpg',1,'/images/son3.jpg','/images/son3.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Đỏ'),(39,'Phấn phủ Oil Control Powder',299000,'Làm mịn da, không gây bí tắc lỗ chân lông.','/images/phanphu1.jpg',2,'/images/phanphu1.jpg','/images/phanphu1.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu khói'),(40,'Phấn phủ khoáng Natural Veil',349000,'Làm mịn da, không gây bí tắc lỗ chân lông.','/images/phanphu2.jpg',2,'/images/phanphu2.jpg','/images/phanphu2.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu khói'),(45,'Phấn phủ Air Touch Compact',320000,'Dạng bột trong suốt, phù hợp mọi tông da.','/images/phanphu3.jpg',2,'/images/phanphu3.jpg','/images/phanphu3.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu khói'),(46,'Nước tẩy trang Micellar Fresh',210000,'Làm sạch dịu nhẹ, phù hợp da nhạy cảm.','/images/nuoctaytrang1.jpg',3,'/images/nuoctaytrang1.jpg','/images/nuoctaytrang1.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Trắng'),(47,'Dầu tẩy trang Deep Clean Oil',350000,'Làm sạch lớp trang điểm chống nước, dưỡng ẩm sau khi dùng.','/images/nuoctaytrang2.jpg',3,'/images/nuoctaytrang2.jpg','/images/nuoctaytrang2.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Trắng'),(88,'Cọ phủ phấn Large Powder Brush',220000,'Cọ to, giúp phủ phấn đều và nhanh.','/images/co1.jpg',4,'/images/co1.jpg','/images/co1.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu'),(89,'Cọ đánh nền Flat Kabuki',890000,'Tán nền mịn, không vệt cọ, lông mềm mượt.','/images/co2.jpg',4,'/images/co2.jpg','/images/co2.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu'),(90,'Cọ tán phấn má Blush Brush',950000,'Thiết kế vát chéo giúp đánh má tự nhiên.','/images/co3.jpg',4,'/images/co3.jpg','/images/co3.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu'),(91,'Cọ mắt Blending Brush',130000,'Dễ tán màu mắt, cho hiệu ứng chuyển màu mềm mại.','/images/co4.jpg',4,'/images/co4.jpg','/images/co4.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Nâu'),(92,'Kẻ mắt nước Waterproof Liner',220000,'Đầu bút siêu mảnh, chống lem suốt 24h.','/images/kemat1.jpg',5,'/images/kemat1.jpg','/images/kemat1.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Đen'),(93,'Kẻ mắt nâu Natural Brown Line',230000,'Lên màu đậm, không trôi, thích hợp makeup chuyên nghiệp.','/images/kemat2.jpg',5,'/images/kemat2.jpg','/images/kemat2.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Xám'),(94,'Kẻ mắt nâu Natural Brown Line',210000,'Tạo viền tự nhiên, giúp mắt to và sâu hơn.','/images/kemat3.jpg',5,'/images/kemat3.jpg','/images/kemat3.jpg','Sale','Giảm đẹp mua ngay sale hot','3.5g',100,'Xám');
/*!40000 ALTER TABLE `san_pham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tai_khoan`
--

DROP TABLE IF EXISTS `tai_khoan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tai_khoan` (
  `id_tai_khoan` int unsigned NOT NULL AUTO_INCREMENT,
  `ten_nguoi_dung` varchar(255) DEFAULT NULL,
  `mat_khau` varchar(255) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `sdt` varchar(10) DEFAULT NULL,
  `type` int DEFAULT NULL,
  `anh_nguoi_dung` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_tai_khoan`),
  KEY `fk_id_account` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tai_khoan`
--

LOCK TABLES `tai_khoan` WRITE;
/*!40000 ALTER TABLE `tai_khoan` DISABLE KEYS */;
INSERT INTO `tai_khoan` VALUES (4,'Đinh Việt Hùng','$2b$10$rhMTd5uU.6Qvc4.bpT6wze51wRmgubFgvDrAcUScJa6xDvPORP2DW','dinhviethung@gmail.com','0904772587',NULL,NULL),(5,'Nguyễn Minh Mạnh','$2b$10$5yZYRN43bwv2uZr0TbJI8ed/2Oufsll9vHZLIIb0tFDEI7pyMhYoK','nguyenminhmanh@gmail.com','0929292929',NULL,NULL),(6,'Ngô Quý Ánh','$2b$10$IemjdkEAgOseiNT6kRLX9umRWtscmVv1W32P6QbNlWFjdLjsaCgJu','ngoquyanh@gmail.com','0904772587',NULL,NULL);
/*!40000 ALTER TABLE `tai_khoan` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-21 20:53:31
