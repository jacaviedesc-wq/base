CREATE DATABASE  IF NOT EXISTS `db_ecorisk` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_ecorisk`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_ecorisk
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `tbl_adicional_persona`
--

DROP TABLE IF EXISTS `tbl_adicional_persona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_adicional_persona` (
  `id_adicional_persona` int NOT NULL AUTO_INCREMENT,
  `direccion_persona` varchar(50) DEFAULT NULL,
  `telefono_persona` varchar(25) DEFAULT NULL,
  `correo_persona` varchar(50) DEFAULT NULL,
  `id_persona` int DEFAULT NULL,
  `id_rol` int DEFAULT NULL,
  `id_genero` int DEFAULT NULL,
  `id_localidad` varchar(10) DEFAULT NULL,
  `estado_adicional_persona` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_adicional_persona`),
  KEY `id_persona` (`id_persona`),
  KEY `id_rol` (`id_rol`),
  KEY `id_genero` (`id_genero`),
  KEY `id_localidad` (`id_localidad`),
  CONSTRAINT `tbl_adicional_persona_ibfk_1` FOREIGN KEY (`id_persona`) REFERENCES `tbl_persona` (`id_persona`),
  CONSTRAINT `tbl_adicional_persona_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `tbl_rol` (`id_rol`),
  CONSTRAINT `tbl_adicional_persona_ibfk_3` FOREIGN KEY (`id_genero`) REFERENCES `tbl_genero` (`id_genero`),
  CONSTRAINT `tbl_adicional_persona_ibfk_4` FOREIGN KEY (`id_localidad`) REFERENCES `tbl_localidades` (`id_localidad`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_adicional_persona`
--

LOCK TABLES `tbl_adicional_persona` WRITE;
/*!40000 ALTER TABLE `tbl_adicional_persona` DISABLE KEYS */;
INSERT INTO `tbl_adicional_persona` VALUES (1,'Calle 169 # 48-10 T3 Apto 302','3022948653','margav013@gmail.com',2,1,1,'LOC015',1),(2,'Calle 169#48-10 torre 3 apartamento 302','3022948653','odtorresb@sanmateo.edu.co',3,1,2,'LOC015',1),(3,'Calle 169 # 48-10 T3 Apto 302','3022948653','mviloriag@sanmateo.edu.co',4,1,2,'LOC003',1),(4,'Calle 169#48-10 torre 3 apartamento 302','3107616823','margasofia.82@gmail.com',5,1,1,'LOC003',1),(5,'Calle 169 # 48-10 T3 Apto 302','3107616823','margasofia.82@gmail.com',6,1,1,'LOC015',1);
/*!40000 ALTER TABLE `tbl_adicional_persona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_barrio`
--

DROP TABLE IF EXISTS `tbl_barrio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_barrio` (
  `id_barrio` varchar(10) NOT NULL,
  `nombre_barrio` varchar(50) DEFAULT NULL,
  `id_localidad` varchar(10) DEFAULT NULL,
  `estado_barrio` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_barrio`),
  KEY `id_localidad` (`id_localidad`),
  CONSTRAINT `tbl_barrio_ibfk_1` FOREIGN KEY (`id_localidad`) REFERENCES `tbl_localidades` (`id_localidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_barrio`
--

LOCK TABLES `tbl_barrio` WRITE;
/*!40000 ALTER TABLE `tbl_barrio` DISABLE KEYS */;
INSERT INTO `tbl_barrio` VALUES ('BARRIO001','Caracas','LOC001',1),('BARRIO002','Ciudad Berna','LOC001',1),('BARRIO003','Ciudad Jardín Sur','LOC001',1),('BARRIO004','La Hortúa','LOC001',1),('BARRIO005','Policarpa','LOC001',1),('BARRIO006','Sevilla','LOC001',1),('BARRIO007','Eduardo Frei','LOC001',1),('BARRIO008','La Fragua','LOC001',1),('BARRIO009','La Fraguita','LOC001',1),('BARRIO010','Luna Park','LOC001',1),('BARRIO011','Restrepo','LOC001',1),('BARRIO012','Restrepo Occidental','LOC001',1),('BARRIO013','San Antonio','LOC001',1),('BARRIO014','San Jorge Central II Sector','LOC001',1),('BARRIO015','Santander','LOC001',1),('BARRIO016','Santander Sur','LOC001',1),('BARRIO017','Sena','LOC001',1),('BARRIO018','Villa Mayor Oriental','LOC001',1),('BARRIO019','Conjunto Residencial Calle 100','LOC002',1),('BARRIO020','Entrerríos','LOC002',1),('BARRIO021','Escuela Militar','LOC002',1),('BARRIO022','La Castellana','LOC002',1),('BARRIO023','La Patria','LOC002',1),('BARRIO024','Los Andes','LOC002',1),('BARRIO025','Rionegro Urbanización San Martín','LOC002',1),('BARRIO026','Villa Calasanz','LOC002',1),('BARRIO027','Vizcaya','LOC002',1),('BARRIO028','Doce de Octubre','LOC002',1),('BARRIO029','El Labrador','LOC002',1),('BARRIO030','Jorge Eliécer Gaitán','LOC002',1),('BARRIO031','José Joaquín Vargas','LOC002',1),('BARRIO032','La Libertad','LOC002',1),('BARRIO033','Metrópolis','LOC002',1),('BARRIO034','Popular Modelo','LOC002',1),('BARRIO035','Rincón del Salitre','LOC002',1),('BARRIO036','San Fernando','LOC002',1),('BARRIO037','San Fernando Occidental','LOC002',1),('BARRIO038','San Miguel','LOC002',1),('BARRIO039','Simón Bolívar','LOC002',1),('BARRIO040','11 de Noviembre','LOC002',1),('BARRIO041','Alcázares Norte','LOC002',1),('BARRIO042','Baquero','LOC002',1),('BARRIO043','Benjamín Herrera','LOC002',1),('BARRIO044','Chapinero Noroccidental','LOC002',1),('BARRIO045','Colombia','LOC002',1),('BARRIO046','Concepción Norte','LOC002',1),('BARRIO047','Juan XXIII','LOC002',1),('BARRIO048','La Aurora','LOC002',1),('BARRIO049','La Esperanza','LOC002',1),('BARRIO050','La Merced Norte','LOC002',1),('BARRIO051','La Paz','LOC002',1),('BARRIO052','Los Alcázares','LOC002',1),('BARRIO053','Muequetá','LOC002',1),('BARRIO054','Polo Club','LOC002',1),('BARRIO055','Quinta Mutis','LOC002',1),('BARRIO056','San Felipe','LOC002',1),('BARRIO057','Santa Sofía','LOC002',1),('BARRIO058','Siete de Agosto','LOC002',1),('BARRIO059','El Rosario','LOC002',1),('BARRIO060','Jardines Del Apogeo','LOC003',1),('BARRIO061','El Motorista','LOC003',1),('BARRIO062','Industrial','LOC003',1),('BARRIO063','La Ilusión','LOC003',1),('BARRIO064','Nuevo Chile','LOC003',1),('BARRIO065','Olarte','LOC003',1),('BARRIO066','Villas Del Río','LOC003',1),('BARRIO067','Amaruc','LOC003',1),('BARRIO068','Berlin','LOC003',1),('BARRIO069','Berlin De Bosa La Libertad III','LOC003',1),('BARRIO070','Betania','LOC003',1),('BARRIO071','Bosa Nova','LOC003',1),('BARRIO072','Bosa Nova II Sector','LOC003',1),('BARRIO073','Bosalinda (Hildebrando Olarte','LOC003',1),('BARRIO074','Brasil II Sector','LOC003',1),('BARRIO075','Brasil II Segunda Etapa','LOC003',1),('BARRIO076','Brasil Lopez y Piñeros','LOC003',1),('BARRIO077','Brasil Materas Acacias S.Jorge','LOC003',1),('BARRIO078','Brasil Sector Portal y Castillo','LOC003',1),('BARRIO079','Brasilia 2° Sector','LOC003',1),('BARRIO080','Brasilia 3° Sector','LOC003',1),('BARRIO081','Brasilia I Sector','LOC003',1),('BARRIO082','Campo Hermoso','LOC003',1),('BARRIO083','Casa Nueva','LOC003',1),('BARRIO084','Chico Sur','LOC003',1),('BARRIO085','Chiicala','LOC003',1),('BARRIO086','Ciudadela La Libertad II','LOC003',1),('BARRIO087','Danubio','LOC003',1),('BARRIO088','Danubio Azul I','LOC003',1),('BARRIO089','Danubio II','LOC003',1),('BARRIO090','Danubio III','LOC003',1),('BARRIO091','Diamante Sur','LOC003',1),('BARRIO092','Divino Niño','LOC003',1),('BARRIO093','El Bosque De Bosa','LOC003',1),('BARRIO094','El Cauce','LOC003',1),('BARRIO095','El Diamante','LOC003',1),('BARRIO096','El Jazmín Sector El Triángulo','LOC003',1),('BARRIO097','El Libertador','LOC003',1),('BARRIO098','El Libertador II','LOC003',1),('BARRIO099','El Paradero','LOC003',1),('BARRIO100','El Paraíso','LOC003',1),('BARRIO1000','San Carlos','LOC008',1),('BARRIO1001','Villa De La Loma','LOC008',1),('BARRIO1002','Villa De La Loma II Sector Mz. 31 y 32','LOC008',1),('BARRIO1003','Villa De La Torre','LOC008',1),('BARRIO1004','Villa Emilia, Amparo II Sector','LOC008',1),('BARRIO1005','Villa Nelly','LOC008',1),('BARRIO1006','Villa Nelly - Los Alisos','LOC008',1),('BARRIO1007','Vista Hermosa (Portal Patio Bonito)','LOC008',1),('BARRIO1008','Alfonso Lopez Michelsen','LOC008',1),('BARRIO1009','Britalita','LOC008',1),('BARRIO101','El Portal De La Libertad','LOC003',1),('BARRIO1010','Calarca','LOC008',1),('BARRIO1011','Calarca II','LOC008',1),('BARRIO1012','Casa Blanca Sur','LOC008',1),('BARRIO1013','Class','LOC008',1),('BARRIO1014','El Almenar','LOC008',1),('BARRIO1015','El Carmelo','LOC008',1),('BARRIO1016','Gran Britalia','LOC008',1),('BARRIO1017','La Esperanza','LOC008',1),('BARRIO1018','La Maria','LOC008',1),('BARRIO1019','Pastranita Sector','LOC008',1),('BARRIO102','El Portal I y II Sector','LOC003',1),('BARRIO1020','Santa Maria De Kennedy','LOC008',1),('BARRIO1021','Vegas De Santa Ana','LOC008',1),('BARRIO1022','Villa Andrea','LOC008',1),('BARRIO1023','Villa Anita','LOC008',1),('BARRIO1024','Villa Clemencia Sector Villa Grata','LOC008',1),('BARRIO1025','Villa Nelly','LOC008',1),('BARRIO1026','Villa Zarzamora','LOC008',1),('BARRIO1027','Villas De Kennedy','LOC008',1),('BARRIO1028','Altamar','LOC008',1),('BARRIO1029','Avenida Cundinamarca','LOC008',1),('BARRIO103','El Porvenir II Sector','LOC003',1),('BARRIO1030','Barranquillita','LOC008',1),('BARRIO1031','Bellavista','LOC008',1),('BARRIO1032','Campo Hermoso','LOC008',1),('BARRIO1033','Ciudad De Cali','LOC008',1),('BARRIO1034','Ciudad Galan','LOC008',1),('BARRIO1035','Ciudad Granada','LOC008',1),('BARRIO1036','Dindalito','LOC008',1),('BARRIO1037','El Paraiso','LOC008',1),('BARRIO1038','El Patio III Sector','LOC008',1),('BARRIO1039','El Rosario','LOC008',1),('BARRIO104','El Porvenir III','LOC003',1),('BARRIO1040','El Rosario III','LOC008',1),('BARRIO1041','El Saucedal','LOC008',1),('BARRIO1042','El Triunfo','LOC008',1),('BARRIO1043','Horizonte Occidente','LOC008',1),('BARRIO1044','Jazmin Occidental','LOC008',1),('BARRIO1045','La Rivera','LOC008',1),('BARRIO1046','La Rivera II Sector','LOC008',1),('BARRIO1047','Las Acacias','LOC008',1),('BARRIO1048','Las Brisas','LOC008',1),('BARRIO1049','Las Palmeras','LOC008',1),('BARRIO105','El Porvenir Sector Brasil','LOC003',1),('BARRIO1050','Las Palmitas','LOC008',1),('BARRIO1051','Las Vegas','LOC008',1),('BARRIO1052','Los Almendros','LOC008',1),('BARRIO1053','Nueva Esperanza','LOC008',1),('BARRIO1054','Parques Del Tintal (Campo Alegre Londoño)','LOC008',1),('BARRIO1055','Patio Bonito I','LOC008',1),('BARRIO1056','Patio Bonito II Sector','LOC008',1),('BARRIO1057','Puente La Vega','LOC008',1),('BARRIO1058','San Dionisio','LOC008',1),('BARRIO1059','San Marino','LOC008',1),('BARRIO106','El Progreso II Sector','LOC003',1),('BARRIO1060','Santa Monica','LOC008',1),('BARRIO1061','Sector II Altamar','LOC008',1),('BARRIO1062','Sumapaz','LOC008',1),('BARRIO1063','Tayrona','LOC008',1),('BARRIO1064','Tintalito','LOC008',1),('BARRIO1065','Tintalito II','LOC008',1),('BARRIO1066','Tocarema','LOC008',1),('BARRIO1067','Urbanizacion Dindalito I Etapa','LOC008',1),('BARRIO1068','Villa Alexandra','LOC008',1),('BARRIO1069','Villa Andres','LOC008',1),('BARRIO107','El Recuerdo 4A, 5, 6, 7','LOC003',1),('BARRIO1070','Villa Hermosa','LOC008',1),('BARRIO1071','Villa Mendoza','LOC008',1),('BARRIO1072','Osorio XI','LOC008',1),('BARRIO1073','Osorio XII','LOC008',1),('BARRIO1074','Alsacia','LOC008',1),('BARRIO1075','Urbanizacion Castilla Reservado','LOC008',1),('BARRIO1076','Urbanizacion Catania','LOC008',1),('BARRIO1077','Urbanizacion Pio XII','LOC008',1),('BARRIO1078','Valladolid','LOC008',1),('BARRIO1079','Villa Alsacia','LOC008',1),('BARRIO108','El Recuerdo II','LOC003',1),('BARRIO1080','Villa Castilla','LOC008',1),('BARRIO1081','Villa Galante','LOC008',1),('BARRIO1082','Villa Liliana','LOC008',1),('BARRIO1083','Villa Mariana','LOC008',1),('BARRIO1084','Vision De Colombia','LOC008',1),('BARRIO1085','Abraham Lincoln','LOC008',1),('BARRIO1086','Agrup. Francisco Jose De Caldas.','LOC008',1),('BARRIO1087','Agrupacion De Vivienda El Paraiso','LOC008',1),('BARRIO1088','Casa Blanca I Etapa','LOC008',1),('BARRIO1089','Casa Blanca II Etapa','LOC008',1),('BARRIO109','El Recuerdo San Bernardino','LOC003',1),('BARRIO1090','Centro Civico Ciudad Kennedy','LOC008',1),('BARRIO1091','Ciudad Kennedy Central','LOC008',1),('BARRIO1092','Ciudad Kennedy Norte','LOC008',1),('BARRIO1093','Ciudad Kennedy Occidental','LOC008',1),('BARRIO1094','Ciudad Kennedy Oriental','LOC008',1),('BARRIO1095','Ciudad Kennedy Super Mz. 10','LOC008',1),('BARRIO1096','Ciudad Kennedy Super Mz. 13','LOC008',1),('BARRIO1097','Ciudad Kennedy Sur','LOC008',1),('BARRIO1098','Conjunto Residencia Manuel Mejia','LOC008',1),('BARRIO1099','El Descanso','LOC008',1),('BARRIO110','El Rincón De Bosa','LOC003',1),('BARRIO1100','Kennedy Norte Super Mz. 11','LOC008',1),('BARRIO1101','Kennedy Occidental Mz. 14','LOC008',1),('BARRIO1102','Kennedy Occidental Mz. 15','LOC008',1),('BARRIO1103','Kennedy Oriental Mz. 7','LOC008',1),('BARRIO1104','Kennedy Oriental Super Mz. 3','LOC008',1),('BARRIO1105','Kennedy Oriental Super Mz. 6','LOC008',1),('BARRIO1106','Kennedy Oriental Super Mz. 2','LOC008',1),('BARRIO1107','Kennedy Oriental Super Mz. 5','LOC008',1),('BARRIO1108','Kennedy Supermanzana I','LOC008',1),('BARRIO1109','La Giralda','LOC008',1),('BARRIO111','El Rodeo','LOC003',1),('BARRIO1110','La Giralda II','LOC008',1),('BARRIO1111','Miraflores Kennedy','LOC008',1),('BARRIO1112','Multifamiliar Techo','LOC008',1),('BARRIO1113','Nuevo Kennedy','LOC008',1),('BARRIO1114','Nvo. Kennedy El Descanso','LOC008',1),('BARRIO1115','Onasis','LOC008',1),('BARRIO1116','Pastrana','LOC008',1),('BARRIO1117','Supermanzana 16','LOC008',1),('BARRIO1118','Supermanzana 9B','LOC008',1),('BARRIO1119','Techo','LOC008',1),('BARRIO112','El Rubí','LOC003',1),('BARRIO1120','Unidad Residencial Ayacucho 2 S.Mz','LOC008',1),('BARRIO1121','Urb. Kennedy Super Mz.8','LOC008',1),('BARRIO1122','Urb. Mandalay Etapa C Zona 73','LOC008',1),('BARRIO1123','Urbanizacion Arbolete Casablanca','LOC008',1),('BARRIO1124','Urbanizacion Banderas','LOC008',1),('BARRIO1125','Urbanizacion Experimental Kennedy','LOC008',1),('BARRIO1126','Urbanizacion Sinai','LOC008',1),('BARRIO1127','Acip','LOC008',1),('BARRIO1128','Alameda De Timiza','LOC008',1),('BARRIO1129','Alfonso Montaña','LOC008',1),('BARRIO113','El Sauce','LOC003',1),('BARRIO1130','Berlin','LOC008',1),('BARRIO1131','Boita','LOC008',1),('BARRIO1132','Boita I Sector','LOC008',1),('BARRIO1133','Boita II Sector','LOC008',1),('BARRIO1134','Casa Loma','LOC008',1),('BARRIO1135','Catalina','LOC008',1),('BARRIO1136','Catalina II','LOC008',1),('BARRIO1137','El Comité','LOC008',1),('BARRIO1138','El Jordan','LOC008',1),('BARRIO1139','El Jordan II Y III','LOC008',1),('BARRIO114','Escocia IX','LOC003',1),('BARRIO1140','El Palenque','LOC008',1),('BARRIO1141','El Porvenir II Sector','LOC008',1),('BARRIO1142','El Porvenir Mz. A','LOC008',1),('BARRIO1143','El Rubi','LOC008',1),('BARRIO1144','Jacqueline','LOC008',1),('BARRIO1145','Juan Pablo I','LOC008',1),('BARRIO1146','La Cecilia','LOC008',1),('BARRIO1147','La Unidad','LOC008',1),('BARRIO1148','Lago Timiza I Y II Etapa','LOC008',1),('BARRIO1149','Las Luces','LOC008',1),('BARRIO115','Escocia V','LOC003',1),('BARRIO1150','Morabia II','LOC008',1),('BARRIO1151','Nueva Timiza','LOC008',1),('BARRIO1152','Nuevo Timiza','LOC008',1),('BARRIO1153','Pastranita II Sector','LOC008',1),('BARRIO1154','Perpetuo Socorro','LOC008',1),('BARRIO1155','Perpetuo Socorro II','LOC008',1),('BARRIO1156','Prados De Kennedy','LOC008',1),('BARRIO1157','Renania Urapanes','LOC008',1),('BARRIO1158','Roma','LOC008',1),('BARRIO1159','Roma II (Urb. Bertha Hernandez De Ospina)','LOC008',1),('BARRIO116','Escocia VI Sectores I, II, III','LOC003',1),('BARRIO1160','Sagrado Corazon','LOC008',1),('BARRIO1161','San Martin De Porres','LOC008',1),('BARRIO1162','Santa Catalina','LOC008',1),('BARRIO1163','Timiza','LOC008',1),('BARRIO1164','Tonoli','LOC008',1),('BARRIO1165','Tundama','LOC008',1),('BARRIO1166','Urb. Bertha Hernandez De Ospina','LOC008',1),('BARRIO1167','Urb. Catalina','LOC008',1),('BARRIO1168','Urbanizacion El Parque','LOC008',1),('BARRIO1169','Urbanizacion Santa Luisa','LOC008',1),('BARRIO117','Escocia VII','LOC003',1),('BARRIO1170','Vasconia II','LOC008',1),('BARRIO1171','Villa De Los Sauces','LOC008',1),('BARRIO1172','Villa Rica','LOC008',1),('BARRIO1173','Aticos De Las Americas','LOC008',1),('BARRIO1174','Cooperativa De Suboficiales','LOC008',1),('BARRIO1175','El Condado De La Paz','LOC008',1),('BARRIO1176','Los Pinos De Marsella','LOC008',1),('BARRIO1177','Lusitania','LOC008',1),('BARRIO1178','Marsella','LOC008',1),('BARRIO1179','Marsella Sector Norte I Y II Etapa','LOC008',1),('BARRIO118','Finca La Esperanza','LOC003',1),('BARRIO1180','Multifamiliares La Paz El Ferrol','LOC008',1),('BARRIO1181','Nuestra Señora De La Paz','LOC008',1),('BARRIO1182','San Jose Occidental','LOC008',1),('BARRIO1183','Unidad Oviedo','LOC008',1),('BARRIO1184','Urbanización Bavaria','LOC008',1),('BARRIO1185','Nueva Santa Fe De Bogota','LOC009',1),('BARRIO1186','Belen','LOC009',1),('BARRIO1187','Candelaria','LOC009',1),('BARRIO1188','Centro Administrativo','LOC009',1),('BARRIO1189','La Catedral','LOC009',1),('BARRIO119','Holanda','LOC003',1),('BARRIO1190','La Concordia','LOC009',1),('BARRIO1191','Las Aguas','LOC009',1),('BARRIO1192','Santa Barbara','LOC009',1),('BARRIO1193','Eduardo Santos','LOC010',1),('BARRIO1194','El Progreso','LOC010',1),('BARRIO1195','El Vergel','LOC010',1),('BARRIO1196','Santa Isabel','LOC010',1),('BARRIO1197','Veraguas','LOC010',1),('BARRIO1198','Colseguros','LOC010',1),('BARRIO1199','El Liston','LOC010',1),('BARRIO120','Holanda I Sector','LOC003',1),('BARRIO1200','Florida','LOC010',1),('BARRIO1201','La Estanzuela','LOC010',1),('BARRIO1202','La Favorita','LOC010',1),('BARRIO1203','La Pepita','LOC010',1),('BARRIO1204','La Sabana','LOC010',1),('BARRIO1205','Paloquemao','LOC010',1),('BARRIO1206','Panamericano','LOC010',1),('BARRIO1207','Ricaurte','LOC010',1),('BARRIO1208','Samper Mendoza','LOC010',1),('BARRIO1209','San Fason','LOC010',1),('BARRIO121','Holanda II Sector','LOC003',1),('BARRIO1210','San Victorino','LOC010',1),('BARRIO1211','Santa Fe','LOC010',1),('BARRIO1212','Usatama','LOC010',1),('BARRIO1213','Voto Nacional','LOC010',1),('BARRIO1214','La Guaca','LOC011',1),('BARRIO1215','Bochica','LOC011',1),('BARRIO1216','Carabelas','LOC011',1),('BARRIO1217','Ciudad Montes','LOC011',1),('BARRIO1218','El Sol','LOC011',1),('BARRIO1219','Jazmín','LOC011',1),('BARRIO122','Holanda III Sector','LOC003',1),('BARRIO1220','Jorge Gaitán Cortés','LOC011',1),('BARRIO1221','La Asunción','LOC011',1),('BARRIO1222','La Camelia','LOC011',1),('BARRIO1223','Los Comuneros','LOC011',1),('BARRIO1224','Ponderosa','LOC011',1),('BARRIO1225','Primavera','LOC011',1),('BARRIO1226','Remanso','LOC011',1),('BARRIO1227','San Eusebio','LOC011',1),('BARRIO1228','Santa Matilde','LOC011',1),('BARRIO1229','Tibana','LOC011',1),('BARRIO123','Holanda Sector Caminito','LOC003',1),('BARRIO1230','Torremolinos','LOC011',1),('BARRIO1231','Villa Inés','LOC011',1),('BARRIO1232','Alcalá','LOC011',1),('BARRIO1233','Alquería','LOC011',1),('BARRIO1234','Autopista Muzú','LOC011',1),('BARRIO1235','La Coruña','LOC011',1),('BARRIO1236','Los Sauces','LOC011',1),('BARRIO1237','Muzú','LOC011',1),('BARRIO1238','Ospina Pérez','LOC011',1),('BARRIO1239','Santa Rita','LOC011',1),('BARRIO124','Hortelanos De Escocia','LOC003',1),('BARRIO1240','Tejar','LOC011',1),('BARRIO1241','Villa Del Rosario','LOC011',1),('BARRIO1242','Villa Sonia','LOC011',1),('BARRIO1243','Barcelona','LOC011',1),('BARRIO1244','Brisas Del Galán','LOC011',1),('BARRIO1245','Brasilia','LOC011',1),('BARRIO1246','Camelia Sur','LOC011',1),('BARRIO1247','Colón','LOC011',1),('BARRIO1248','Galan','LOC011',1),('BARRIO1249','La Pradera','LOC011',1),('BARRIO125','Jorge Uribe Botero','LOC003',1),('BARRIO1250','La Trinidad','LOC011',1),('BARRIO1251','El Arpay La Lira','LOC011',1),('BARRIO1252','Milenta','LOC011',1),('BARRIO1253','San Francisco','LOC011',1),('BARRIO1254','San Gabriel','LOC011',1),('BARRIO1255','San Rafael','LOC011',1),('BARRIO1256','San Rafael Industrial','LOC011',1),('BARRIO1257','Cundinamarca','LOC011',1),('BARRIO1258','El Ejido','LOC011',1),('BARRIO1259','Gorgonzola','LOC011',1),('BARRIO126','La Concepción','LOC003',1),('BARRIO1260','Industrial Centenario','LOC011',1),('BARRIO1261','Batallón Caldas','LOC011',1),('BARRIO1262','Centro Industrial','LOC011',1),('BARRIO1263','Ortezal','LOC011',1),('BARRIO1264','Puente Aranda','LOC011',1),('BARRIO1265','Salazar Gómez','LOC011',1),('BARRIO1266','Gustavo Restrepo','LOC012',1),('BARRIO1267','Hospital San Carlos','LOC012',1),('BARRIO1268','San José Sur','LOC012',1),('BARRIO1269','San Luis','LOC012',1),('BARRIO127','La Concepción II Sector','LOC003',1),('BARRIO1270','Sociego Sur','LOC012',1),('BARRIO1271','Bravo Páez','LOC012',1),('BARRIO1272','Centenario','LOC012',1),('BARRIO1273','Claret','LOC012',1),('BARRIO1274','Inglés','LOC012',1),('BARRIO1275','Libertador','LOC012',1),('BARRIO1276','Murillo Toro','LOC012',1),('BARRIO1277','Olaya','LOC012',1),('BARRIO1278','Quiroga','LOC012',1),('BARRIO1279','Quiroga Central','LOC012',1),('BARRIO128','La Dulcinea','LOC003',1),('BARRIO1280','Quiroga Sur','LOC012',1),('BARRIO1281','Santa Lucia','LOC012',1),('BARRIO1282','Santiago Pérez','LOC012',1),('BARRIO1283','Villa Mayor','LOC012',1),('BARRIO1284','Antonio Morales Galavis','LOC012',1),('BARRIO1285','Arboleda Sur','LOC012',1),('BARRIO1286','Callejón Santa Barbara','LOC012',1),('BARRIO1287','Cerros De Oriente','LOC012',1),('BARRIO1288','Danubio Del Sur','LOC012',1),('BARRIO1289','El Consuelo','LOC012',1),('BARRIO129','La Esmeralda','LOC003',1),('BARRIO1290','El Mirador Sur I Y II','LOC012',1),('BARRIO1291','El Pensil','LOC012',1),('BARRIO1292','El Playón','LOC012',1),('BARRIO1293','El Puerto La Loma De San Carlos','LOC012',1),('BARRIO1294','El Rosal','LOC012',1),('BARRIO1295','El Socorro','LOC012',1),('BARRIO1296','Govaroba','LOC012',1),('BARRIO1297','Govaroba II','LOC012',1),('BARRIO1298','Guiparma','LOC012',1),('BARRIO1299','La Esperanza','LOC012',1),('BARRIO130','La Esperanza I','LOC003',1),('BARRIO1300','La Merced Sur','LOC012',1),('BARRIO1301','La Merced Sur San Ignacio','LOC012',1),('BARRIO1302','La Picota','LOC012',1),('BARRIO1303','La Playa','LOC012',1),('BARRIO1304','La Providencia Media','LOC012',1),('BARRIO1305','Los Chircales','LOC012',1),('BARRIO1306','Los Molinos','LOC012',1),('BARRIO1307','Marco Fidel Suarez','LOC012',1),('BARRIO1308','Marruecos','LOC012',1),('BARRIO1309','Mirador De Marruecos','LOC012',1),('BARRIO131','La Esperanza II Sector','LOC003',1),('BARRIO1310','Mirador Los Molinos II Sector','LOC012',1),('BARRIO1311','Molinos Del Sur','LOC012',1),('BARRIO1312','Nuevo Pensilvania Sur','LOC012',1),('BARRIO1313','Playón La Playita III','LOC012',1),('BARRIO1314','Pradera Sur','LOC012',1),('BARRIO1315','Príncipe De Bochica','LOC012',1),('BARRIO1316','Puente De San Bernardo','LOC012',1),('BARRIO1317','Puerto Rico','LOC012',1),('BARRIO1318','Socorro III Sector','LOC012',1),('BARRIO1319','Villa Del Sol','LOC012',1),('BARRIO132','La Estanzuela','LOC003',1),('BARRIO1320','Villa Gladys','LOC012',1),('BARRIO1321','Villa Morales','LOC012',1),('BARRIO1322','Villas Del Recuerdo','LOC012',1),('BARRIO1323','Antonio Morales II','LOC012',1),('BARRIO1324','Buenos Aires La Esp Parc La Fisc','LOC012',1),('BARRIO1325','Diana Turbay','LOC012',1),('BARRIO1326','Diana Turbay Arrayanes','LOC012',1),('BARRIO1327','Diana Turbay Cultivos','LOC012',1),('BARRIO1328','El Bosque De Los Molinos (San Justin)','LOC012',1),('BARRIO1329','El Portal','LOC012',1),('BARRIO133','La Estanzuela II','LOC003',1),('BARRIO1330','El Portal II Sector','LOC012',1),('BARRIO1331','La Esperanza Alta','LOC012',1),('BARRIO1332','La Marquesa','LOC012',1),('BARRIO1333','La Paz','LOC012',1),('BARRIO1334','La Paz (El Cebadal)','LOC012',1),('BARRIO1335','La Picota Oriental','LOC012',1),('BARRIO1336','La Reconquista','LOC012',1),('BARRIO1337','La Reconquista (Villa Esther)','LOC012',1),('BARRIO1338','Los Arrayanes II','LOC012',1),('BARRIO1339','Los Puentes','LOC012',1),('BARRIO134','La Florida IV Sector','LOC003',1),('BARRIO1340','Palermo Sur','LOC012',1),('BARRIO1341','Palermo Sur - Brisas','LOC012',1),('BARRIO1342','Palermo Sur (El Triángulo)','LOC012',1),('BARRIO1343','Palermo Sur Los Arrayanes','LOC012',1),('BARRIO1344','Palermo Sur Oswaldo Gomez','LOC012',1),('BARRIO1345','Palermo Sur San Marcos','LOC012',1),('BARRIO1346','Palermo Sur Sana Fonseca','LOC012',1),('BARRIO1347','San Agustin','LOC012',1),('BARRIO1348','San Agustin II Sector','LOC012',1),('BARRIO1349','Serrania - Sector Cultivos','LOC012',1),('BARRIO135','La Fontana De Bosa La Libertad','LOC003',1),('BARRIO1351','Altos Del Zipa','LOC013',1),('BARRIO1352','Amapolas','LOC013',1),('BARRIO1353','Amapolas II','LOC013',1),('BARRIO1354','Balcón De La Castaña','LOC013',1),('BARRIO1355','Bella Vista Sector Lucero','LOC013',1),('BARRIO1356','Bella Vista Parte Baja','LOC013',1),('BARRIO1357','Bellavista Sur','LOC013',1),('BARRIO1358','Bosque Los Alpes','LOC013',1),('BARRIO1359','Buenavista Suroriental','LOC013',1),('BARRIO136','La Fontana I y II','LOC003',1),('BARRIO1360','Camino Viejo San Cristobal','LOC013',1),('BARRIO1361','Cerros De San Vicente','LOC013',1),('BARRIO1362','Ciudad De Londres','LOC013',1),('BARRIO1363','El Nogal','LOC013',1),('BARRIO1364','El Balcón De La Castaña','LOC013',1),('BARRIO1365','El Futuro','LOC013',1),('BARRIO1366','El Ramajal','LOC013',1),('BARRIO1367','El Uval (San Pedro)','LOC013',1),('BARRIO1368','Gran Colombia (Molinos De Oriente)','LOC013',1),('BARRIO1369','Horacio Orjuela','LOC013',1),('BARRIO137','La Independencia','LOC003',1),('BARRIO1370','La Castaña','LOC013',1),('BARRIO1371','La Cecilia','LOC013',1),('BARRIO1372','La Gran Colombia','LOC013',1),('BARRIO1373','La Herradura','LOC013',1),('BARRIO1374','La Joyita Centro (Bello Horizonte)','LOC013',1),('BARRIO1375','La Playa','LOC013',1),('BARRIO1376','La Roca','LOC013',1),('BARRIO1377','La Sagrada Familia','LOC013',1),('BARRIO1378','Las Acacias','LOC013',1),('BARRIO1379','Las Mercedes','LOC013',1),('BARRIO138','La Independencia II Sector','LOC003',1),('BARRIO1380','Laureles Sur Oriental II Sector','LOC013',1),('BARRIO1381','Los Andes','LOC013',1),('BARRIO1382','Los Alpes Futuro','LOC013',1),('BARRIO1383','Los Arrayanes Sector Santa Ines','LOC013',1),('BARRIO1384','Los Laureles Sur Oriental I Sec.','LOC013',1),('BARRIO1385','Montes De Los Alpes','LOC013',1),('BARRIO1386','Manantial','LOC013',1),('BARRIO1387','Manila','LOC013',1),('BARRIO1388','Miraflores','LOC013',1),('BARRIO1389','Molinos De Oriente','LOC013',1),('BARRIO139','La Libertad','LOC003',1),('BARRIO1390','Montecarlo','LOC013',1),('BARRIO1391','Nueva España','LOC013',1),('BARRIO1392','Nueva España Parte Alta','LOC013',1),('BARRIO1393','Ramajal','LOC013',1),('BARRIO1394','Rincón De La Victoria B/Vista','LOC013',1),('BARRIO1395','Sagrada Familia','LOC013',1),('BARRIO1396','San Blas','LOC013',1),('BARRIO1397','San Blas (Parcelas)','LOC013',1),('BARRIO1398','San Blas II Sector','LOC013',1),('BARRIO1399','San Bartolo Alto','LOC013',1),('BARRIO140','La Libertad II','LOC003',1),('BARRIO1400','San Cristobal Viejo','LOC013',1),('BARRIO1401','San Pedro','LOC013',1),('BARRIO1402','San Vicente','LOC013',1),('BARRIO1403','San Vicente Alto','LOC013',1),('BARRIO1404','San Vicente Bajo','LOC013',1),('BARRIO1405','San Vicente Sur Oriente','LOC013',1),('BARRIO1406','Santa Ines','LOC013',1),('BARRIO1407','Santa Ines Sur','LOC013',1),('BARRIO1408','Terrazas De Oriente','LOC013',1),('BARRIO1409','Triangulo Alto','LOC013',1),('BARRIO141','La Libertad III','LOC003',1),('BARRIO1410','Triangulo Bajo','LOC013',1),('BARRIO1411','Vereda Altos De San Blas','LOC013',1),('BARRIO1412','Vitelma','LOC013',1),('BARRIO1413','Golconda','LOC013',1),('BARRIO1414','Primero De Mayo','LOC013',1),('BARRIO1415','Buenos Aires','LOC013',1),('BARRIO1416','Calvo Sur','LOC013',1),('BARRIO1417','Camino Viejo De San Cristobal','LOC013',1),('BARRIO1418','La María','LOC013',1),('BARRIO1419','Las Brisas','LOC013',1),('BARRIO142','La Libertad IV','LOC003',1),('BARRIO1420','Los Dos Leones','LOC013',1),('BARRIO1421','Modelo Sur','LOC013',1),('BARRIO1422','Nariño Sur','LOC013',1),('BARRIO1423','Quinta Ramos','LOC013',1),('BARRIO1424','Rep. De Venezuela','LOC013',1),('BARRIO1425','San Cristobal Sur','LOC013',1),('BARRIO1426','San Javier','LOC013',1),('BARRIO1427','Santa Ana','LOC013',1),('BARRIO1428','Santa Ana Sur','LOC013',1),('BARRIO1429','Sosiego','LOC013',1),('BARRIO143','La Libertad Sector Magnolia','LOC003',1),('BARRIO1430','Velódromo','LOC013',1),('BARRIO1431','Villa Albania','LOC013',1),('BARRIO1432','Villa Javier','LOC013',1),('BARRIO1433','Atenas','LOC013',1),('BARRIO1434','20 De Julio','LOC013',1),('BARRIO1435','Atenas I','LOC013',1),('BARRIO1436','Ayacucho','LOC013',1),('BARRIO1437','Barcelona','LOC013',1),('BARRIO1438','Barcelona Sur','LOC013',1),('BARRIO1439','Barcelona Sur Oriental','LOC013',1),('BARRIO144','La Magnolia II','LOC003',1),('BARRIO1440','Bello Horizonte','LOC013',1),('BARRIO1441','Bello Horizonte III Sector','LOC013',1),('BARRIO1442','Córdoba','LOC013',1),('BARRIO1443','El Angulo','LOC013',1),('BARRIO1444','El Encanto','LOC013',1),('BARRIO1445','Granada Sur','LOC013',1),('BARRIO1446','Granada Sur III Sector','LOC013',1),('BARRIO1447','La Joyita','LOC013',1),('BARRIO1448','La Serafina','LOC013',1),('BARRIO1449','Las Lomas','LOC013',1),('BARRIO145','La Maria','LOC003',1),('BARRIO1450','Managua','LOC013',1),('BARRIO1451','Montebello','LOC013',1),('BARRIO1452','San Isidro','LOC013',1),('BARRIO1453','San Isidro I Y II','LOC013',1),('BARRIO1454','San Isidro Sur','LOC013',1),('BARRIO1455','San Luis','LOC013',1),('BARRIO1456','Sur América','LOC013',1),('BARRIO1457','Villa De Los Alpes','LOC013',1),('BARRIO1458','Villa De Los Alpes I','LOC013',1),('BARRIO1459','Villa Nataly 20 De Julio','LOC013',1),('BARRIO146','La Palma','LOC003',1),('BARRIO1460','Altamira','LOC013',1),('BARRIO1461','Altamira Chiquita','LOC013',1),('BARRIO1462','Altos Del Poblado','LOC013',1),('BARRIO1463','Altos Del Zuque','LOC013',1),('BARRIO1464','Bellavista Parte Alta','LOC013',1),('BARRIO1465','Bellavista Sur Oriental','LOC013',1),('BARRIO1466','Buenos Aires','LOC013',1),('BARRIO1467','Fontidueño Santa Rosa','LOC013',1),('BARRIO1468','El Quindio','LOC013',1),('BARRIO1469','El Recodo-Republica De Canada','LOC013',1),('BARRIO147','La Paz','LOC003',1),('BARRIO1470','El Rodeo','LOC013',1),('BARRIO1471','La Colmena','LOC013',1),('BARRIO1472','La Gloria','LOC013',1),('BARRIO1473','La Gloria Baja','LOC013',1),('BARRIO1474','La Gloria Mz 11','LOC013',1),('BARRIO1475','La Gloria Occidental','LOC013',1),('BARRIO1476','La Gloria Oriental','LOC013',1),('BARRIO1477','La Gloria San Miguel','LOC013',1),('BARRIO1478','La Grovana','LOC013',1),('BARRIO1479','La Victoria','LOC013',1),('BARRIO148','La Paz II Sector','LOC003',1),('BARRIO1480','La Victoria II Sector','LOC013',1),('BARRIO1481','La Victoria III Sector','LOC013',1),('BARRIO1482','Las Gaviotas','LOC013',1),('BARRIO1483','Las Guacamayas','LOC013',1),('BARRIO1484','Las Guacamayas I, II Y III','LOC013',1),('BARRIO1485','Las Lajas','LOC013',1),('BARRIO1486','Los Puentes','LOC013',1),('BARRIO1487','Malvinas','LOC013',1),('BARRIO1488','Miraflores','LOC013',1),('BARRIO1489','Moralva','LOC013',1),('BARRIO149','La Paz III','LOC003',1),('BARRIO1490','Panorama (Antes Altamira)','LOC013',1),('BARRIO1491','Paseito III','LOC013',1),('BARRIO1492','Puente Colorado','LOC013',1),('BARRIO1493','Quindio','LOC013',1),('BARRIO1494','Quindio I Y II','LOC013',1),('BARRIO1495','Quindio II','LOC013',1),('BARRIO1496','San Jose','LOC013',1),('BARRIO1497','San Jose Oriental','LOC013',1),('BARRIO1498','San Jose Sur Oriental','LOC013',1),('BARRIO1499','San Martin Cordobaty II','LOC013',1),('BARRIO150','La Paz San Ignacio Las Vegas','LOC003',1),('BARRIO1500','San Martin Sur','LOC013',1),('BARRIO1501','Antioquia','LOC013',1),('BARRIO1502','Canadá La Guira','LOC013',1),('BARRIO1503','Canadá La Guira II Sector','LOC013',1),('BARRIO1504','Canadá San Luis','LOC013',1),('BARRIO1505','Chiguaza','LOC013',1),('BARRIO1506','Ciudad De Londres','LOC013',1),('BARRIO1507','El Paraíso','LOC013',1),('BARRIO1508','El Pinar O Rep. Del Canadá II S.','LOC013',1),('BARRIO1509','El Triunfo','LOC013',1),('BARRIO151','La Paz San Ignacio Sec La Esperanza','LOC003',1),('BARRIO1510','Juan Rey (La Paz)','LOC013',1),('BARRIO1511','La Belleza','LOC013',1),('BARRIO1512','La Nueva Gloria','LOC013',1),('BARRIO1513','La Nueva Gloria II Sector','LOC013',1),('BARRIO1514','La Península','LOC013',1),('BARRIO1515','La Sierra','LOC013',1),('BARRIO1516','Las Gaviotas*','LOC013',1),('BARRIO1517','Los Libertadores','LOC013',1),('BARRIO1518','Los Libertadores S. El Tesoro','LOC013',1),('BARRIO1519','Los Libertadores S. La Colina','LOC013',1),('BARRIO152','La Portada','LOC003',1),('BARRIO1520','Los Libertadores S. San Ignacio','LOC013',1),('BARRIO1521','Los Libertadores S. San Isidro','LOC013',1),('BARRIO1522','Los Libertadores S. San José','LOC013',1),('BARRIO1523','Los Libertadores S. San Luis','LOC013',1),('BARRIO1524','Los Libertadores S. San Miguel','LOC013',1),('BARRIO1525','Los Libertadores. Bque Diamant. Triangulo','LOC013',1),('BARRIO1526','Los Pinares','LOC013',1),('BARRIO1527','Los Pinos','LOC013',1),('BARRIO1528','Los Puentes','LOC013',1),('BARRIO1529','Nueva Delly','LOC013',1),('BARRIO153','La Portada II','LOC003',1),('BARRIO1530','Nueva Gloria','LOC013',1),('BARRIO1531','Nueva Roma','LOC013',1),('BARRIO1532','Nuevas Malvinas O El Triunfo','LOC013',1),('BARRIO1533','Republica Del Canada','LOC013',1),('BARRIO1534','Republica Del Canada-El Pinar','LOC013',1),('BARRIO1535','San Jacinto','LOC013',1),('BARRIO1536','La Merced','LOC014',1),('BARRIO1537','Parque Central Bavaria','LOC014',1),('BARRIO1538','Sagrado Corazon','LOC014',1),('BARRIO1539','San Diego','LOC014',1),('BARRIO154','La Portada III Sector','LOC003',1),('BARRIO1540','San Martin','LOC014',1),('BARRIO1541','Torres Del Parque','LOC014',1),('BARRIO1542','Bosque Izquierdo','LOC014',1),('BARRIO1543','Germania','LOC014',1),('BARRIO1544','La Macarena','LOC014',1),('BARRIO1545','La Paz Centro','LOC014',1),('BARRIO1546','La Perseverancia','LOC014',1),('BARRIO1547','La Alameda','LOC014',1),('BARRIO1548','La Capuchina','LOC014',1),('BARRIO1549','La Veracruz','LOC014',1),('BARRIO155','La Portadita','LOC003',1),('BARRIO1550','Las Nieves','LOC014',1),('BARRIO1551','Santa Ines','LOC014',1),('BARRIO1552','Las Cruces','LOC014',1),('BARRIO1553','San Bernardo','LOC014',1),('BARRIO1554','Atanasio Girardot','LOC014',1),('BARRIO1555','Cartagena','LOC014',1),('BARRIO1556','Egipto','LOC014',1),('BARRIO1557','Egipto Alto (J.C. Turbay)','LOC014',1),('BARRIO1558','El Balcon','LOC014',1),('BARRIO1559','El Consuelo','LOC014',1),('BARRIO156','La Veguita','LOC003',1),('BARRIO1560','El Dorado','LOC014',1),('BARRIO1561','El Guavio','LOC014',1),('BARRIO1562','El Mirador','LOC014',1),('BARRIO1563','El Rocio','LOC014',1),('BARRIO1564','El Triunfo','LOC014',1),('BARRIO1565','Fabrica De Loza','LOC014',1),('BARRIO1566','Gran Colombia','LOC014',1),('BARRIO1567','La Peña','LOC014',1),('BARRIO1568','Los Laches','LOC014',1),('BARRIO1569','Lourdes','LOC014',1),('BARRIO157','La Veguita II','LOC003',1),('BARRIO1570','Ramirez','LOC014',1),('BARRIO1571','San Dionisio','LOC014',1),('BARRIO1572','Santa Rosa De Lima','LOC014',1),('BARRIO1573','Vitelma','LOC014',1),('BARRIO1574','La Academia','LOC015',1),('BARRIO1575','Guaymaral','LOC015',1),('BARRIO1576','Conejera','LOC015',1),('BARRIO1577','Gibraltar','LOC015',1),('BARRIO1578','Guicani','LOC015',1),('BARRIO1579','Mirandela','LOC015',1),('BARRIO158','La Veguita IV Sector','LOC003',1),('BARRIO1580','Nueva Zelandia','LOC015',1),('BARRIO1581','Oikos','LOC015',1),('BARRIO1582','San Felipe','LOC015',1),('BARRIO1583','San Jose De Bavaria','LOC015',1),('BARRIO1584','Santa Catalina','LOC015',1),('BARRIO1585','Tejares Del Norte','LOC015',1),('BARRIO1586','Villa Nova','LOC015',1),('BARRIO1587','Villa Del Prado','LOC015',1),('BARRIO1588','Villa Lucy','LOC015',1),('BARRIO1589','Britalia','LOC015',1),('BARRIO159','Las Margaritas III','LOC003',1),('BARRIO1590','Britalia San Diego','LOC015',1),('BARRIO1591','Calima Norte','LOC015',1),('BARRIO1592','Cantagallo','LOC015',1),('BARRIO1593','Cantalejo','LOC015',1),('BARRIO1594','El Paraiso De Los 12 Apostoles','LOC015',1),('BARRIO1595','Gilmar','LOC015',1),('BARRIO1596','Granada Norte','LOC015',1),('BARRIO1597','Granjas De Namur','LOC015',1),('BARRIO1598','La Chocita','LOC015',1),('BARRIO1599','Los Eliseos','LOC015',1),('BARRIO160','Las Margaritas Sect I y II','LOC003',1),('BARRIO1600','Puyao De Oro','LOC015',1),('BARRIO1601','Portales Del Norte','LOC015',1),('BARRIO1602','San Ciprano','LOC015',1),('BARRIO1603','Villa Delia','LOC015',1),('BARRIO1604','Villa Delia-Britalia Norte','LOC015',1),('BARRIO1605','Vista Bella','LOC015',1),('BARRIO1606','Alcalá','LOC015',1),('BARRIO1607','Atabanza','LOC015',1),('BARRIO1608','Bernal Y Forero','LOC015',1),('BARRIO1609','Cacicgua','LOC015',1),('BARRIO161','Las Vegas','LOC003',1),('BARRIO1610','Canódromo','LOC015',1),('BARRIO1611','La Sultana','LOC015',1),('BARRIO1612','Libertadores','LOC015',1),('BARRIO1613','Los Prados De La Sultana','LOC015',1),('BARRIO1614','Madeira','LOC015',1),('BARRIO1615','Manuela Arluz','LOC015',1),('BARRIO1616','Mazuren','LOC015',1),('BARRIO1617','Niza Ix','LOC015',1),('BARRIO1618','Prado Pinzón','LOC015',1),('BARRIO1619','Prado Sur','LOC015',1),('BARRIO162','Los Heroes','LOC003',1),('BARRIO1620','Prado Veraniego','LOC015',1),('BARRIO1621','Prado Veraniego Norte','LOC015',1),('BARRIO1622','Prado Veraniego Sur','LOC015',1),('BARRIO1623','San Jose De Spring','LOC015',1),('BARRIO1624','San Jose Del Prado','LOC015',1),('BARRIO1625','Santa Helena','LOC015',1),('BARRIO1626','Tarragona','LOC015',1),('BARRIO1627','Tierra Linda','LOC015',1),('BARRIO1628','Victoria Norte','LOC015',1),('BARRIO1629','Villa Morena','LOC015',1),('BARRIO163','Los Ocales','LOC003',1),('BARRIO1630','Alhambra','LOC015',1),('BARRIO1631','Batan','LOC015',1),('BARRIO1632','El Recreo De Los Frailes','LOC015',1),('BARRIO1633','Estoril','LOC015',1),('BARRIO1634','Ilarco','LOC015',1),('BARRIO1635','Malibú','LOC015',1),('BARRIO1636','Monaco','LOC015',1),('BARRIO1637','Pasadena','LOC015',1),('BARRIO1638','Puente Largo','LOC015',1),('BARRIO1639','Atenas','LOC015',1),('BARRIO164','Los Sauces','LOC003',1),('BARRIO1640','Calatayud','LOC015',1),('BARRIO1641','Prados Del Salitre','LOC015',1),('BARRIO1642','Rincón De Santa Ines','LOC015',1),('BARRIO1643','San Francisco','LOC015',1),('BARRIO1644','Santa Isabel','LOC015',1),('BARRIO1645','Suba Centro','LOC015',1),('BARRIO1646','Tuna Alta','LOC015',1),('BARRIO1647','Tuna Baja','LOC015',1),('BARRIO1648','Turingia','LOC015',1),('BARRIO1649','Vereda Suba Cerros','LOC015',1),('BARRIO165','Los Sauces Sector Cedro','LOC003',1),('BARRIO1650','Villa Del Campo','LOC015',1),('BARRIO1651','Villa Esperanza','LOC015',1),('BARRIO1652','Villa Hermosa','LOC015',1),('BARRIO1653','Villa Susana','LOC015',1),('BARRIO1654','Alcaparros','LOC015',1),('BARRIO1655','Almirante Colon','LOC015',1),('BARRIO1656','Almonacid','LOC015',1),('BARRIO1657','Altos De Chozica','LOC015',1),('BARRIO1658','Altos De La Esperanza','LOC015',1),('BARRIO1659','Amberes','LOC015',1),('BARRIO166','Miami','LOC003',1),('BARRIO1660','Antonio Granados','LOC015',1),('BARRIO1661','Arrayanes','LOC015',1),('BARRIO1662','Aurres','LOC015',1),('BARRIO1663','Bochalema','LOC015',1),('BARRIO1664','Catalina','LOC015',1),('BARRIO1665','Ciudad Hunza','LOC015',1),('BARRIO1666','Costa Azul','LOC015',1),('BARRIO1667','Costa Rica','LOC015',1),('BARRIO1668','El Aguinaldo','LOC015',1),('BARRIO1669','El Arenal','LOC015',1),('BARRIO167','New Jersey','LOC003',1),('BARRIO1670','El Carmen','LOC015',1),('BARRIO1671','El Cerezo','LOC015',1),('BARRIO1672','El Condor','LOC015',1),('BARRIO1673','El Jordan La Esperanza','LOC015',1),('BARRIO1674','El Poa','LOC015',1),('BARRIO1675','El Naranjal','LOC015',1),('BARRIO1676','El Ocal','LOC015',1),('BARRIO1677','El Palmar','LOC015',1),('BARRIO1678','El Pórtico','LOC015',1),('BARRIO1679','El Progreso','LOC015',1),('BARRIO168','Nuestra Señora De La Paz y Otros','LOC003',1),('BARRIO1680','El Refugio De Suba','LOC015',1),('BARRIO1681','Ciudadela Cafam','LOC015',1),('BARRIO1682','El Rubí','LOC015',1),('BARRIO1683','El Tabor','LOC015',1),('BARRIO1684','Gloria Lara De Echeverri','LOC015',1),('BARRIO1685','Guillermo Nuñez','LOC015',1),('BARRIO1686','Jaime Bermeo','LOC015',1),('BARRIO1687','Japón','LOC015',1),('BARRIO1688','Java II Sector','LOC015',1),('BARRIO1689','La Aguadita','LOC015',1),('BARRIO169','Nueva Escocia','LOC003',1),('BARRIO1690','La Alameda','LOC015',1),('BARRIO1691','La Aurora','LOC015',1),('BARRIO1692','La Chucua','LOC015',1),('BARRIO1693','La Esmeralda','LOC015',1),('BARRIO1694','La Esperanza (Calle 131A)','LOC015',1),('BARRIO1695','La Estanzuela','LOC015',1),('BARRIO1696','La Flor','LOC015',1),('BARRIO1697','La Flora','LOC015',1),('BARRIO1698','La Manuelita','LOC015',1),('BARRIO1699','La Palma','LOC015',1),('BARRIO170','Nueva Esperanza','LOC003',1),('BARRIO1700','La Trinidad','LOC015',1),('BARRIO1701','Lago De Suba','LOC015',1),('BARRIO1702','Las Flores','LOC015',1),('BARRIO1703','Lombardía','LOC015',1),('BARRIO1704','Los Arrayanes','LOC015',1),('BARRIO1705','Los Naranjos','LOC015',1),('BARRIO1706','Los Nogales','LOC015',1),('BARRIO1707','Naranjos Altos','LOC015',1),('BARRIO1708','Nuevo Corinto','LOC015',1),('BARRIO1709','Palma Aldea','LOC015',1),('BARRIO171','Porvenir La Concepción','LOC003',1),('BARRIO1710','Potrerillo','LOC015',1),('BARRIO1711','Potrerillos De Suba','LOC015',1),('BARRIO1712','Prados De Santa Barbara','LOC015',1),('BARRIO1713','Casa Blanca I','LOC015',1),('BARRIO1714','Casa Blanca II','LOC015',1),('BARRIO1715','Casa Blanca Sec El Plan','LOC015',1),('BARRIO1716','Casa Blanca Sec La Gruta','LOC015',1),('BARRIO1717','Casa Blanca Suba','LOC015',1),('BARRIO1718','Del Monte','LOC015',1),('BARRIO1719','El Velero','LOC015',1),('BARRIO172','Porvenir Par.33','LOC003',1),('BARRIO1720','Escuela De Carabineros','LOC015',1),('BARRIO1721','Calatrava','LOC015',1),('BARRIO1722','Campania','LOC015',1),('BARRIO1723','Ciudad Jardín Norte','LOC015',1),('BARRIO1724','La Colina Campestre','LOC015',1),('BARRIO1725','Colinas De Suba','LOC015',1),('BARRIO1726','Córdoba','LOC015',1),('BARRIO1727','Covadonga','LOC015',1),('BARRIO1728','Gratamira','LOC015',1),('BARRIO1729','Iberia','LOC015',1),('BARRIO173','Porvenir Parc.17A y 17B','LOC003',1),('BARRIO1730','Lagos De Córdoba','LOC015',1),('BARRIO1731','Las Villas','LOC015',1),('BARRIO1732','Lindaraja','LOC015',1),('BARRIO1733','Niza','LOC015',1),('BARRIO1734','Niza Norte','LOC015',1),('BARRIO1735','Niza Suba','LOC015',1),('BARRIO1736','Niza VIII','LOC015',1),('BARRIO1737','Prado Jardín','LOC015',1),('BARRIO1738','Provenza','LOC015',1),('BARRIO1739','Rincón De Iberia','LOC015',1),('BARRIO174','Potreritos','LOC003',1),('BARRIO1740','Sotileza','LOC015',1),('BARRIO1741','Andes Norte','LOC015',1),('BARRIO1742','Club De Los Lagartos','LOC015',1),('BARRIO1743','Coasmedas','LOC015',1),('BARRIO1744','Julio Florez','LOC015',1),('BARRIO1745','La Alborada','LOC015',1),('BARRIO1746','La Floresta Norte','LOC015',1),('BARRIO1747','Morato','LOC015',1),('BARRIO1748','Nuevo Monterrey','LOC015',1),('BARRIO1749','Pontevedra','LOC015',1),('BARRIO175','San Antonio De Bosa','LOC003',1),('BARRIO1750','Potosí','LOC015',1),('BARRIO1751','Santa Rosa','LOC015',1),('BARRIO1752','Asmedas','LOC015',1),('BARRIO1753','Teusaca','LOC015',1),('BARRIO1754','Acacias','LOC015',1),('BARRIO1755','Alaska','LOC015',1),('BARRIO1756','Alcázar De Suba','LOC015',1),('BARRIO1757','Almendros Norte','LOC015',1),('BARRIO1758','Alto De La Toma','LOC015',1),('BARRIO1759','Bosques De San Jorge','LOC015',1),('BARRIO176','San Antonio De Escocia','LOC003',1),('BARRIO1760','Campanela','LOC015',1),('BARRIO1761','El Pencil Barrio El Salitre','LOC015',1),('BARRIO1762','El Pinar','LOC015',1),('BARRIO1763','El Pino','LOC015',1),('BARRIO1764','El Pórtico','LOC015',1),('BARRIO1765','El Salitre','LOC015',1),('BARRIO1766','Java','LOC015',1),('BARRIO1767','La Campiña','LOC015',1),('BARRIO1768','La Fontana','LOC015',1),('BARRIO1769','Las Orquídeas','LOC015',1),('BARRIO177','San Antonio De Escocia II','LOC003',1),('BARRIO1770','Londres','LOC015',1),('BARRIO1771','Miraflores','LOC015',1),('BARRIO1772','Monarcas','LOC015',1),('BARRIO1773','Navetas','LOC015',1),('BARRIO1774','Pinar De Suba','LOC015',1),('BARRIO1775','Pinos De Lombardía','LOC015',1),('BARRIO1776','Portal De Las Mercedes','LOC015',1),('BARRIO1777','Pradera De Suba','LOC015',1),('BARRIO1778','Prados De Suba','LOC015',1),('BARRIO1779','San Carlos De Suba','LOC015',1),('BARRIO178','San Bernardino','LOC003',1),('BARRIO1780','San Carlos De Tibabuyes','LOC015',1),('BARRIO1781','San Pedro De Tibabuyes','LOC015',1),('BARRIO1782','Santa Cecilia','LOC015',1),('BARRIO1783','Santa Rita','LOC015',1),('BARRIO1784','Tibabuyes Universal','LOC015',1),('BARRIO1785','Toscana','LOC015',1),('BARRIO1786','Vereda Suba Rincón','LOC015',1),('BARRIO1787','Vereda Tibabuyes','LOC015',1),('BARRIO1788','Verona','LOC015',1),('BARRIO1789','Villa Cindy','LOC015',1),('BARRIO179','San Bernardino Sector II','LOC003',1),('BARRIO1790','Villa De Las Flores','LOC015',1),('BARRIO1791','Villa Gloria','LOC015',1),('BARRIO1792','Villa Gloria I','LOC015',1),('BARRIO1794','Estrella','LOC017',1),('BARRIO1795','La Magdalena','LOC017',1),('BARRIO1796','La Soledad','LOC017',1),('BARRIO1797','Las Americas','LOC017',1),('BARRIO1798','Palermo','LOC017',1),('BARRIO1799','Quesada','LOC017',1),('BARRIO180','San Bernardino Sector Proterito','LOC003',1),('BARRIO1800','Santa Teresita','LOC017',1),('BARRIO1801','Teusaquillo','LOC017',1),('BARRIO1802','El Salitre','LOC017',1),('BARRIO1803','La Esmeralda','LOC017',1),('BARRIO1804','Nicolas De Federman','LOC017',1),('BARRIO1805','Nuevo Campin','LOC017',1),('BARRIO1806','Pablo Vi','LOC017',1),('BARRIO1807','Quirinal','LOC017',1),('BARRIO1808','Rafael Nuñez','LOC017',1),('BARRIO1809','Acevedo Tejada','LOC017',1),('BARRIO181','San Bernardino Sector Villa Emma','LOC003',1),('BARRIO1810','Cama Vieja','LOC017',1),('BARRIO1811','Centro Nariño','LOC017',1),('BARRIO1812','El Recuerdo','LOC017',1),('BARRIO1813','Gran America','LOC017',1),('BARRIO1814','Quinta Paredes','LOC017',1),('BARRIO1815','Ciudad Salitre Sur-Oriental','LOC017',1),('BARRIO1816','Ciudad Salitre Nor-Oriental','LOC017',1),('BARRIO1818','Conjunto Residencial Nuevo Muzu','LOC018',1),('BARRIO1819','El Carmen','LOC018',1),('BARRIO182','San Diego La Paz IV Sector','LOC003',1),('BARRIO1820','Escuela De Policia General Santander','LOC018',1),('BARRIO1821','Fatima','LOC018',1),('BARRIO1822','Isla Del Sol','LOC018',1),('BARRIO1823','Laguneta','LOC018',1),('BARRIO1824','Nuevo Muzu','LOC018',1),('BARRIO1825','Ontario','LOC018',1),('BARRIO1826','Parque Metropolitano El Tunal','LOC018',1),('BARRIO1827','Parque Real I,II','LOC018',1),('BARRIO1828','Rincon De Muzu','LOC018',1),('BARRIO1829','Rincon De Nuevo Muzu','LOC018',1),('BARRIO183','San Fernando N.S. De La Paz','LOC003',1),('BARRIO1830','Rincon De Venecia','LOC018',1),('BARRIO1831','Samore','LOC018',1),('BARRIO1832','San Vicente','LOC018',1),('BARRIO1833','San Vicente De Ferrer','LOC018',1),('BARRIO1834','Santa Lucia','LOC018',1),('BARRIO1835','Tejar De Ontario','LOC018',1),('BARRIO1836','Ciudad Tunal','LOC018',1),('BARRIO1837','Venecia','LOC018',1),('BARRIO1838','Venecia Occidental','LOC018',1),('BARRIO1839','Villa Ximena','LOC018',1),('BARRIO184','San Javier','LOC003',1),('BARRIO1840','Abraham Lincon','LOC018',1),('BARRIO1841','San Benito','LOC018',1),('BARRIO1842','San Carlos','LOC018',1),('BARRIO1843','Tunalito','LOC018',1),('BARRIO1844','Tunjuelito','LOC018',1),('BARRIO1845','Buenos Aires','LOC019',1),('BARRIO1846','Doña Liliana','LOC019',1),('BARRIO1847','El Bosque Km 11','LOC019',1),('BARRIO1848','Juan José Rondón','LOC019',1),('BARRIO1849','Juan José Rondón II Sector','LOC019',1),('BARRIO185','San Joaquin','LOC003',1),('BARRIO1850','Juan Rey Sur','LOC019',1),('BARRIO1851','La Cabaña','LOC019',1),('BARRIO1852','La Esperanza','LOC019',1),('BARRIO1853','La Flora Parcelacion San Pedro','LOC019',1),('BARRIO1854','Las Violetas','LOC019',1),('BARRIO1855','Los Arrayanes','LOC019',1),('BARRIO1856','Parcelacion San Pedro','LOC019',1),('BARRIO1857','Parque Entre Nubes','LOC019',1),('BARRIO1858','Unión','LOC019',1),('BARRIO1859','Villa Diana','LOC019',1),('BARRIO186','San Jorge','LOC003',1),('BARRIO1863','Villa Rosita','LOC019',1),('BARRIO1864','Arrayanes','LOC019',1),('BARRIO1865','Danubio Azul','LOC019',1),('BARRIO1866','Danubio Azul II','LOC019',1),('BARRIO1867','Duitama','LOC019',1),('BARRIO1868','El Porvenir','LOC019',1),('BARRIO1869','El Porvenir II Sector','LOC019',1),('BARRIO187','San Gorge II','LOC003',1),('BARRIO1870','Fiscala Alta Fortuna','LOC019',1),('BARRIO1871','Fiscala El Uval','LOC019',1),('BARRIO1872','Fiscala I Los Tres Laureles','LOC019',1),('BARRIO1873','Fiscala Lote 16','LOC019',1),('BARRIO1874','Fiscala Lote 16a','LOC019',1),('BARRIO1875','Fiscala Sector Centro','LOC019',1),('BARRIO1876','Fiscala Sector Díaz','LOC019',1),('BARRIO1877','Fiscala Sector Oriente','LOC019',1),('BARRIO1878','Fiscala Sector Rodríguez','LOC019',1),('BARRIO1879','La Aurora','LOC019',1),('BARRIO188','San Juanito','LOC003',1),('BARRIO1880','La Morena','LOC019',1),('BARRIO1881','La Morena II (Sector Villa Sandra)','LOC019',1),('BARRIO1882','Porvenir Sector Villa Sandra','LOC019',1),('BARRIO1883','Nueva Esperanza','LOC019',1),('BARRIO1884','San Martín','LOC019',1),('BARRIO1885','Villa Neiza','LOC019',1),('BARRIO1886','Picota Sur','LOC019',1),('BARRIO1887','Porvenir','LOC019',1),('BARRIO1888','Acacias I La Capilla','LOC019',1),('BARRIO1889','Altos Del Pino','LOC019',1),('BARRIO189','San Luis','LOC003',1),('BARRIO1890','Arizona','LOC019',1),('BARRIO1891','Bosque De Uvita','LOC019',1),('BARRIO1892','Benjamin Uribe','LOC019',1),('BARRIO1893','Betania','LOC019',1),('BARRIO1894','Betania II','LOC019',1),('BARRIO1895','Bolonia*','LOC019',1),('BARRIO1896','Boulevar Del Sur','LOC019',1),('BARRIO1897','California II','LOC019',1),('BARRIO1898','Casa Rey','LOC019',1),('BARRIO1899','Casaloma','LOC019',1),('BARRIO190','San Luis II','LOC003',1),('BARRIO1900','Compostela I','LOC019',1),('BARRIO1901','Compostela II','LOC019',1),('BARRIO1902','Compostela III','LOC019',1),('BARRIO1903','El Bosque','LOC019',1),('BARRIO1904','El Cortijo','LOC019',1),('BARRIO1905','El Jordan','LOC019',1),('BARRIO1906','El Nevado','LOC019',1),('BARRIO1907','El Oasis','LOC019',1),('BARRIO1908','El Recuerdo Sur','LOC019',1),('BARRIO1909','El Refugio','LOC019',1),('BARRIO191','San Martin','LOC003',1),('BARRIO1910','El Refugio Sector Santa Librada','LOC019',1),('BARRIO1911','El Rosal Mirador','LOC019',1),('BARRIO1912','El Uval Sector','LOC019',1),('BARRIO1913','Gran Yomasa I Sector','LOC019',1),('BARRIO1914','Gran Yomasa II Sector','LOC019',1),('BARRIO1915','La Andrea','LOC019',1),('BARRIO1916','La Aurora','LOC019',1),('BARRIO1917','La Cabaña','LOC019',1),('BARRIO1918','La Esperanza','LOC019',1),('BARRIO1919','La Fortaleza','LOC019',1),('BARRIO192','San Pedro','LOC003',1),('BARRIO1920','La Regadera Km. 11','LOC019',1),('BARRIO1921','La Regadera Sur','LOC019',1),('BARRIO1922','Las Granjas De San Pedro (Santa Librada)','LOC019',1),('BARRIO1923','Las Viviendas','LOC019',1),('BARRIO1924','Los Tejares Sur II Sector','LOC019',1),('BARRIO1925','Nuevo San Andres De Los Altos','LOC019',1),('BARRIO1926','Olivares','LOC019',1),('BARRIO1927','Salazar Salazar','LOC019',1),('BARRIO1928','San Andres Alto','LOC019',1),('BARRIO1929','San Felipe','LOC019',1),('BARRIO193','San Pedro II','LOC003',1),('BARRIO1930','San Isidro Sur','LOC019',1),('BARRIO1931','San Juan Bautista','LOC019',1),('BARRIO1932','San Juan I Sector','LOC019',1),('BARRIO1933','San Juan II Sector','LOC019',1),('BARRIO1934','San Juan II Y III Sector','LOC019',1),('BARRIO1935','San Librada Los Tejares','LOC019',1),('BARRIO1936','San Luis','LOC019',1),('BARRIO1937','San Pablo','LOC019',1),('BARRIO1938','Santa Librada','LOC019',1),('BARRIO1939','Santa Librada La Esperanza','LOC019',1),('BARRIO194','San Pedro II Sector A','LOC003',1),('BARRIO1940','Santa Librada La Sureña','LOC019',1),('BARRIO1941','Santa Librada Los Tejares (Gran Yomasa)','LOC019',1),('BARRIO1942','Santa Librada Norte','LOC019',1),('BARRIO1943','Santa Librada S. San Bernardino','LOC019',1),('BARRIO1944','Santa Librada S. San Francisco','LOC019',1),('BARRIO1945','Santa Librada S. Salazar Salazar','LOC019',1),('BARRIO1946','Santa Librada Sector La Peña','LOC019',1),('BARRIO1947','Santa Marta II Sector','LOC019',1),('BARRIO1948','Santa Martha','LOC019',1),('BARRIO1949','Santa Martha II','LOC019',1),('BARRIO195','San Pedro Sector \"C\"','LOC003',1),('BARRIO1950','Sierra Morena','LOC019',1),('BARRIO1951','Tenerife II Sector','LOC019',1),('BARRIO1952','Urb. Costa Rica Barrio San Andres De Los Altos','LOC019',1),('BARRIO1953','Urbanización Brasilia II Sector','LOC019',1),('BARRIO1954','Urbanización Brasilia Sur','LOC019',1),('BARRIO1955','Urbanización Cartagena','LOC019',1),('BARRIO1956','Urbanización La Andrea','LOC019',1),('BARRIO1957','Urbanización La Aurora II Etapa','LOC019',1),('BARRIO1958','Urbanización Miravalle','LOC019',1),('BARRIO1959','Urbanización Tequendama','LOC019',1),('BARRIO196','Santa Ines','LOC003',1),('BARRIO1960','Vianey','LOC019',1),('BARRIO1961','Villa Alejandría','LOC019',1),('BARRIO1962','Villa Nelly','LOC019',1),('BARRIO1963','Villas De Santa Isabel -P.Entre Nubes','LOC019',1),('BARRIO1964','Villas Del Eden','LOC019',1),('BARRIO1965','Yomasita','LOC019',1),('BARRIO1966','Alfonso Lopez Sector Charala','LOC019',1),('BARRIO1967','Antonio Jose De Sucre','LOC019',1),('BARRIO1968','Antonio Jose De Sucre I','LOC019',1),('BARRIO1969','Antonio Jose De Sucre II','LOC019',1),('BARRIO197','Sauces II','LOC003',1),('BARRIO1970','Antonio Jose De Sucre III','LOC019',1),('BARRIO1971','Bellavista Alta','LOC019',1),('BARRIO1972','Bellavista Sector','LOC019',1),('BARRIO1973','Bosque El Limonar','LOC019',1),('BARRIO1974','Bosque El Limonar II Sector','LOC019',1),('BARRIO1975','Brazuelos','LOC019',1),('BARRIO1976','Brazuelos Occidental','LOC019',1),('BARRIO1977','Brazuelos Sector El Paraiso','LOC019',1),('BARRIO1978','Brazuelos Sector La Esmeralda','LOC019',1),('BARRIO1979','Centro Educativo San Jose','LOC019',1),('BARRIO198','Siracuza','LOC003',1),('BARRIO1980','Chicó Alto','LOC019',1),('BARRIO1981','Chicó Sur','LOC019',1),('BARRIO1982','Chicó Sur II Sector','LOC019',1),('BARRIO1983','Ciudadela Santa Rana I, II, III Sector','LOC019',1),('BARRIO1984','Contador','LOC019',1),('BARRIO1985','El Brillante','LOC019',1),('BARRIO1986','El Espino','LOC019',1),('BARRIO1987','El Mortiño','LOC019',1),('BARRIO1988','El Rincón','LOC019',1),('BARRIO1989','El Rubí','LOC019',1),('BARRIO199','Siracuza II','LOC003',1),('BARRIO1990','El Uval','LOC019',1),('BARRIO1991','El Virrey Ultima Etapa','LOC019',1),('BARRIO1992','La Esmeralda','LOC019',1),('BARRIO1993','La Esmeralda El Recuerdo','LOC019',1),('BARRIO1994','La Esperanza Km. 10','LOC019',1),('BARRIO1995','Las Brisas','LOC019',1),('BARRIO1996','Las Flores','LOC019',1),('BARRIO1997','Las Mercedes','LOC019',1),('BARRIO1998','Lorenzo Alcantuz I Sector','LOC019',1),('BARRIO1999','Lorenzo Alcantuz II Sector','LOC019',1),('BARRIO200','Tokio','LOC003',1),('BARRIO2000','Los Altos Del Brazuelo','LOC019',1),('BARRIO2001','Marichuela III Sector (Cafam Ii S.)','LOC019',1),('BARRIO2002','Monteblanco','LOC019',1),('BARRIO2003','Montivideo','LOC019',1),('BARRIO2004','Nuevo San Luis','LOC019',1),('BARRIO2005','San Joaquín El Uval','LOC019',1),('BARRIO2006','Sector Granjas De San Pedro','LOC019',1),('BARRIO2007','Tenerife','LOC019',1),('BARRIO2008','Tenerife II Sector','LOC019',1),('BARRIO2009','Urbanización Chuniza I','LOC019',1),('BARRIO201','Vegas De Santana','LOC003',1),('BARRIO2010','Urbanización Jardín Monte Rubio','LOC019',1),('BARRIO2011','Urbanización Nuevo','LOC019',1),('BARRIO2012','Urbanización Marichuela','LOC019',1),('BARRIO2013','Usminia','LOC019',1),('BARRIO2014','Villa Alemania','LOC019',1),('BARRIO2015','Villa Alemania II Sector','LOC019',1),('BARRIO2016','Villa Alemania Sur','LOC019',1),('BARRIO2017','Villa Israel','LOC019',1),('BARRIO2018','Villa Israel II','LOC019',1),('BARRIO2019','Alfonso Lopez Sector Buenos Aires','LOC019',1),('BARRIO202','Vereda El Porvenidor Sector Brasil','LOC003',1),('BARRIO2020','Alfonso Lopez Sector Charala','LOC019',1),('BARRIO2021','Alfonso Lopez Sector El Progreso','LOC019',1),('BARRIO2022','Brisas Del Llano','LOC019',1),('BARRIO2023','El Nuevo Portal','LOC019',1),('BARRIO2024','El Paraíso','LOC019',1),('BARRIO2025','El Portal Del Divino','LOC019',1),('BARRIO2026','El Portal II Etapa','LOC019',1),('BARRIO2027','El Progreso Usme','LOC019',1),('BARRIO2028','El Refugio I Y II','LOC019',1),('BARRIO2029','El Triangulo','LOC019',1),('BARRIO203','Villa Carolina','LOC003',1),('BARRIO2030','El Uval','LOC019',1),('BARRIO2031','El Uval II Sector','LOC019',1),('BARRIO2032','La Huerta','LOC019',1),('BARRIO2033','La Orquidea Usme','LOC019',1),('BARRIO2034','La Reforma','LOC019',1),('BARRIO2035','Nuevo Porvenir (59)','LOC019',1),('BARRIO2036','Nuevo Progreso-El Progreso II Sector','LOC019',1),('BARRIO2037','Portal De La Vega','LOC019',1),('BARRIO2038','Portal De Oriente','LOC019',1),('BARRIO2039','Portal Del Divino','LOC019',1),('BARRIO204','Villa Clemencia','LOC003',1),('BARRIO2040','Puerta Al Llano','LOC019',1),('BARRIO2041','Puerta Al Llano II','LOC019',1),('BARRIO2042','Refugio I','LOC019',1),('BARRIO2043','Villa Hermosa','LOC019',1),('BARRIO2044','Arrayanes','LOC019',1),('BARRIO2045','Bolonia','LOC019',1),('BARRIO2046','El Bosque Central','LOC019',1),('BARRIO2047','El Nuevo Portal II','LOC019',1),('BARRIO2048','El Refugio I','LOC019',1),('BARRIO2049','La Esperanza Sur','LOC019',1),('BARRIO205','Villa Clemencia Sector Tierra Grata','LOC003',1),('BARRIO2050','Los Olivares','LOC019',1),('BARRIO2051','Pepinitos','LOC019',1),('BARRIO2052','Tocaimita Oriental','LOC019',1),('BARRIO2053','Tocaimita Sur','LOC019',1),('BARRIO2054','Ciudadela El Oasis','LOC019',1),('BARRIO2055','Brisas Del Llano','LOC019',1),('BARRIO2056','Centro Usme','LOC019',1),('BARRIO2057','El Bosque Km 11','LOC019',1),('BARRIO2058','El Oasis','LOC019',1),('BARRIO2059','El Pedregal La Lira','LOC019',1),('BARRIO206','Villa Colombia','LOC003',1),('BARRIO2060','El Salteador','LOC019',1),('BARRIO2061','La María','LOC019',1),('BARRIO2062','Canaima','LOC020',1),('BARRIO2063','La Floresta De La Sabana','LOC020',1),('BARRIO2064','Torca','LOC020',1),('BARRIO2065','Alto De Serrezuela','LOC020',1),('BARRIO2066','Balcones De Vista Hermosa','LOC020',1),('BARRIO2067','Balmoral Norte','LOC020',1),('BARRIO2068','Buenavista','LOC020',1),('BARRIO2069','Chaparral','LOC020',1),('BARRIO207','Villa Colombia II','LOC003',1),('BARRIO2070','El Codito','LOC020',1),('BARRIO2071','El Refugio De San Antonio','LOC020',1),('BARRIO2072','El Verbenal','LOC020',1),('BARRIO2073','Horizontes','LOC020',1),('BARRIO2074','La Estrellita','LOC020',1),('BARRIO2075','La Frontera','LOC020',1),('BARRIO2076','La Llanurita','LOC020',1),('BARRIO2077','Los Consuelos','LOC020',1),('BARRIO2078','Maranta','LOC020',1),('BARRIO2079','Maturín','LOC020',1),('BARRIO208','Villa De Los Comuneros','LOC003',1),('BARRIO2080','Medellín','LOC020',1),('BARRIO2081','Mirador Del Norte','LOC020',1),('BARRIO2082','Nuevo Horizonte','LOC020',1),('BARRIO2083','San Antonio Norte','LOC020',1),('BARRIO2084','Santa Felisa','LOC020',1),('BARRIO2085','Santandersito','LOC020',1),('BARRIO2086','Tibatita','LOC020',1),('BARRIO2087','Viña Del Mar','LOC020',1),('BARRIO2088','Bosque De San Antonio','LOC020',1),('BARRIO2089','Conjunto Camino Del Palmar','LOC020',1),('BARRIO209','Villa De Suaita','LOC003',1),('BARRIO2090','El Pite','LOC020',1),('BARRIO2091','El Redil','LOC020',1),('BARRIO2092','La Cita','LOC020',1),('BARRIO2093','La Granja Norte','LOC020',1),('BARRIO2094','La Uribe','LOC020',1),('BARRIO2095','Los Naranjos','LOC020',1),('BARRIO2096','San Juan Bosco','LOC020',1),('BARRIO2097','Urbanización Los Laureles','LOC020',1),('BARRIO2098','Ainsuca','LOC020',1),('BARRIO2099','Altablanca','LOC020',1),('BARRIO210','Villa Magda','LOC003',1),('BARRIO2100','Barrancas','LOC020',1),('BARRIO2101','California','LOC020',1),('BARRIO2102','Cerro Norte','LOC020',1),('BARRIO2103','Danubio','LOC020',1),('BARRIO2104','Don Bosco','LOC020',1),('BARRIO2105','La Perla Oriental','LOC020',1),('BARRIO2106','Las Arenas','LOC020',1),('BARRIO2107','Milán (Barrancas)','LOC020',1),('BARRIO2108','San Cristóbal Norte','LOC020',1),('BARRIO2109','Santa Cecilia Norte Parte Alta','LOC020',1),('BARRIO211','Villa Magnolia','LOC003',1),('BARRIO2110','Santa Cecilia Norte Parte Baja','LOC020',1),('BARRIO2111','Santa Teresa','LOC020',1),('BARRIO2112','Soratama','LOC020',1),('BARRIO2113','Torcoroma','LOC020',1),('BARRIO2114','Villa Nydia','LOC020',1),('BARRIO2115','Villa Oliva','LOC020',1),('BARRIO2116','El Toberín','LOC020',1),('BARRIO2117','Babilonia','LOC020',1),('BARRIO2118','Dardanelos','LOC020',1),('BARRIO2119','Estrella Del Norte','LOC020',1),('BARRIO212','Villa Natalia','LOC003',1),('BARRIO2120','Guanoa','LOC020',1),('BARRIO2121','Jardín Norte','LOC020',1),('BARRIO2122','La Liberia','LOC020',1),('BARRIO2123','La Pradera Norte','LOC020',1),('BARRIO2124','Las Orquídeas','LOC020',1),('BARRIO2125','Pantanito','LOC020',1),('BARRIO2126','Santa Mónica','LOC020',1),('BARRIO2127','Villa Magdala','LOC020',1),('BARRIO2128','Villas De Aranjuez','LOC020',1),('BARRIO2129','Villas Del Mediterráneo','LOC020',1),('BARRIO213','Villa Nohora','LOC003',1),('BARRIO2130','Zaragoza','LOC020',1),('BARRIO2131','Acacias','LOC020',1),('BARRIO2132','Antigua Belmira','LOC020',1),('BARRIO2133','Bosque De Pinos','LOC020',1),('BARRIO2134','Caobos Salazar','LOC020',1),('BARRIO2135','Caprice','LOC020',1),('BARRIO2136','Cedritos','LOC020',1),('BARRIO2137','Cedro Bolivar','LOC020',1),('BARRIO2138','Cedro Golf','LOC020',1),('BARRIO2139','Cedro Madeira','LOC020',1),('BARRIO214','Villa Nohora III','LOC003',1),('BARRIO2140','Cedro Narvaez','LOC020',1),('BARRIO2141','Cedro Salazar','LOC020',1),('BARRIO2142','El Contador','LOC020',1),('BARRIO2143','El Rincon De La Sonora','LOC020',1),('BARRIO2144','Las Margaritas','LOC020',1),('BARRIO2145','Lisboa','LOC020',1),('BARRIO2146','Los Cedros','LOC020',1),('BARRIO2147','Los Cedros Orientales','LOC020',1),('BARRIO2148','Montearroyo','LOC020',1),('BARRIO2149','Nueva Autopista','LOC020',1),('BARRIO215','Villa Sonia I','LOC003',1),('BARRIO2150','Nuevo Country','LOC020',1),('BARRIO2151','Sierras Del Moral','LOC020',1),('BARRIO2152','Bella Suiza','LOC020',1),('BARRIO2153','Bellavista','LOC020',1),('BARRIO2154','Bosque Medina','LOC020',1),('BARRIO2155','El Pañuelito','LOC020',1),('BARRIO2156','El Pedregal','LOC020',1),('BARRIO2157','Escuela De Ces','LOC020',1),('BARRIO2158','Escuela De Infr','LOC020',1),('BARRIO2159','Francisco Mir','LOC020',1),('BARRIO216','Villa Sonia II','LOC003',1),('BARRIO2160','Ginebra','LOC020',1),('BARRIO2161','La Esperanza','LOC020',1),('BARRIO2162','La Glorieta','LOC020',1),('BARRIO2163','Las Delicias Dsa','LOC020',1),('BARRIO2164','Sagrado Cora','LOC020',1),('BARRIO2165','San Gabriel','LOC020',1),('BARRIO2166','Santa Ana','LOC020',1),('BARRIO2167','Santa Ana Oc','LOC020',1),('BARRIO2168','Unicerros','LOC020',1),('BARRIO2169','Usaquén','LOC020',1),('BARRIO217','Villas Del Progreso','LOC003',1),('BARRIO2170','Country Club','LOC020',1),('BARRIO2171','La Calleja','LOC020',1),('BARRIO2172','La Carolina','LOC020',1),('BARRIO2173','La Cristalina','LOC020',1),('BARRIO2174','Prados Del Country','LOC020',1),('BARRIO2175','Recodo Del Country','LOC020',1),('BARRIO2176','Santa Coloma','LOC020',1),('BARRIO2177','Soata','LOC020',1),('BARRIO2178','Tamatoledo','LOC020',1),('BARRIO2179','Torres Del Country','LOC020',1),('BARRIO218','Villas Del Velero','LOC003',1),('BARRIO2180','Vergel Del Co','LOC020',1),('BARRIO2181','Santa Bárbara (Zona Norte Usaquén)','LOC020',1),('BARRIO2182','Campo Alegre','LOC020',1),('BARRIO2183','Molinos Del N','LOC020',1),('BARRIO2184','Multicentro','LOC020',1),('BARRIO2185','Navarra','LOC020',1),('BARRIO2186','Rincon Del Ch','LOC020',1),('BARRIO2187','San Patricio','LOC020',1),('BARRIO2188','Santa Bárbara II (Cerca al Centro de Usaquén)','LOC020',1),('BARRIO2189','Santa Bárbara III (Parte Alta)','LOC020',1),('BARRIO219','Andalucía','LOC003',1),('BARRIO2190','Santa Bibiana','LOC020',1),('BARRIO2191','Santa Paula','LOC020',1),('BARRIO220','Andalucía II','LOC003',1),('BARRIO221','Antonia Santos','LOC003',1),('BARRIO222','Argelia','LOC003',1),('BARRIO223','Argelia II','LOC003',1),('BARRIO224','Bosa','LOC003',1),('BARRIO225','Bosques De Merlyand','LOC003',1),('BARRIO226','Brasilia La Estación','LOC003',1),('BARRIO227','Carlos ALban Holguin Nueva Granada','LOC003',1),('BARRIO228','Carlos Alban Sector Israelita','LOC003',1),('BARRIO229','Carlos Alban Sector Miraflores','LOC003',1),('BARRIO230','Carlos Galbán','LOC003',1),('BARRIO231','Charles de Gaulle','LOC003',1),('BARRIO232','Charles de Gaulle II','LOC003',1),('BARRIO233','CLaretiano','LOC003',1),('BARRIO234','El Jardín','LOC003',1),('BARRIO235','El Jardín San Eugenio','LOC003',1),('BARRIO236','El Libertador','LOC003',1),('BARRIO237','El Llanito','LOC003',1),('BARRIO238','El Llano (Sector Guzmán)','LOC003',1),('BARRIO239','El Llano MZ A','LOC003',1),('BARRIO240','El LLano Sector Fandiño','LOC003',1),('BARRIO241','El Palmar','LOC003',1),('BARRIO242','El Portal De Bosa','LOC003',1),('BARRIO243','El Porvenir','LOC003',1),('BARRIO244','El Progreso','LOC003',1),('BARRIO245','El Retazo','LOC003',1),('BARRIO246','El Toche','LOC003',1),('BARRIO247','El Triángulo Sector Materas','LOC003',1),('BARRIO248','Getsemaní','LOC003',1),('BARRIO249','Grancolombiano I','LOC003',1),('BARRIO250','Grancolombiano II Laures MZ L3, M, N, P, Q','LOC003',1),('BARRIO251','Grancolombiano II Sector','LOC003',1),('BARRIO252','Gualoche','LOC003',1),('BARRIO253','Hermanos Barragan','LOC003',1),('BARRIO254','Humberto Valencia','LOC003',1),('BARRIO255','Islandia III','LOC003',1),('BARRIO256','Islandia IV','LOC003',1),('BARRIO257','Israelita','LOC003',1),('BARRIO258','Jimenez De Quesada','LOC003',1),('BARRIO259','Jimenez De Quesada II Sector','LOC003',1),('BARRIO260','Jose Antonio Galan','LOC003',1),('BARRIO261','Jose Maria Carbonel I y II Sector','LOC003',1),('BARRIO262','La Amistad','LOC003',1),('BARRIO263','La Aurora','LOC003',1),('BARRIO264','La Azucena','LOC003',1),('BARRIO265','La Azucena MZ.A','LOC003',1),('BARRIO266','La Azucena MZ.B','LOC003',1),('BARRIO267','La Azucena Sector El Triángulo','LOC003',1),('BARRIO268','La Cruz De Terreros','LOC003',1),('BARRIO269','La Ele II Sector Los Laureles','LOC003',1),('BARRIO270','La Esmeralda','LOC003',1),('BARRIO271','La Esperanza De Tibanica','LOC003',1),('BARRIO272','La Estación','LOC003',1),('BARRIO273','La Estación Areneras','LOC003',1),('BARRIO274','La Estación Distrital Fca Raíz','LOC003',1),('BARRIO275','La Palestina I','LOC003',1),('BARRIO276','La Primavera','LOC003',1),('BARRIO277','La Riviera II','LOC003',1),('BARRIO278','La Sultana','LOC003',1),('BARRIO279','Las Margaritas','LOC003',1),('BARRIO280','Las Soltanas','LOC003',1),('BARRIO281','Laureles III','LOC003',1),('BARRIO282','Laureles La Estación','LOC003',1),('BARRIO283','Llano Oriental','LOC003',1),('BARRIO284','Llanos De Bosa','LOC003',1),('BARRIO285','Manzanares','LOC003',1),('BARRIO286','Miraflores II Sector','LOC003',1),('BARRIO287','Mitrani','LOC003',1),('BARRIO288','Naranjos El Retazo','LOC003',1),('BARRIO289','Nicolas Escobar','LOC003',1),('BARRIO290','Nueva Granada','LOC003',1),('BARRIO291','Nueva Granada II Sector (Tiboli)','LOC003',1),('BARRIO292','Nueva Granada II Sector','LOC003',1),('BARRIO293','Nueva Granada V Sector','LOC003',1),('BARRIO294','Pablo VI','LOC003',1),('BARRIO295','Palestina','LOC003',1),('BARRIO296','Paso Ancho','LOC003',1),('BARRIO297','Piamonte I Etapa','LOC003',1),('BARRIO298','Primavera Sur','LOC003',1),('BARRIO299','Providencia','LOC003',1),('BARRIO300','San Eugenio','LOC003',1),('BARRIO301','San Eugenio II','LOC003',1),('BARRIO302','San José Los Naranjos','LOC003',1),('BARRIO303','San Judas (B.La Estación)','LOC003',1),('BARRIO304','San Pablo I Sector','LOC003',1),('BARRIO305','San Pablo II Sector','LOC003',1),('BARRIO306','San Pedro','LOC003',1),('BARRIO307','Santa Lucia','LOC003',1),('BARRIO308','Sub Santa Lucia','LOC003',1),('BARRIO309','Sub Triángulo Los Materas','LOC003',1),('BARRIO310','Sub Urb.Claretiana','LOC003',1),('BARRIO311','Tierra Gratis','LOC003',1),('BARRIO312','URB Acuarela I y II','LOC003',1),('BARRIO313','URB Tanque De Bosa','LOC003',1),('BARRIO314','VERD. Sector San José','LOC003',1),('BARRIO315','Villa Anay','LOC003',1),('BARRIO316','Villa Anni (Bosa Naranjos)','LOC003',1),('BARRIO317','Villa Bosa','LOC003',1),('BARRIO318','Villa Nohora','LOC003',1),('BARRIO319','Xochimilco','LOC003',1),('BARRIO320','Antonio Nariño','LOC003',1),('BARRIO321','Campo Hermoso','LOC003',1),('BARRIO322','Cañaveralejo','LOC003',1),('BARRIO323','El Anhelo','LOC003',1),('BARRIO324','El Corzo','LOC003',1),('BARRIO325','El Porvenir Parcela 23','LOC003',1),('BARRIO326','El Porvenir San Luis','LOC003',1),('BARRIO327','El Porvenir Sector Inducas','LOC003',1),('BARRIO328','El Recuerdo','LOC003',1),('BARRIO329','El Recuerdo De Santa Fe','LOC003',1),('BARRIO330','El Regalo','LOC003',1),('BARRIO331','El Regalo II','LOC003',1),('BARRIO332','La Arboleda','LOC003',1),('BARRIO333','La Cabaña','LOC003',1),('BARRIO334','La Granjita','LOC003',1),('BARRIO335','La Suerte','LOC003',1),('BARRIO336','La Unión','LOC003',1),('BARRIO337','Los Centauros','LOC003',1),('BARRIO338','Osorio X','LOC003',1),('BARRIO339','Osorio XIII','LOC003',1),('BARRIO340','Parcela El Porvenir','LOC003',1),('BARRIO341','San Bernardino II','LOC003',1),('BARRIO342','San Miguel','LOC003',1),('BARRIO343','Santa Barbara','LOC003',1),('BARRIO344','Santa Fe I y II','LOC003',1),('BARRIO345','Santa Fe III Sector','LOC003',1),('BARRIO346','Santa Isabel','LOC003',1),('BARRIO347','Santafe de Bosa','LOC003',1),('BARRIO348','Urbanización Caldas','LOC003',1),('BARRIO349','Villa Alegre','LOC003',1),('BARRIO350','Villa Alegría','LOC003',1),('BARRIO351','Villa Esmeralda','LOC003',1),('BARRIO352','Villa Karen','LOC003',1),('BARRIO353','El Matorral','LOC003',1),('BARRIO354','El Matorral de San Bernardino','LOC003',1),('BARRIO355','El Triunfo','LOC003',1),('BARRIO356','El Triunfo de San Bernardino','LOC003',1),('BARRIO357','La Vega de San Bernardino Bajo','LOC003',1),('BARRIO358','San Bernardino XIX','LOC003',1),('BARRIO359','San Bernardino XVI','LOC003',1),('BARRIO360','San Bernardino XVII','LOC003',1),('BARRIO361','San Bernardino XVIII','LOC003',1),('BARRIO362','San Bernardino XXII','LOC003',1),('BARRIO363','San Bernardino XXV','LOC003',1),('BARRIO364','Chico Reservado','LOC004',1),('BARRIO365','Bellavista','LOC004',1),('BARRIO366','Chico Alto','LOC004',1),('BARRIO367','El Nogal','LOC004',1),('BARRIO368','El Refugio','LOC004',1),('BARRIO369','La Cabrera','LOC004',1),('BARRIO370','Los Rosales','LOC004',1),('BARRIO371','Seminario','LOC004',1),('BARRIO372','Toscana','LOC004',1),('BARRIO373','La Esperanza Nororiental','LOC004',1),('BARRIO374','La Sureña','LOC004',1),('BARRIO375','San Isidro','LOC004',1),('BARRIO376','San Luis altos del cabo','LOC004',1),('BARRIO377','Bosque Calderon','LOC004',1),('BARRIO378','Bosque Calderon tejada','LOC004',1),('BARRIO379','Chapinero Alto','LOC004',1),('BARRIO380','El Castillo','LOC004',1),('BARRIO381','El Paraiso','LOC004',1),('BARRIO382','Emaus','LOC004',1),('BARRIO383','Granada','LOC004',1),('BARRIO384','Ingemar','LOC004',1),('BARRIO385','Juan XXIII','LOC004',1),('BARRIO386','La Salle','LOC004',1),('BARRIO387','Las Acacias','LOC004',1),('BARRIO388','Los Olivos','LOC004',1),('BARRIO389','Maria Cristina','LOC004',1),('BARRIO390','Mariscal Sucre','LOC004',1),('BARRIO391','Nueva Granada','LOC004',1),('BARRIO392','Palomar','LOC004',1),('BARRIO393','Pardo Rubio','LOC004',1),('BARRIO394','San Martin de Porres','LOC004',1),('BARRIO395','Villa Anita','LOC004',1),('BARRIO396','Villa Del Cerro','LOC004',1),('BARRIO397','Antiguo Country','LOC004',1),('BARRIO398','Chico Norte','LOC004',1),('BARRIO399','Chico Norte II','LOC004',1),('BARRIO400','Chico Norte III','LOC004',1),('BARRIO401','Chico Occidental','LOC004',1),('BARRIO402','El Chico','LOC004',1),('BARRIO403','El Retiro','LOC004',1),('BARRIO404','Espartillal','LOC004',1),('BARRIO405','Lago Gaitan','LOC004',1),('BARRIO406','Porciuncula','LOC004',1),('BARRIO407','Cataluña','LOC004',1),('BARRIO408','Chapinero Central','LOC004',1),('BARRIO409','Chapinero Norte','LOC004',1),('BARRIO410','Marly','LOC004',1),('BARRIO411','Sucre','LOC004',1),('BARRIO412','Central De Mezclas','LOC005',1),('BARRIO413','Las Manas','LOC005',1),('BARRIO414','Mochuelo Oriental','LOC005',1),('BARRIO415','Vereda El Pedregal - La Lira','LOC005',1),('BARRIO416','Villa Jaqui','LOC005',1),('BARRIO417','Barranquitos','LOC005',1),('BARRIO418','Brazuelos Santo Domingo','LOC005',1),('BARRIO419','Esmeralda','LOC005',1),('BARRIO420','Lagunitas','LOC005',1),('BARRIO421','Paticos','LOC005',1),('BARRIO422','El Mochuelo II','LOC005',1),('BARRIO423','Urbanizacion Guaitiquia','LOC005',1),('BARRIO424','Arborizadora Baja','LOC005',1),('BARRIO425','Atlanta','LOC005',1),('BARRIO426','Coruña','LOC005',1),('BARRIO427','El Chircal Sur','LOC005',1),('BARRIO428','El Esquinero','LOC005',1),('BARRIO429','La Playa','LOC005',1),('BARRIO430','La Playa II','LOC005',1),('BARRIO431','Madelena','LOC005',1),('BARRIO432','Rafel Escamilla','LOC005',1),('BARRIO433','Santa Helena','LOC005',1),('BARRIO434','Santa Rosa Sur','LOC005',1),('BARRIO435','Urbanizacion Protecho Bogota','LOC005',1),('BARRIO436','Urbanizacion Atlanta','LOC005',1),('BARRIO437','Urbanizacion Casa Larga','LOC005',1),('BARRIO438','Urbanizacion La Coruña','LOC005',1),('BARRIO439','Villa Helena','LOC005',1),('BARRIO440','Acacia III Parte Baja','LOC005',1),('BARRIO441','Acacias Sur','LOC005',1),('BARRIO442','Candelaria La Nueva','LOC005',1),('BARRIO443','Colmena','LOC005',1),('BARRIO444','Colmena III','LOC005',1),('BARRIO445','Gibraltar I Y II','LOC005',1),('BARRIO446','Juan J. Rondon - La Casona','LOC005',1),('BARRIO447','Juan Jose Rondon','LOC005',1),('BARRIO448','Las Acacias','LOC005',1),('BARRIO449','Millan Los Sauces','LOC005',1),('BARRIO450','Puerta Al Llano','LOC005',1),('BARRIO451','San Fernando','LOC005',1),('BARRIO452','San Francisco','LOC005',1),('BARRIO453','San Luis','LOC005',1),('BARRIO454','Santa Ines La Acacia','LOC005',1),('BARRIO455','Sauces - Hortalizas - Recuerdo','LOC005',1),('BARRIO456','Candelaria La Nueva','LOC005',1),('BARRIO457','Villas De Bolivar','LOC005',1),('BARRIO458','Acacia IV','LOC005',1),('BARRIO459','Alfa','LOC005',1),('BARRIO460','Altos De Jalisco','LOC005',1),('BARRIO461','Alvaro Bernal Segura','LOC005',1),('BARRIO462','Bella Flor','LOC005',1),('BARRIO463','Bella Flor Sur','LOC005',1),('BARRIO464','Bella Vista Lucero Alto','LOC005',1),('BARRIO465','Brisas Del Volador','LOC005',1),('BARRIO466','Buenavista Sector A','LOC005',1),('BARRIO467','Ciudad Milagros','LOC005',1),('BARRIO468','Compartir','LOC005',1),('BARRIO469','Cordillera Sur','LOC005',1),('BARRIO470','Domingo Laín I','LOC005',1),('BARRIO471','Domingo Laín II - El Bosque','LOC005',1),('BARRIO472','Domingo Laín III','LOC005',1),('BARRIO473','El Bosque','LOC005',1),('BARRIO474','El Castillo','LOC005',1),('BARRIO475','El Mirador','LOC005',1),('BARRIO476','El Paraiso','LOC005',1),('BARRIO477','El Satelite','LOC005',1),('BARRIO478','El Triunfo Sur','LOC005',1),('BARRIO479','Estrella Del Sur','LOC005',1),('BARRIO480','Florida Del Sur','LOC005',1),('BARRIO481','Gibraltar Sur','LOC005',1),('BARRIO482','Gibraltar I Y II','LOC005',1),('BARRIO483','Juan Pablo II','LOC005',1),('BARRIO484','La Alameda','LOC005',1),('BARRIO485','La Alameda II Sector','LOC005',1),('BARRIO486','La Cabaña','LOC005',1),('BARRIO487','La Escala III','LOC005',1),('BARRIO488','La Esmeralda Sur','LOC005',1),('BARRIO489','La Estrella Sector Lagos','LOC005',1),('BARRIO490','La Torre','LOC005',1),('BARRIO491','Las Delicias Del Sur','LOC005',1),('BARRIO492','Las Manitas','LOC005',1),('BARRIO493','Las Manitas II Sector','LOC005',1),('BARRIO494','Los Alpes','LOC005',1),('BARRIO495','Los Andes Sector 5 Nutibara','LOC005',1),('BARRIO496','Lucero Alto','LOC005',1),('BARRIO497','Lucero Bajo Corporacion San Isidro','LOC005',1),('BARRIO498','Lucero Bajo Sect. La Conquista','LOC005',1),('BARRIO499','Lucero Medio','LOC005',1),('BARRIO500','Lucero Sur Bajo','LOC005',1),('BARRIO501','Marandu','LOC005',1),('BARRIO502','Meissen','LOC005',1),('BARRIO503','Acapulco I','LOC005',1),('BARRIO504','Arabia','LOC005',1),('BARRIO505','Bogota Sector Tequendama','LOC005',1),('BARRIO506','Bogota Sur- La Esperanza','LOC005',1),('BARRIO507','Buenos Aires','LOC005',1),('BARRIO508','Buenos Aires II','LOC005',1),('BARRIO509','Buenos Aires III Sector','LOC005',1),('BARRIO510','Casa De Teja','LOC005',1),('BARRIO511','Cedritos Del Sur','LOC005',1),('BARRIO512','Divino Nino','LOC005',1),('BARRIO513','El Consuelo','LOC005',1),('BARRIO514','El Minuto De Maria','LOC005',1),('BARRIO515','El Mochuelo','LOC005',1),('BARRIO516','El Recuerdo Sur','LOC005',1),('BARRIO517','El Reflejo II','LOC005',1),('BARRIO518','El Tesorito','LOC005',1),('BARRIO519','El Tesoro','LOC005',1),('BARRIO520','El Trigal','LOC005',1),('BARRIO521','Florida Sur Alto','LOC005',1),('BARRIO522','Ines Elvira','LOC005',1),('BARRIO523','La Cumbre (Antes El Recuerdo Sur)','LOC005',1),('BARRIO524','Los Duques','LOC005',1),('BARRIO525','Minuto De Maria','LOC005',1),('BARRIO526','Monterrey','LOC005',1),('BARRIO527','Ocho De Diciembre','LOC005',1),('BARRIO528','Parcelacion Bogota','LOC005',1),('BARRIO529','Potreritos','LOC005',1),('BARRIO530','Quiba','LOC005',1),('BARRIO531','Quiba Urbano','LOC005',1),('BARRIO532','Republica De Venezuela','LOC005',1),('BARRIO533','Republica Del Canada','LOC005',1),('BARRIO534','Rincon Del Diamante','LOC005',1),('BARRIO535','San Joaquin El Vaticano','LOC005',1),('BARRIO536','San Joaquin Vaticano-Gelpon','LOC005',1),('BARRIO537','San Rafael Sur','LOC005',1),('BARRIO538','Sotavento','LOC005',1),('BARRIO539','Urbanizacion Buena Vista','LOC005',1),('BARRIO540','Urbanizacion Cerros Del Sur','LOC005',1),('BARRIO541','Urbanizacion Chicala','LOC005',1),('BARRIO542','Urbanizacion El Limonar','LOC005',1),('BARRIO543','Urbanizacion Mirador De San Carlos','LOC005',1),('BARRIO544','Urbanizacion Urapanes Del Sur','LOC005',1),('BARRIO545','Villa Diana Lopez','LOC005',1),('BARRIO546','Villas De San Joaquin','LOC005',1),('BARRIO547','Bella Estancia','LOC005',1),('BARRIO548','Barlovento','LOC005',1),('BARRIO549','Bonanza Sur','LOC005',1),('BARRIO550','Caracoli','LOC005',1),('BARRIO551','Casa Loma II','LOC005',1),('BARRIO552','Casagrande','LOC005',1),('BARRIO553','Casaloma','LOC005',1),('BARRIO554','Casavianca','LOC005',1),('BARRIO555','Conjunto Residencial La Valvanera','LOC005',1),('BARRIO556','Cooperativa Ismael Perdomo','LOC005',1),('BARRIO557','El Cerro Del Diamante','LOC005',1),('BARRIO558','El Ensueño','LOC005',1),('BARRIO559','El Peñon Del Cortijo','LOC005',1),('BARRIO560','El Porvenir De La Estancia','LOC005',1),('BARRIO561','El Porvenir II Etapa','LOC005',1),('BARRIO562','El Porvenir Zona C','LOC005',1),('BARRIO563','El Rincon Del Porvenir','LOC005',1),('BARRIO564','El Rosal','LOC005',1),('BARRIO565','Espinos I','LOC005',1),('BARRIO566','Espinos III Sector','LOC005',1),('BARRIO567','Galicia','LOC005',1),('BARRIO568','Ismael Perdomo','LOC005',1),('BARRIO569','La Carbonera','LOC005',1),('BARRIO570','La Carbonera II','LOC005',1),('BARRIO571','La Estancia','LOC005',1),('BARRIO572','La Primavera','LOC005',1),('BARRIO573','La Union - Divino Niño','LOC005',1),('BARRIO574','Los Tres Reyes - I Etapa','LOC005',1),('BARRIO575','Maria Cano','LOC005',1),('BARRIO576','Mirador De La Estancia','LOC005',1),('BARRIO577','Mirador De La Primavera','LOC005',1),('BARRIO578','Peñon Del Cortijo III Sector','LOC005',1),('BARRIO579','Perdomo Alto','LOC005',1),('BARRIO580','Primavera Sur-Occ.','LOC005',1),('BARRIO581','Proyecto Rafael Escamilla','LOC005',1),('BARRIO582','Rincon De Galicia','LOC005',1),('BARRIO583','Rincon De La Estancia','LOC005',1),('BARRIO584','Rincon De La Valvanera','LOC005',1),('BARRIO585','San Antonio Del Mirador','LOC005',1),('BARRIO586','San Isidro','LOC005',1),('BARRIO587','San Isidro II','LOC005',1),('BARRIO588','San Isidro Sector Carboneras','LOC005',1),('BARRIO589','San Isidro Sector Cerrito I','LOC005',1),('BARRIO590','San Isidro Sector Cerrito II','LOC005',1),('BARRIO591','San Isidro Sector Cerrito III','LOC005',1),('BARRIO592','San Rafael Del Alto De La Estancia','LOC005',1),('BARRIO593','Santa Viviana','LOC005',1),('BARRIO594','Santa Viviana - Sect.Vista Hermosa','LOC005',1),('BARRIO595','Santo Domingo','LOC005',1),('BARRIO596','Sierra Morena','LOC005',1),('BARRIO597','Tres Reyes II Sector','LOC005',1),('BARRIO598','Urb. Balmoral Rincon De La Valvanera','LOC005',1),('BARRIO599','Mexico','LOC005',1),('BARRIO600','Mirador Nutibara','LOC005',1),('BARRIO601','Naciones Unidas - Chaparro','LOC005',1),('BARRIO602','Naciones Unidas - Sta Rosa','LOC005',1),('BARRIO603','Nueva Colombia','LOC005',1),('BARRIO604','Rocio Altos Del Sur','LOC005',1),('BARRIO605','San Luis Altos De Jalisco','LOC005',1),('BARRIO606','Tabor-Altaloma','LOC005',1),('BARRIO607','Tierra Linda','LOC005',1),('BARRIO608','Urbanizacion Compartir','LOC005',1),('BARRIO609','Urbanizacion El Preciso','LOC005',1),('BARRIO610','Urbanizacion Kalamary','LOC005',1),('BARRIO611','Urbanizacion La Alameda','LOC005',1),('BARRIO612','Urbanizacion La Escala','LOC005',1),('BARRIO613','Urbanizacion Las Quintas Del Sur','LOC005',1),('BARRIO614','Urbanizacion La Serrania Del Sur','LOC005',1),('BARRIO615','Villa Gloria','LOC005',1),('BARRIO616','Villa Gloria-Las Manitas','LOC005',1),('BARRIO617','Villas Del Diamante','LOC005',1),('BARRIO618','Villas Del Progreso','LOC005',1),('BARRIO619','Vista Hermosa','LOC005',1),('BARRIO620','Vista Hermosa Mz.77A,79A,81A,82,82A,84A','LOC005',1),('BARRIO621','Vista Hermosa Sector Capri','LOC005',1),('BARRIO622','Vista Hermosa Sector San Carlos Y El Triangulo','LOC005',1),('BARRIO623','Urb. El Arroyuelo-Predio El Almacen','LOC005',1),('BARRIO624','Urb. El Ensueño','LOC005',1),('BARRIO625','Urb. Rincon De La Valvanera Mz.7','LOC005',1),('BARRIO626','Urbanizacion Balmoral II','LOC005',1),('BARRIO627','Urbanizacion Barlovento','LOC005',1),('BARRIO628','Urbanizacion Calabria','LOC005',1),('BARRIO629','Urbanizacion Galicia','LOC005',1),('BARRIO630','Urbanizacion India Catalina','LOC005',1),('BARRIO631','Urbanizacion La Estancia','LOC005',1),('BARRIO632','Urbanizacion La Llanada','LOC005',1),('BARRIO633','Urbanizacion La Riviera Del Sur','LOC005',1),('BARRIO634','Urbanizacion Las Huertas','LOC005',1),('BARRIO635','Urbanizacion Peñon Del Cortijo','LOC005',1),('BARRIO636','Arborizadora Alta','LOC005',1),('BARRIO637','Bellavista','LOC005',1),('BARRIO638','Empresa Comunitaria Manuela Beltran','LOC005',1),('BARRIO639','Florida Sur Alto','LOC005',1),('BARRIO640','Jerusalen','LOC005',1),('BARRIO641','Jerusalen Sector Bellavista - La Y','LOC005',1),('BARRIO642','Jerusalen Sector El Plan','LOC005',1),('BARRIO643','Jerusalen Sector La Isla','LOC005',1),('BARRIO644','Jerusalen Sector Las Brisas','LOC005',1),('BARRIO645','Jerusalen Sector Media Loma','LOC005',1),('BARRIO646','Jerusalen Sector Nueva Argentina','LOC005',1),('BARRIO647','Jerusalen Sector Paraiso','LOC005',1),('BARRIO648','Jerusalen Sector Plan Canteras','LOC005',1),('BARRIO649','Jerusalen Sector Potosi','LOC005',1),('BARRIO650','Jerusalen Sector Pradera - La Esperanza','LOC005',1),('BARRIO651','Jerusalen Sector Santa Rosita - Las Vegas','LOC005',1),('BARRIO652','Jerusalen Sector Tanque Laguna','LOC005',1),('BARRIO653','La Pradera','LOC005',1),('BARRIO654','Las Brisas','LOC005',1),('BARRIO655','Las Vegas De Potosi','LOC005',1),('BARRIO656','Potosi','LOC005',1),('BARRIO657','Urb. Bosques De Candelaria','LOC005',1),('BARRIO658','Urb. Candelaria La Nueva II Sector','LOC005',1),('BARRIO659','Urbanizacion La Milagrosa','LOC005',1),('BARRIO660','Verona','LOC005',1),('BARRIO661','Villa Candelaria Antes San Simon I, II Etapa','LOC005',1),('BARRIO662','Villas De Bolivar','LOC005',1),('BARRIO663','Acapulco','LOC006',1),('BARRIO664','Bellavista Occidental','LOC006',1),('BARRIO665','Bonanza','LOC006',1),('BARRIO666','Bosque Popular','LOC006',1),('BARRIO667','Cataluña','LOC006',1),('BARRIO668','Ciudad De Honda','LOC006',1),('BARRIO669','El Dorado San Joaquín','LOC006',1),('BARRIO670','El Guali','LOC006',1),('BARRIO671','El Laurel','LOC006',1),('BARRIO672','El Paseo','LOC006',1),('BARRIO673','Estrada','LOC006',1),('BARRIO674','La Cabaña','LOC006',1),('BARRIO675','La Estradita','LOC006',1),('BARRIO676','La Europa','LOC006',1),('BARRIO677','La Marcela','LOC006',1),('BARRIO678','La Reliquia','LOC006',1),('BARRIO679','Las Ferias','LOC006',1),('BARRIO680','Metropolis','LOC006',1),('BARRIO681','Palo Blanco','LOC006',1),('BARRIO682','San Joaquín','LOC006',1),('BARRIO683','Santo Domingo','LOC006',1),('BARRIO684','Andalucia','LOC006',1),('BARRIO685','Bochica','LOC006',1),('BARRIO686','Ciudad Bachue','LOC006',1),('BARRIO687','Copetroco La Tropical','LOC006',1),('BARRIO688','El Portal Del Rio','LOC006',1),('BARRIO689','La Española','LOC006',1),('BARRIO690','La Palestina','LOC006',1),('BARRIO691','La Serena','LOC006',1),('BARRIO692','Los Cerecitos','LOC006',1),('BARRIO693','Los Cerezos','LOC006',1),('BARRIO694','Luis Carlos Galan','LOC006',1),('BARRIO695','Meissen - Sidauto','LOC006',1),('BARRIO696','Minuto De Dios','LOC006',1),('BARRIO697','Morisco','LOC006',1),('BARRIO698','Paris Gaitan','LOC006',1),('BARRIO699','Primavera Norte','LOC006',1),('BARRIO700','Quirigua','LOC006',1),('BARRIO701','Boyaca','LOC006',1),('BARRIO702','El Carmelo','LOC006',1),('BARRIO703','El Refugio','LOC006',1),('BARRIO704','Florencia','LOC006',1),('BARRIO705','Florida Blanca','LOC006',1),('BARRIO706','La Almeria','LOC006',1),('BARRIO707','La Granja','LOC006',1),('BARRIO708','La Soledad Norte','LOC006',1),('BARRIO709','Los Pinos Florencia','LOC006',1),('BARRIO710','Maratu','LOC006',1),('BARRIO711','Paris','LOC006',1),('BARRIO712','Santa Helenita','LOC006',1),('BARRIO713','Santa Maria Del Lago','LOC006',1),('BARRIO714','Santa Rosita','LOC006',1),('BARRIO715','Tabora','LOC006',1),('BARRIO716','Veracruz','LOC006',1),('BARRIO717','Zarzamora','LOC006',1),('BARRIO718','El Encanto','LOC006',1),('BARRIO719','El Lujan','LOC006',1),('BARRIO720','El Real','LOC006',1),('BARRIO721','Los Monjes','LOC006',1),('BARRIO722','Normandia','LOC006',1),('BARRIO723','Normandia Occidental','LOC006',1),('BARRIO724','San Ignacio','LOC006',1),('BARRIO725','San Marcos','LOC006',1),('BARRIO726','Santa Cecilia','LOC006',1),('BARRIO727','Villa Luz','LOC006',1),('BARRIO728','Bochica II','LOC006',1),('BARRIO729','Bolivia','LOC006',1),('BARRIO730','Ciudadela Colsubsidio','LOC006',1),('BARRIO731','El Cortijo','LOC006',1),('BARRIO732','El Dorado','LOC006',1),('BARRIO733','Bosques De Mariana','LOC006',1),('BARRIO734','Alamos','LOC006',1),('BARRIO735','Alamos Norte','LOC006',1),('BARRIO736','El Cedro','LOC006',1),('BARRIO737','Garces Navas','LOC006',1),('BARRIO738','Los Angeles','LOC006',1),('BARRIO739','Molinos De Viento','LOC006',1),('BARRIO740','Plazuelas Del Virrey','LOC006',1),('BARRIO741','San Basilio','LOC006',1),('BARRIO742','Santa Monica','LOC006',1),('BARRIO743','Villa Amalia','LOC006',1),('BARRIO744','Villa Sagrario','LOC006',1),('BARRIO745','Villas De Granada','LOC006',1),('BARRIO746','Villas De Madrigal','LOC006',1),('BARRIO747','Villas El Dorado San Antonio','LOC006',1),('BARRIO748','Alameda','LOC006',1),('BARRIO749','Danubio Centauros','LOC006',1),('BARRIO750','El Cedro','LOC006',1),('BARRIO751','El Mirador','LOC006',1),('BARRIO752','El Muelle','LOC006',1),('BARRIO753','El Palmar','LOC006',1),('BARRIO754','El Triangulo','LOC006',1),('BARRIO755','El Verdun','LOC006',1),('BARRIO756','Engativa Centro','LOC006',1),('BARRIO757','Granjas El Dorado','LOC006',1),('BARRIO758','La Cabaña','LOC006',1),('BARRIO759','La Esperanza','LOC006',1),('BARRIO760','La Faena','LOC006',1),('BARRIO761','La Riviera','LOC006',1),('BARRIO762','La Tortigua','LOC006',1),('BARRIO763','Las Mercedes','LOC006',1),('BARRIO764','Las Palmas','LOC006',1),('BARRIO765','Linterama','LOC006',1),('BARRIO766','Los Laureles','LOC006',1),('BARRIO767','Los Laureles Sabanas El Dorado','LOC006',1),('BARRIO768','Marandu','LOC006',1),('BARRIO769','Porvenir','LOC006',1),('BARRIO770','Puerto Amor Playas Del Jaboque','LOC006',1),('BARRIO771','San Antonio Norte','LOC006',1),('BARRIO772','San Basilio','LOC006',1),('BARRIO773','San Jose Obrero','LOC006',1),('BARRIO774','Santa Librada','LOC006',1),('BARRIO775','Villa Claverty II','LOC006',1),('BARRIO776','Villa Constanza','LOC006',1),('BARRIO777','Villa El Dorado Norte','LOC006',1),('BARRIO778','Villa Gladys','LOC006',1),('BARRIO779','Villa Mary','LOC006',1),('BARRIO780','Villa Sandra','LOC006',1),('BARRIO781','Villa Teresita','LOC006',1),('BARRIO782','Villas El Dorado San Antonio II Sector','LOC006',1),('BARRIO783','Viña Del Mar','LOC006',1),('BARRIO784','El Salitre Luis Maria Fernandez','LOC006',1),('BARRIO785','San Ignacio','LOC006',1),('BARRIO786','Los Alamos','LOC006',1),('BARRIO788','Arabia','LOC007',1),('BARRIO789','Atahualpa','LOC007',1),('BARRIO790','Bahia Solano','LOC007',1),('BARRIO791','Batavia','LOC007',1),('BARRIO792','Belen','LOC007',1),('BARRIO793','Betania','LOC007',1),('BARRIO794','Centenario','LOC007',1),('BARRIO795','Cofradia','LOC007',1),('BARRIO796','El Carmen','LOC007',1),('BARRIO797','El Cuco','LOC007',1),('BARRIO798','El Cuco (La Estancia)','LOC007',1),('BARRIO799','El Guadual','LOC007',1),('BARRIO800','El Jordan','LOC007',1),('BARRIO801','El Pedregal','LOC007',1),('BARRIO802','El Rubi','LOC007',1),('BARRIO803','El Tapete','LOC007',1),('BARRIO804','Ferrocaja','LOC007',1),('BARRIO805','Flandes','LOC007',1),('BARRIO806','Fontibon Centro','LOC007',1),('BARRIO807','La Cabaña','LOC007',1),('BARRIO808','La Giralda','LOC007',1),('BARRIO809','La Laguna','LOC007',1),('BARRIO810','Las Flores','LOC007',1),('BARRIO811','Palestina','LOC007',1),('BARRIO812','Rincon Santo','LOC007',1),('BARRIO813','Salamanca','LOC007',1),('BARRIO814','San Pedro Los Robles','LOC007',1),('BARRIO815','Torcoroma','LOC007',1),('BARRIO816','Unidad Residencial Montecarlo','LOC007',1),('BARRIO817','Valle Verde','LOC007',1),('BARRIO818','Veracruz','LOC007',1),('BARRIO819','Versalles','LOC007',1),('BARRIO820','Villa Beatriz','LOC007',1),('BARRIO821','Villa Carmenza','LOC007',1),('BARRIO822','Villemar','LOC007',1),('BARRIO823','Ambalema','LOC007',1),('BARRIO824','Bohios','LOC007',1),('BARRIO825','El Portal','LOC007',1),('BARRIO826','El Refugio','LOC007',1),('BARRIO827','El Triangulo','LOC007',1),('BARRIO828','Florencia','LOC007',1),('BARRIO829','Jerico','LOC007',1),('BARRIO830','La Aldea','LOC007',1),('BARRIO831','La Estacion','LOC007',1),('BARRIO832','La Perla','LOC007',1),('BARRIO833','La Zelfita','LOC007',1),('BARRIO834','Las Brisas','LOC007',1),('BARRIO835','Prados De La Alameda','LOC007',1),('BARRIO836','Puente Grande','LOC007',1),('BARRIO837','San Pablo','LOC007',1),('BARRIO838','Selva Dorada','LOC007',1),('BARRIO839','Villa Liliana','LOC007',1),('BARRIO840','Moravia','LOC007',1),('BARRIO841','Kazandra','LOC007',1),('BARRIO842','Carlos Lleras','LOC007',1),('BARRIO843','La Esperanza Norte','LOC007',1),('BARRIO844','Salitre Nor - Occidental','LOC007',1),('BARRIO845','El Franco','LOC007',1),('BARRIO846','Granjas De Techo','LOC007',1),('BARRIO847','Montevideo','LOC007',1),('BARRIO848','Paraiso Bavaria','LOC007',1),('BARRIO849','Vision Semindustrial','LOC007',1),('BARRIO850','Bosque De Modelia','LOC007',1),('BARRIO851','Baleares','LOC007',1),('BARRIO852','Capellania','LOC007',1),('BARRIO853','El Rincon De Modelia','LOC007',1),('BARRIO854','Fuentes Del Dorado','LOC007',1),('BARRIO855','La Esperanza','LOC007',1),('BARRIO856','Mallorca','LOC007',1),('BARRIO857','Modelia','LOC007',1),('BARRIO858','Modelia Occidental','LOC007',1),('BARRIO859','Santa Cecilia','LOC007',1),('BARRIO860','Tarragona','LOC007',1),('BARRIO861','El Jardin','LOC007',1),('BARRIO862','La Rosita','LOC007',1),('BARRIO863','Puerta De Teja','LOC007',1),('BARRIO864','San Jose','LOC007',1),('BARRIO865','Veracruz','LOC007',1),('BARRIO866','El Bogotano','LOC007',1),('BARRIO867','Agrupacion Pio X','LOC008',1),('BARRIO868','Agrupacion Multifamiliar Villa Emilia','LOC008',1),('BARRIO869','Alferez Real','LOC008',1),('BARRIO870','Americas Central','LOC008',1),('BARRIO871','Americas Occidental I, II Y III Etapa','LOC008',1),('BARRIO872','Antiguo Hipodromo De Techo II Etapa','LOC008',1),('BARRIO873','Carvajal II Sector','LOC008',1),('BARRIO874','Centroamericas','LOC008',1),('BARRIO875','Ciudad Kennedy','LOC008',1),('BARRIO876','Conjunto Res. El Rincon De Mandalay','LOC008',1),('BARRIO877','Floresta Sur','LOC008',1),('BARRIO878','Fundadores','LOC008',1),('BARRIO879','Glorieta De Las Americas','LOC008',1),('BARRIO880','Hipotecho','LOC008',1),('BARRIO881','Igualdad I Sector','LOC008',1),('BARRIO882','Igualdad II Sector','LOC008',1),('BARRIO883','La Floresta','LOC008',1),('BARRIO884','La Igualdad','LOC008',1),('BARRIO885','La Llanura','LOC008',1),('BARRIO886','La Llanura Manzana P','LOC008',1),('BARRIO887','Las Americas','LOC008',1),('BARRIO888','Las Americas Sector Galan','LOC008',1),('BARRIO889','Los Sauces','LOC008',1),('BARRIO890','Mandalay Etapa A Sector II','LOC008',1),('BARRIO891','Mandalay I Sector','LOC008',1),('BARRIO892','Marsella III Sector','LOC008',1),('BARRIO893','Multifamiliares Villa Adriana Mz. H','LOC008',1),('BARRIO894','Nueva Marsella I, II Y III Sector','LOC008',1),('BARRIO895','Provivienda Oriental','LOC008',1),('BARRIO896','Santa Rosa De Carvajal','LOC008',1),('BARRIO897','Urb. Los Laureles (Sauces-Robles)','LOC008',1),('BARRIO898','Villa Adriana','LOC008',1),('BARRIO899','Villa Claudia','LOC008',1),('BARRIO901','Alq. De La Fragua Sect. El Paraiso','LOC008',1),('BARRIO902','Alquerias De La Fragua','LOC008',1),('BARRIO903','Alquerias De La Fragua Villa Nueva','LOC008',1),('BARRIO904','Alquerias De La Fragua, Sec. Santa Yolanda','LOC008',1),('BARRIO905','Bombay','LOC008',1),('BARRIO906','Carimagua I Sector','LOC008',1),('BARRIO907','Carvajal','LOC008',1),('BARRIO908','Carvajal Osorio','LOC008',1),('BARRIO909','Carvajal Techo I Sector','LOC008',1),('BARRIO910','Condado El Rey','LOC008',1),('BARRIO911','Delicias','LOC008',1),('BARRIO912','Desarrollo Nueva York','LOC008',1),('BARRIO913','El Pencil','LOC008',1),('BARRIO914','El Progreso I Y II Sector','LOC008',1),('BARRIO915','El Triangulo','LOC008',1),('BARRIO916','Floralia I Y II Sector','LOC008',1),('BARRIO917','Gerona','LOC008',1),('BARRIO918','Guadalupe','LOC008',1),('BARRIO919','La Campiña','LOC008',1),('BARRIO920','La Chucua','LOC008',1),('BARRIO921','Las Torres','LOC008',1),('BARRIO922','Los Cristales','LOC008',1),('BARRIO923','Lucerna','LOC008',1),('BARRIO924','Milenta II Y III Sector','LOC008',1),('BARRIO925','Multifamiliar Carimagua','LOC008',1),('BARRIO926','Nueva York','LOC008',1),('BARRIO927','Provivienda','LOC008',1),('BARRIO928','Provivienda Occidental','LOC008',1),('BARRIO929','Salvador Allende','LOC008',1),('BARRIO930','San Andres','LOC008',1),('BARRIO931','San Andres II Sector','LOC008',1),('BARRIO932','Super Manzana 6A','LOC008',1),('BARRIO933','Tayrona Comercial','LOC008',1),('BARRIO934','Urb. Nueva Delicias','LOC008',1),('BARRIO935','Urb. Renania (Antes La Chucua)','LOC008',1),('BARRIO936','Urbanizacion Carvajal','LOC008',1),('BARRIO937','Urbanizacion Las Delicias','LOC008',1),('BARRIO938','Valencia La Chucua','LOC008',1),('BARRIO939','Villa Nueva','LOC008',1),('BARRIO940','Aloha Sector Norte','LOC008',1),('BARRIO941','Agrupacion De Vivienda Pio XII','LOC008',1),('BARRIO942','Andalucia','LOC008',1),('BARRIO943','Andalucia II Sector','LOC008',1),('BARRIO944','Bavaria Techo II Sector, I Y II Etapa','LOC008',1),('BARRIO945','Bosques De Castilla','LOC008',1),('BARRIO946','Ciudad Don Bosco','LOC008',1),('BARRIO947','Ciudad Favidi','LOC008',1),('BARRIO948','Ciudad Techo 1','LOC008',1),('BARRIO949','El Castillo','LOC008',1),('BARRIO950','El Condado De La Paz','LOC008',1),('BARRIO951','El Portal De Las Americas','LOC008',1),('BARRIO952','El Rincon De Castilla','LOC008',1),('BARRIO953','El Rincon De Los Angeles','LOC008',1),('BARRIO954','El Tintal','LOC008',1),('BARRIO955','El Vergel','LOC008',1),('BARRIO956','El Vergel Lote 4','LOC008',1),('BARRIO957','El Vergel Occidental','LOC008',1),('BARRIO958','Lagos De Castilla','LOC008',1),('BARRIO959','Las Dos Avenidas I Etapa','LOC008',1),('BARRIO960','Las Dos Avenidas II Etapa','LOC008',1),('BARRIO961','Monterrey','LOC008',1),('BARRIO962','Multifamiliares El Ferrol','LOC008',1),('BARRIO963','Nuestra Señora De La Paz','LOC008',1),('BARRIO964','Osorio','LOC008',1),('BARRIO965','Oviedo','LOC008',1),('BARRIO966','Pio XII','LOC008',1),('BARRIO967','San Jose Occidental','LOC008',1),('BARRIO968','San Juan Del Castillo','LOC008',1),('BARRIO969','Santa Catalina Sector I Y II','LOC008',1),('BARRIO970','Santa Cecilia','LOC008',1),('BARRIO971','Urb. Castilla','LOC008',1),('BARRIO972','Urb. Castilla Los Madriles','LOC008',1),('BARRIO973','Urbanizacion Bavaria','LOC008',1),('BARRIO974','Urbanizacion Castilla La Nueva','LOC008',1),('BARRIO975','Urbanizacion Castilla Los Mandriles','LOC008',1),('BARRIO976','Urbanizacion Castilla Real','LOC008',1),('BARRIO977','Santa Paz-Santa Elvira','LOC008',1),('BARRIO978','Vereda El Tintal','LOC008',1),('BARRIO979','Urbanizacion Unir Uno (Predio Calandaima)','LOC008',1),('BARRIO980','Calandaima','LOC008',1),('BARRIO982','Galan','LOC008',1),('BARRIO983','Osorio','LOC008',1),('BARRIO984','Santa Fe Del Tintal','LOC008',1),('BARRIO985','Tintala','LOC008',1),('BARRIO986','Amparo Cañizares','LOC008',1),('BARRIO987','Chucua De La Vaca','LOC008',1),('BARRIO988','El Amparo','LOC008',1),('BARRIO989','El Llanito','LOC008',1),('BARRIO990','El Olivo','LOC008',1),('BARRIO991','El Portal De Patio Bonito','LOC008',1),('BARRIO992','El Saucedal','LOC008',1),('BARRIO993','La Concordia','LOC008',1),('BARRIO994','La Esperanza','LOC008',1),('BARRIO995','La Maria','LOC008',1),('BARRIO996','Llano Grande','LOC008',1),('BARRIO997','Maria Paz','LOC008',1),('BARRIO998','Pinar Del Rio','LOC008',1),('BARRIO999','Pinar Del Rio II','LOC008',1);
/*!40000 ALTER TABLE `tbl_barrio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_categoria_ambiental`
--

DROP TABLE IF EXISTS `tbl_categoria_ambiental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_categoria_ambiental` (
  `id_categoria` varchar(10) NOT NULL,
  `nombre_categoria` varchar(100) NOT NULL,
  `estado_categoria_ambiental` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_categoria_ambiental`
--

LOCK TABLES `tbl_categoria_ambiental` WRITE;
/*!40000 ALTER TABLE `tbl_categoria_ambiental` DISABLE KEYS */;
INSERT INTO `tbl_categoria_ambiental` VALUES ('CAT001','Contaminación del aire',1),('CAT002','Contaminación del agua',1),('CAT003','Deforestación',1),('CAT004','Inundación',1),('CAT005','Pérdida de biodiversidad',1),('CAT006','Cambio climático',1),('CAT007','Residuos sólidos (Basuras)',1),('CAT008','Quema de residuos sólidos (Quema de Basuras',1),('CAT009','Tala de árboles',1),('CAT010','Pérdida de humedales',1),('CAT011','Ocupación informal de zonas',1),('CAT012','Erosión',1),('CAT013','Contaminación auditiva',1),('CAT014','Uso excesivo de plásticos',1),('CAT015','Incendios Forestales',1);
/*!40000 ALTER TABLE `tbl_categoria_ambiental` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_estado_ticket`
--

DROP TABLE IF EXISTS `tbl_estado_ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_estado_ticket` (
  `id_estado` varchar(10) NOT NULL,
  `nombre_estado` varchar(50) NOT NULL,
  PRIMARY KEY (`id_estado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_estado_ticket`
--

LOCK TABLES `tbl_estado_ticket` WRITE;
/*!40000 ALTER TABLE `tbl_estado_ticket` DISABLE KEYS */;
INSERT INTO `tbl_estado_ticket` VALUES ('EST001','Prioridad Alta'),('EST002','Pendiente'),('EST003','Abierto'),('EST004','En Proceso'),('EST005','En Espera'),('EST006','Resuelto'),('EST007','Cerrado'),('EST008','Rechazado'),('EST009','En revisión'),('EST010','Escalado'),('EST011','Cancelado por usuario');
/*!40000 ALTER TABLE `tbl_estado_ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_genero`
--

DROP TABLE IF EXISTS `tbl_genero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_genero` (
  `id_genero` int NOT NULL AUTO_INCREMENT,
  `nombre_genero` varchar(25) DEFAULT NULL,
  `estado_genero` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_genero`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_genero`
--

LOCK TABLES `tbl_genero` WRITE;
/*!40000 ALTER TABLE `tbl_genero` DISABLE KEYS */;
INSERT INTO `tbl_genero` VALUES (1,'Femenino',1),(2,'Masculino',1),(3,'No binario',1),(4,'Prefiero no decir',1),(5,'Otro',1);
/*!40000 ALTER TABLE `tbl_genero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_impacto_ambiental`
--

DROP TABLE IF EXISTS `tbl_impacto_ambiental`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_impacto_ambiental` (
  `id_impacto` varchar(10) NOT NULL,
  `tipo_impacto` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `estado_impacto_ambiental` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_impacto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_impacto_ambiental`
--

LOCK TABLES `tbl_impacto_ambiental` WRITE;
/*!40000 ALTER TABLE `tbl_impacto_ambiental` DISABLE KEYS */;
INSERT INTO `tbl_impacto_ambiental` VALUES ('IMPACTO001','Bajo','Impacto ambiental leve, sin efectos significativos.',1),('IMPACTO002','Moderado','Impacto ambiental moderado, efectos visibles pero manejables.',1),('IMPACTO003','Moderado-Alto','Impacto ambiental considerable, requiere atención para evitar mayor daño.',1),('IMPACTO004','Alto','Impacto ambiental severo, con efectos de largo plazo.',1),('IMPACTO005','Irreversible','Impacto ambiental crítico, efectos que no pueden ser revertidos.',1);
/*!40000 ALTER TABLE `tbl_impacto_ambiental` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_localidades`
--

DROP TABLE IF EXISTS `tbl_localidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_localidades` (
  `id_localidad` varchar(10) NOT NULL,
  `nombre_localidad` varchar(50) DEFAULT NULL,
  `estado_localidades` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_localidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_localidades`
--

LOCK TABLES `tbl_localidades` WRITE;
/*!40000 ALTER TABLE `tbl_localidades` DISABLE KEYS */;
INSERT INTO `tbl_localidades` VALUES ('LOC001','Antonio Nariño',1),('LOC002','Barrios Unidos',1),('LOC003','Bosa',1),('LOC004','Chapinero',1),('LOC005','Ciudad Bolívar',1),('LOC006','Engativá',1),('LOC007','Fontibón',1),('LOC008','Kennedy',1),('LOC009','La Candelaria',1),('LOC010','Los Mártires',1),('LOC011','Puente Aranda',1),('LOC012','Rafael Uribe Uribe',1),('LOC013','San Cristobal',1),('LOC014','Santa Fe',1),('LOC015','Suba',1),('LOC016','Sumapaz',1),('LOC017','Teusaquillo',1),('LOC018','Tunjuelito',1),('LOC019','Usme',1),('LOC020','Usaquen',1);
/*!40000 ALTER TABLE `tbl_localidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_persona`
--

DROP TABLE IF EXISTS `tbl_persona`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_persona` (
  `id_persona` int NOT NULL AUTO_INCREMENT,
  `nombre_persona` varchar(100) NOT NULL,
  `apellido_persona` varchar(100) NOT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `estado_persona` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_persona`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_persona`
--

LOCK TABLES `tbl_persona` WRITE;
/*!40000 ALTER TABLE `tbl_persona` DISABLE KEYS */;
INSERT INTO `tbl_persona` VALUES (2,'Margareth','Viloria',NULL,1),(3,'Oscar','Torres',NULL,1),(4,'Jeferson','Caviedes',NULL,1),(5,'Michelle','Cordova ',NULL,1),(6,'Luz ','García',NULL,1);
/*!40000 ALTER TABLE `tbl_persona` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_respuesta_ticket`
--

DROP TABLE IF EXISTS `tbl_respuesta_ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_respuesta_ticket` (
  `id_respuesta` int NOT NULL AUTO_INCREMENT,
  `id_ticket` int DEFAULT NULL,
  `id_persona` int DEFAULT NULL,
  `respuesta` text NOT NULL,
  `fecha_respuesta` datetime NOT NULL,
  `estado_respuesta_ticket` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_respuesta`),
  KEY `id_ticket` (`id_ticket`),
  KEY `id_persona` (`id_persona`),
  CONSTRAINT `tbl_respuesta_ticket_ibfk_1` FOREIGN KEY (`id_ticket`) REFERENCES `tbl_tickets` (`id_ticket`),
  CONSTRAINT `tbl_respuesta_ticket_ibfk_2` FOREIGN KEY (`id_persona`) REFERENCES `tbl_persona` (`id_persona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_respuesta_ticket`
--

LOCK TABLES `tbl_respuesta_ticket` WRITE;
/*!40000 ALTER TABLE `tbl_respuesta_ticket` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_respuesta_ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_rol`
--

DROP TABLE IF EXISTS `tbl_rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(50) DEFAULT NULL,
  `descripcion_rol` text,
  `tipo_rol` varchar(50) DEFAULT NULL,
  `estado_rol` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_rol`
--

LOCK TABLES `tbl_rol` WRITE;
/*!40000 ALTER TABLE `tbl_rol` DISABLE KEYS */;
INSERT INTO `tbl_rol` VALUES (1,'Usuario común','Rol básico con acceso limitado a funcionalidades generales.','Básico',1),(2,'Administrador','Rol con acceso completo a todas las funcionalidades del sistema.','Básico',1),(3,'Autoridad','Rol con acceso a funcionalidades administrativas y de supervisión ambiental.','Básico',1),(4,'Administrador Ambiental','Responsable de gestionar todo el sistema ambiental y supervisar las políticas y acciones.','Autoridad',1),(5,'Inspector Ambiental','Encargado de revisar y controlar el cumplimiento de normativas ambientales.','Autoridad',1),(6,'Técnico de Impacto Ambiental','Responsable de realizar estudios y análisis sobre los impactos ambientales.','Autoridad',1),(7,'Gestor de Residuos','Encargado de la gestión de residuos y la implementación de estrategias para reducir la contaminación.','Autoridad',1),(8,'Coordinador de Proyectos Ambientales','Supervisar y coordinar proyectos relacionados con la conservación del medio ambiente.','Autoridad',1),(9,'Consultor Ambiental','Proporcionar asesoría en cuestiones ambientales a empresas y gobiernos.','Autoridad',1),(10,'Oficial de Seguridad Ambiental','Responsable de la seguridad y protección del medio ambiente en situaciones de emergencia.','Autoridad',1),(11,'Responsable de Biodiversidad','Encargado de la protección y promoción de la biodiversidad en un área específica.','Autoridad',1),(12,'Autoridad Local Ambiental','Representante de las autoridades gubernamentales locales encargados de la supervisión ambiental en áreas locales.','Autoridad',1),(13,'Funcionario de la Autoridad Ambiental Nacional','Persona de alto rango en una agencia gubernamental encargada de la regulación y protección del medio ambiente a nivel nacional.','Autoridad',1),(14,'Policía Ambiental','Encargado de hacer cumplir las leyes ambientales y de seguridad, y gestionar emergencias relacionadas con el medio ambiente.','Autoridad',1),(15,'Bombero Ambiental','Encargado de responder a emergencias ambientales, como incendios forestales o accidentes relacionados con sustancias tóxicas.','Autoridad',1),(16,'Coordinador de Emergencias Ambientales','Responsable de coordinar las operaciones de emergencia en situaciones de crisis ambiental.','Autoridad',1),(17,'Agente de Protección Civil','Responsable de la protección de la población y el medio ambiente en situaciones de emergencia.','Autoridad',1),(18,'Técnico en Manejo de Incendios Forestales','Encargado de controlar y mitigar incendios en zonas forestales y áreas protegidas.','Autoridad',1),(19,'Oficial de Emergencias Ambientales','Trabaja en la respuesta inmediata a desastres ambientales o accidentes graves que afecten al medio ambiente y la población.','Autoridad',1),(20,'Rescatista Ambiental','Especializado en rescates durante situaciones de desastre ambiental, como inundaciones, deslizamientos o accidentes con sustancias peligrosas.','Autoridad',1);
/*!40000 ALTER TABLE `tbl_rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_severidad`
--

DROP TABLE IF EXISTS `tbl_severidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_severidad` (
  `id_severidad` varchar(10) NOT NULL,
  `nivel_severidad` varchar(50) NOT NULL,
  `estado_severidad` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_severidad`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_severidad`
--

LOCK TABLES `tbl_severidad` WRITE;
/*!40000 ALTER TABLE `tbl_severidad` DISABLE KEYS */;
INSERT INTO `tbl_severidad` VALUES ('SEV001','Leve',1),('SEV002','Moderado',1),('SEV003','Grave',1),('SEV004','Crítico',1),('SEV005','Emergencia',1),('SEV006','Moderado-Alto',1),('SEV007','Sospechoso',1);
/*!40000 ALTER TABLE `tbl_severidad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_tickets`
--

DROP TABLE IF EXISTS `tbl_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_tickets` (
  `id_ticket` int NOT NULL AUTO_INCREMENT,
  `descripcion` text NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `id_categoria` varchar(10) DEFAULT NULL,
  `id_severidad` varchar(10) DEFAULT NULL,
  `id_estado` varchar(10) DEFAULT NULL,
  `id_localidad` varchar(10) DEFAULT NULL,
  `id_impacto` varchar(10) DEFAULT NULL,
  `id_persona` int DEFAULT NULL,
  `estado_tickets` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_ticket`),
  KEY `id_impacto` (`id_impacto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_severidad` (`id_severidad`),
  KEY `id_estado` (`id_estado`),
  KEY `id_localidad` (`id_localidad`),
  KEY `id_persona` (`id_persona`),
  CONSTRAINT `tbl_tickets_ibfk_1` FOREIGN KEY (`id_impacto`) REFERENCES `tbl_impacto_ambiental` (`id_impacto`),
  CONSTRAINT `tbl_tickets_ibfk_2` FOREIGN KEY (`id_categoria`) REFERENCES `tbl_categoria_ambiental` (`id_categoria`),
  CONSTRAINT `tbl_tickets_ibfk_3` FOREIGN KEY (`id_severidad`) REFERENCES `tbl_severidad` (`id_severidad`),
  CONSTRAINT `tbl_tickets_ibfk_4` FOREIGN KEY (`id_estado`) REFERENCES `tbl_estado_ticket` (`id_estado`),
  CONSTRAINT `tbl_tickets_ibfk_5` FOREIGN KEY (`id_localidad`) REFERENCES `tbl_localidades` (`id_localidad`),
  CONSTRAINT `tbl_tickets_ibfk_6` FOREIGN KEY (`id_persona`) REFERENCES `tbl_persona` (`id_persona`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_tickets`
--

LOCK TABLES `tbl_tickets` WRITE;
/*!40000 ALTER TABLE `tbl_tickets` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_tipo_danno`
--

DROP TABLE IF EXISTS `tbl_tipo_danno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_tipo_danno` (
  `id_tipo_danno` varchar(10) NOT NULL,
  `nombre_tipo_danno` varchar(50) DEFAULT NULL,
  `descripcion` text,
  `id_categoria` varchar(10) DEFAULT NULL,
  `id_localidad` varchar(10) DEFAULT NULL,
  `id_impacto` varchar(10) DEFAULT NULL,
  `estado_tipo_danno` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_tipo_danno`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_localidad` (`id_localidad`),
  KEY `id_impacto` (`id_impacto`),
  CONSTRAINT `tbl_tipo_danno_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `tbl_categoria_ambiental` (`id_categoria`),
  CONSTRAINT `tbl_tipo_danno_ibfk_2` FOREIGN KEY (`id_localidad`) REFERENCES `tbl_localidades` (`id_localidad`),
  CONSTRAINT `tbl_tipo_danno_ibfk_3` FOREIGN KEY (`id_impacto`) REFERENCES `tbl_impacto_ambiental` (`id_impacto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_tipo_danno`
--

LOCK TABLES `tbl_tipo_danno` WRITE;
/*!40000 ALTER TABLE `tbl_tipo_danno` DISABLE KEYS */;
/*!40000 ALTER TABLE `tbl_tipo_danno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tbl_usuarios`
--

DROP TABLE IF EXISTS `tbl_usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbl_usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(100) NOT NULL,
  `id_persona` int NOT NULL,
  `estado_usuarios` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_usuario`),
  KEY `id_persona` (`id_persona`),
  CONSTRAINT `tbl_usuarios_ibfk_1` FOREIGN KEY (`id_persona`) REFERENCES `tbl_persona` (`id_persona`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tbl_usuarios`
--

LOCK TABLES `tbl_usuarios` WRITE;
/*!40000 ALTER TABLE `tbl_usuarios` DISABLE KEYS */;
INSERT INTO `tbl_usuarios` VALUES (1,'mviloriag','$2b$12$ZRXaI5KlHS5CVKAbOQxTKuAfAShVTTT8.cBWz0Umb9A8mNumZ/a3G',2,1),(2,'odtorresb','$2b$12$JtOGtuIwqYguOOJxEu94Tut5D4DNi6eWzeju3iaCsaV0qD.Y9TSXW',3,1),(3,'jacaviedesc','$2b$12$UjiA1PWxkpGHlNHXOtdYQ.fyK8av.4aULy4ckzccFIYRGO4RQrfV6',4,1),(4,'mdcordoval','$2b$12$Q7ehqsq3yuDSSG0Vj30GDOwlRKmerihvlq/qVkljisAirapTMLaMC',5,1),(5,'luz.garcia','$2b$12$YmvGzn7elHvHARqLfaKAm.ObNkVeo.QkGdIXN/QE6DeTRAXElNGoW',6,1);
/*!40000 ALTER TABLE `tbl_usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_ecorisk'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_adicional_persona`(
    IN p_direccion_persona VARCHAR(100),
    IN p_telefono_persona VARCHAR(25),
    IN p_correo_persona VARCHAR(100),
    IN p_id_genero INT,
    IN p_id_localidad VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_adicional_persona WHERE id_adicional_persona = p_id_adicional_persona) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El registro adicional no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_genero WHERE id_genero = p_id_genero) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El género especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    UPDATE tbl_adicional_persona
    SET
        direccion_persona = p_direccion_persona,
        telefono_persona = p_telefono_persona,
        correo_persona = p_correo_persona,
        id_genero = p_id_genero,
        id_localidad = p_id_localidad
    WHERE id_adicional_persona = p_id_adicional_persona;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_barrio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_barrio`(
    IN p_id_barrio VARCHAR(10),
    IN p_nombre_barrio VARCHAR(100),
    IN p_id_localidad VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_barrio WHERE id_barrio = p_id_barrio) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El barrio especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    UPDATE tbl_barrio
    SET nombre_barrio = p_nombre_barrio, id_localidad = p_id_localidad
    WHERE id_barrio = p_id_barrio;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_categoria_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_categoria_ambiental`(
    IN p_id_categoria VARCHAR(10),
    IN p_nombre_categoria VARCHAR(100)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la categoría con el ID especificado.';
    END IF;

    UPDATE tbl_categoria_ambiental
    SET nombre_categoria = p_nombre_categoria
    WHERE id_categoria = p_id_categoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_estado_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_estado_ticket`(
    IN p_id_estado VARCHAR(10),
    IN p_nombre_estado VARCHAR(50)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_estado_ticket WHERE id_estado = p_id_estado) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el estado con el ID especificado.';
    END IF;

    UPDATE tbl_estado_ticket
    SET nombre_estado = p_nombre_estado
    WHERE id_estado = p_id_estado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_genero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_genero`(
    IN p_id_genero INT,
    IN p_nombre_genero VARCHAR(25),
    IN p_estado_genero TINYINT(1)
)
BEGIN
    IF p_estado_genero IS NULL THEN
        SET p_estado_genero = 1;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_genero WHERE id_genero = p_id_genero) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El género especificado no existe.';
    END IF;

    UPDATE tbl_genero
    SET nombre_genero = p_nombre_genero,
        estado_genero = p_estado_genero
    WHERE id_genero = p_id_genero;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_impacto_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_impacto_ambiental`(
    IN p_id_impacto VARCHAR(10),
    IN p_tipo_impacto VARCHAR(255),
    IN p_descripcion TEXT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el impacto con el ID especificado.';
    END IF;

    UPDATE tbl_impacto_ambiental
    SET tipo_impacto = p_tipo_impacto,
        descripcion = p_descripcion
    WHERE id_impacto = p_id_impacto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_localidades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_localidades`(
    IN p_id_localidad VARCHAR(10),
    IN p_nombre_localidad VARCHAR(50)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM tbl_localidades 
        WHERE id_localidad = p_id_localidad AND estado = 1
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la localidad activa con el ID especificado.';
    END IF;

    UPDATE tbl_localidades
    SET nombre_localidad = p_nombre_localidad
    WHERE id_localidad = p_id_localidad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_persona`(
    IN p_nombre_persona VARCHAR(100),
    IN p_apellido_persona VARCHAR(100),
    IN p_fecha_nacimiento DATE
)
BEGIN
    UPDATE tbl_persona
    SET nombre_persona = p_nombre_persona,
        apellido_persona = p_apellido_persona,
        fecha_nacimiento = p_fecha_nacimiento
    WHERE id_persona = p_id_persona;
    
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la persona con el id especificado';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_respuesta_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_respuesta_ticket`(
    IN p_id_respuesta INT,
    IN p_respuesta TEXT,
    IN p_fecha_respuesta DATETIME
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_respuesta_ticket WHERE id_respuesta = p_id_respuesta) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La respuesta no existe.';
    END IF;

    UPDATE tbl_respuesta_ticket
    SET respuesta = p_respuesta,
        fecha_respuesta = p_fecha_respuesta
    WHERE id_respuesta = p_id_respuesta;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_rol`(
    IN p_id_rol INT,
    IN p_nombre_rol VARCHAR(50),
    IN p_descripcion_rol TEXT,
    IN p_estado_rol TINYINT(1)
)
BEGIN
    IF p_estado_rol IS NULL THEN
        SET p_estado_rol = 1;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_rol WHERE id_rol = p_id_rol) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El rol especificado no existe.';
    END IF;

    UPDATE tbl_rol
    SET nombre_rol = p_nombre_rol,
        descripcion_rol = p_descripcion_rol,
        estado_rol = p_estado_rol
    WHERE id_rol = p_id_rol;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_severidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_severidad`(
    IN p_id_severidad VARCHAR(10),
    IN p_nivel_severidad VARCHAR(50)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM tbl_severidad 
        WHERE id_severidad = p_id_severidad AND estado = 1
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la severidad activa con el ID especificado.';
    END IF;

    UPDATE tbl_severidad
    SET nivel_severidad = p_nivel_severidad
    WHERE id_severidad = p_id_severidad AND estado = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_tickets`(
    IN p_id_ticket INT,
    IN p_descripcion TEXT, 
    IN p_fecha_creacion DATETIME, 
    IN p_id_categoria VARCHAR(10), 
    IN p_id_severidad VARCHAR(10), 
    IN p_id_estado VARCHAR(10), 
    IN p_id_localidad VARCHAR(10), 
    IN p_id_impacto VARCHAR(10), 
    IN p_id_barrio VARCHAR(10), IN p_evidencia LONGBLOB
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_tickets WHERE id_ticket = p_id_ticket) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ticket con el ID especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La categoría especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_severidad WHERE id_severidad = p_id_severidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La severidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_estado_ticket WHERE id_estado = p_id_estado) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estado especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El impacto especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_barrio WHERE id_barrio = p_id_barrio) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El barrio especificado no existe.';
    END IF;

    UPDATE tbl_tickets
    SET descripcion = p_descripcion,
        fecha_creacion = p_fecha_creacion,
        id_categoria = p_id_categoria,
        id_severidad = p_id_severidad,
        id_estado = p_id_estado,
        id_localidad = p_id_localidad,
        id_impacto = p_id_impacto,
        id_persona = p_id_persona,
        id_barrio = p_id_barrio,
        id_evidencia = p_evidencia
    WHERE id_ticket = p_id_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_tipo_danno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_tipo_danno`(
    IN p_id_tipo_danno VARCHAR(10),
    IN p_nombre_tipo_danno VARCHAR(50),
    IN p_descripcion TEXT,
    IN p_id_categoria VARCHAR(10),
    IN p_id_localidad VARCHAR(10),
    IN p_id_impacto VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_tipo_danno WHERE id_tipo_danno = p_id_tipo_danno) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El tipo de daño especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La categoría especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El impacto especificado no existe.';
    END IF;

    UPDATE tbl_tipo_danno
    SET 
        nombre_tipo_danno = p_nombre_tipo_danno,
        descripcion = p_descripcion,
        id_categoria = p_id_categoria,
        id_localidad = p_id_localidad,
        id_impacto = p_id_impacto
    WHERE id_tipo_danno = p_id_tipo_danno AND estado = 1; 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizar_tbl_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_tbl_usuarios`(
    IN p_id_usuario INT,
    IN p_usuario VARCHAR(50),
    IN p_contrasena VARCHAR(255)
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM tbl_usuarios 
        WHERE id_usuario = p_id_usuario AND estado_usuarios = 1
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El usuario especificado no existe o está inactivo.';
    END IF;

    UPDATE tbl_usuarios
    SET 
        usuario = IFNULL(NULLIF(p_usuario, ''), usuario),
        contrasena = p_contrasena
    WHERE id_usuario = p_id_usuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_datos_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_datos_usuario`(IN p_id_usuario INT)
BEGIN
    SELECT 
        u.id_usuario,
        u.nombre_usuario,
        p.id_persona,
        p.nombres,
        p.apellidos,
        ap.correo
    FROM tbl_usuario u
    JOIN tbl_persona p ON u.id_persona = p.id_persona
    JOIN tbl_adicional_persona ap ON p.id_persona = ap.id_persona
    WHERE u.id_usuario = p_id_usuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_persona`(
    IN p_id_persona INT
)
BEGIN
    SELECT 
        p.id_persona, 
        p.nombre_persona, 
        p.apellido_persona, 
        p.fecha_nacimiento,
        ap.correo_persona
    FROM tbl_persona p
    JOIN tbl_adicional_persona ap ON p.id_persona = ap.id_persona
    WHERE p.id_persona = p_id_persona
      AND p.estado_persona = 1
      AND ap.estado_adicional_persona = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se encontró la persona activa con el id especificado';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_respuestas_por_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_respuestas_por_ticket`(
    IN p_id_ticket INT
)
BEGIN
    SELECT id_respuesta, id_ticket, id_persona, respuesta, fecha_respuesta
    FROM tbl_respuesta_ticket
    WHERE id_ticket = p_id_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_adicional_persona`(
    IN p_id_adicional_persona INT
)
BEGIN
    SELECT *
    FROM tbl_adicional_persona
    WHERE id_adicional_persona = p_id_adicional_persona AND estado_adicional_persona = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el registro con el ID especificado o está inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_barrio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_barrio`(
    IN p_id_barrio VARCHAR(10)
)
BEGIN
    SELECT 
        b.id_barrio,
        b.nombre_barrio,
        l.nombre_localidad AS localidad_perteneciente,
        b.id_localidad
    FROM 
        tbl_barrio b
    JOIN 
        tbl_localidades l ON b.id_localidad = l.id_localidad
    WHERE 
        b.id_barrio = p_id_barrio;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el barrio con el ID especificado.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_categoria_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_categoria_ambiental`(
    IN p_id_categoria VARCHAR(10)
)
BEGIN
    SELECT id_categoria, nombre_categoria
    FROM tbl_categoria_ambiental
    WHERE id_categoria = p_id_categoria;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la categoría con el ID especificado.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_estado_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_estado_ticket`(
    IN p_id_estado VARCHAR(10)
)
BEGIN
    SELECT id_estado, nombre_estado
    FROM tbl_estado_ticket
    WHERE id_estado = p_id_estado;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el estado con el ID especificado.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_genero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_genero`(
    IN p_nombre_genero VARCHAR(25)
)
BEGIN
    SELECT id_genero, nombre_genero
    FROM tbl_genero
    WHERE nombre_genero = p_nombre_genero AND estado_genero = 1
    LIMIT 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el género con el nombre especificado o está inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_impacto_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_impacto_ambiental`(
    IN p_id_impacto VARCHAR(10)
)
BEGIN
    SELECT id_impacto, tipo_impacto, descripcion
    FROM tbl_impacto_ambiental
    WHERE id_impacto = p_id_impacto;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el impacto con el ID especificado.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_localidades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_localidades`(
    IN p_nombre_localidad VARCHAR(50)
)
BEGIN
    SELECT id_localidad
    FROM tbl_localidades
    WHERE nombre_localidad = p_nombre_localidad AND estado = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la localidad activa con ese nombre.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_persona`(
    IN p_id_persona INT
)
BEGIN
    SELECT id_persona, nombre_persona, apellido_persona, fecha_nacimiento
    FROM tbl_persona
    WHERE id_persona = p_id_persona AND estado = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la persona activa con el id especificado';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_rol`(
    IN p_nombre_rol VARCHAR(50)
)
BEGIN
    SELECT id_rol
    FROM tbl_rol
    WHERE nombre_rol = p_nombre_rol AND estado_rol = 1
    LIMIT 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el rol con el nombre especificado o está inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_severidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_severidad`(
    IN p_id_severidad VARCHAR(10)
)
BEGIN
    SELECT id_severidad, nivel_severidad
    FROM tbl_severidad
    WHERE id_severidad = p_id_severidad AND estado = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró una severidad activa con ese ID.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_tickets`(
    IN p_id_ticket INT
)
BEGIN
    SELECT id_ticket, descripcion, fecha_creacion, id_categoria, id_severidad, id_estado, id_localidad, id_impacto, id_persona, id_barrio, evidencia
    FROM tbl_tickets
    WHERE id_ticket = p_id_ticket;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el ticket con el ID especificado.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tbl_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tbl_usuarios`(
    IN p_usuario VARCHAR(50)
)
BEGIN
    SELECT 
        id_usuario,
        usuario,
        contrasena,
        id_persona AS persona_id
    FROM tbl_usuarios
    WHERE usuario = p_usuario AND estado_usuarios = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Usuario no encontrado o inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_consultar_tipo_danno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_consultar_tipo_danno`(
    IN p_id_tipo_danno VARCHAR(10)
)
BEGIN
    SELECT id_tipo_danno, nombre_tipo_danno, descripcion, id_categoria, id_localidad, id_impacto
    FROM tbl_tipo_danno
    WHERE id_tipo_danno = p_id_tipo_danno
      AND estado = 1; 

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el tipo de daño con el ID especificado o está inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_adicional_persona`(
    IN p_id_adicional INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_adicional_persona WHERE id_adicional = p_id_adicional) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el dato adicional de persona con el ID especificado.';
    END IF;

    UPDATE tbl_adicional_persona
    SET estado_adicional_persona = 0
    WHERE id_adicional = p_id_adicional;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_barrio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_barrio`(
    IN p_id_barrio VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_barrio WHERE id_barrio = p_id_barrio) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el barrio con el ID especificado.';
    END IF;

    UPDATE tbl_barrio
    SET estado_barrio = 0
    WHERE id_barrio = p_id_barrio;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_categoria_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_categoria_ambiental`(
    IN p_id_categoria VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró la categoría con el ID especificado.';
    END IF;

    UPDATE tbl_categoria_ambiental
    SET estado_categoria_ambiental = 0  -- Cambio de "estado" a "estado_categoria_ambiental"
    WHERE id_categoria = p_id_categoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_estado_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_estado_ticket`(
    IN p_id_estado VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_estado_ticket WHERE id_estado = p_id_estado) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estado con el ID especificado no existe.';
    END IF;

    DELETE FROM tbl_estado_ticket WHERE id_estado = p_id_estado;
    
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pudo eliminar el estado, ya que no se encontró.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_genero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_genero`(
    IN p_id_genero VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_genero WHERE id_genero = p_id_genero) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el género con el ID especificado.';
    END IF;

    UPDATE tbl_genero
    SET estado_genero = 0
    WHERE id_genero = p_id_genero;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_impacto_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_impacto_ambiental`(
    IN p_id_impacto VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el impacto con el ID especificado.';
    END IF;

    UPDATE tbl_impacto_ambiental
    SET estado_impacto_ambiental = 0  -- Cambio de "estado" a "estado_impacto_ambiental"
    WHERE id_impacto = p_id_impacto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_localidades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_localidades`(
    IN p_id_localidad VARCHAR(10)
)
BEGIN
    UPDATE tbl_localidades
    SET estado_localidades = 0  -- Cambio de "estado" a "estado_localidades"
    WHERE id_localidad = p_id_localidad AND estado_localidades = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pudo eliminar: localidad no encontrada o ya estaba inactiva.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_persona`(
    IN p_id_persona INT
)
BEGIN
    UPDATE tbl_persona
    SET estado_persona = 0  -- Cambio de "estado" a "estado_persona"
    WHERE id_persona = p_id_persona;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pudo eliminar: persona no encontrada o ya estaba inactiva';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_respuesta_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_respuesta_ticket`(
    IN p_id_respuesta INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_respuesta_ticket WHERE id_respuesta = p_id_respuesta) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La respuesta con el ID especificado no existe.';
    END IF;

    UPDATE tbl_respuesta_ticket
    SET estado_respuesta_ticket = 0  -- Cambio de "estado" a "estado_respuesta_ticket"
    WHERE id_respuesta = p_id_respuesta;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_rol`(
    IN p_id_rol VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_rol WHERE id_rol = p_id_rol) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el rol con el ID especificado.';
    END IF;

    UPDATE tbl_rol
    SET estado_rol = 0
    WHERE id_rol = p_id_rol;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_severidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_severidad`(
    IN p_id_severidad VARCHAR(10)
)
BEGIN
    UPDATE tbl_severidad
    SET estado_severidad = 0  -- Cambio de "estado" a "estado_severidad"
    WHERE id_severidad = p_id_severidad AND estado_severidad = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pudo eliminar: severidad no encontrada o ya estaba inactiva.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_tickets`(
    IN p_id_ticket INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_tickets WHERE id_ticket = p_id_ticket) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ticket con el ID especificado no existe.';
    END IF;

    UPDATE tbl_tickets
    SET estado_tickets = 0  -- Cambio de "estado" a "estado_tickets"
    WHERE id_ticket = p_id_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_tipo_danno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_tipo_danno`(
    IN p_id_tipo_danno VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_tipo_danno WHERE id_tipo_danno = p_id_tipo_danno) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se encontró el tipo de daño con el ID especificado.';
    END IF;

    UPDATE tbl_tipo_danno
    SET estado_tipo_danno = 0
    WHERE id_tipo_danno = p_id_tipo_danno;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminar_tbl_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_tbl_usuarios`(
    IN p_id_usuario INT
)
BEGIN
    UPDATE tbl_usuarios
    SET estado_usuarios = 0  -- Cambio de "estado" a "estado_usuarios"
    WHERE id_usuario = p_id_usuario AND estado_usuarios = 1;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pudo eliminar: usuario no encontrado o ya estaba inactivo.';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_adicional_persona`(
    IN p_id_persona INT,
    IN p_direccion_persona VARCHAR(100),
    IN p_telefono_persona VARCHAR(25),
    IN p_correo_persona VARCHAR(100),
    IN p_id_rol INT,
    IN p_id_genero INT,
    IN p_id_localidad VARCHAR(10)
)
BEGIN
    INSERT INTO tbl_adicional_persona (
        id_persona,
        direccion_persona, telefono_persona, correo_persona,
        id_rol, id_genero, id_localidad, estado_adicional_persona
    )
    VALUES (
        p_id_persona,
        p_direccion_persona, p_telefono_persona, p_correo_persona,
        p_id_rol, p_id_genero, p_id_localidad, 1
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_adicional_persona`(
    IN p_direccion_persona VARCHAR(50),
    IN p_telefono_persona VARCHAR(25),
    IN p_correo_persona VARCHAR(50),
    IN p_id_persona INT,
    IN p_id_rol INT,
    IN p_id_genero INT,
    IN p_id_localidad VARCHAR(10)
)
BEGIN
IF NOT EXISTS (
        SELECT 1 FROM tbl_persona
        WHERE id_persona = p_id_persona AND estado_persona = 1
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'La persona indicada no existe o está inactiva.';
    END IF;
INSERT INTO tbl_adicional_persona (
        direccion_persona,
        telefono_persona,
        correo_persona,
        id_persona,
        id_rol,
        id_genero,
        id_localidad,
        estado_adicional_persona
    ) VALUES (
        p_direccion_persona,
        p_telefono_persona,
        p_correo_persona,
        p_id_persona,
        p_id_rol,
        p_id_genero,
        p_id_localidad,
        1
    );
    SELECT LAST_INSERT_ID() AS id_adicional_persona;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_barrio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_barrio`(
    IN p_id_barrio VARCHAR(10),
    IN p_nombre_barrio VARCHAR(100),
    IN p_id_localidad VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    INSERT INTO tbl_barrio (id_barrio, nombre_barrio, id_localidad)
    VALUES (p_id_barrio, p_nombre_barrio, p_id_localidad);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_categoria_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_categoria_ambiental`(
    IN p_id_categoria VARCHAR(10),
    IN p_nombre_categoria VARCHAR(100)
)
BEGIN
    IF EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La categoría con ese ID ya existe.';
    END IF;

    INSERT INTO tbl_categoria_ambiental (id_categoria, nombre_categoria, estado_categoria_ambiental)
    VALUES (p_id_categoria, p_nombre_categoria, 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_estado_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_estado_ticket`(
    IN p_id_estado VARCHAR(10),
    IN p_nombre_estado VARCHAR(50)
)
BEGIN
    IF EXISTS (SELECT 1 FROM tbl_estado_ticket WHERE id_estado = p_id_estado) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estado con ese ID ya existe.';
    END IF;

    INSERT INTO tbl_estado_ticket (id_estado, nombre_estado)
    VALUES (p_id_estado, p_nombre_estado);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_impacto_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_impacto_ambiental`(
    IN p_id_impacto VARCHAR(10),
    IN p_tipo_impacto VARCHAR(255),
    IN p_descripcion TEXT
)
BEGIN
    IF EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El impacto con ese ID ya existe.';
    END IF;

    INSERT INTO tbl_impacto_ambiental (id_impacto, tipo_impacto, descripcion, estado_impacto_ambiental)
    VALUES (p_id_impacto, p_tipo_impacto, p_descripcion, 1); 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_localidades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_localidades`(
    IN p_id_localidad VARCHAR(10),
    IN p_nombre_localidad VARCHAR(50)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM tbl_localidades 
        WHERE id_localidad = p_id_localidad
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad con ese ID ya existe.';
    END IF;

    INSERT INTO tbl_localidades (id_localidad, nombre_localidad, estado_localidades)
    VALUES (p_id_localidad, p_nombre_localidad, 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_persona`(
    IN p_nombre_persona VARCHAR(100),
    IN p_apellido_persona VARCHAR(100),
    IN p_fecha_nacimiento DATE
)
BEGIN
    INSERT INTO tbl_persona (
        nombre_persona, apellido_persona, fecha_nacimiento, estado_persona
    ) VALUES (
        p_nombre_persona, p_apellido_persona, p_fecha_nacimiento, 1
    );

    SELECT LAST_INSERT_ID() AS p_id_persona;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_respuesta_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_respuesta_ticket`(
    IN p_id_ticket INT, 
    IN p_id_persona INT, 
    IN p_respuesta TEXT, 
    IN p_fecha_respuesta DATETIME
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_tickets WHERE id_ticket = p_id_ticket) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El ticket no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_persona WHERE id_persona = p_id_persona) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La persona no existe.';
    END IF;

    INSERT INTO tbl_respuesta_ticket (id_ticket, id_persona, respuesta, fecha_respuesta)
    VALUES (p_id_ticket, p_id_persona, p_respuesta, p_fecha_respuesta);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_rol`(
    IN p_nombre_rol VARCHAR(100),
    IN p_descripcion_rol TEXT,
    IN p_tipo_rol VARCHAR(50)
)
BEGIN
    DECLARE p_estado_rol TINYINT DEFAULT 1;

    INSERT INTO tbl_rol (nombre_rol, descripcion_rol, tipo_rol, estado_rol)
    VALUES (p_nombre_rol, p_descripcion_rol, p_tipo_rol, p_estado_rol);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_severidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_severidad`(
    IN p_id_severidad VARCHAR(10),
    IN p_nivel_severidad VARCHAR(50)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM tbl_severidad 
        WHERE id_severidad = p_id_severidad
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La severidad con ese ID ya existe.';
    END IF;

    INSERT INTO tbl_severidad (id_severidad, nivel_severidad, estado_severidad)
    VALUES (p_id_severidad, p_nivel_severidad, 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_tickets`(
    IN p_descripcion TEXT,
    IN p_fecha_creacion DATETIME,
    IN p_id_categoria VARCHAR(10),
    IN p_id_severidad VARCHAR(10),
    IN p_id_estado VARCHAR(10),
    IN p_id_localidad VARCHAR(10),
    IN p_id_impacto VARCHAR(10),
    IN p_id_barrio VARCHAR(10),
    IN p_id_persona INT,
    IN p_evidencia LONGBLOB
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La categoría especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_severidad WHERE id_severidad = p_id_severidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La severidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_estado_ticket WHERE id_estado = p_id_estado) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El estado especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El impacto especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_barrio WHERE id_barrio = p_id_barrio) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El barrio especificado no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_persona WHERE id_persona = p_id_persona) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La persona especificada no existe.';
    END IF;

    INSERT INTO tbl_tickets (
        descripcion,
        fecha_creacion,
        id_categoria,
        id_severidad,
        id_estado,
        id_localidad,
        id_impacto,
        id_barrio,
        id_persona,
        evidencia
    )
    VALUES (
        p_descripcion,
        p_fecha_creacion,
        p_id_categoria,
        p_id_severidad,
        p_id_estado,
        p_id_localidad,
        p_id_impacto,
        p_id_barrio,
        p_id_persona,
        IFNULL(p_evidencia, NULL)
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_tipo_danno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_tipo_danno`(
    IN p_id_tipo_danno VARCHAR(10),
    IN p_nombre_tipo_danno VARCHAR(50),
    IN p_descripcion TEXT,
    IN p_id_categoria VARCHAR(10),
    IN p_id_localidad VARCHAR(10),
    IN p_id_impacto VARCHAR(10)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM tbl_categoria_ambiental WHERE id_categoria = p_id_categoria) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La categoría especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_localidades WHERE id_localidad = p_id_localidad) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La localidad especificada no existe.';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM tbl_impacto_ambiental WHERE id_impacto = p_id_impacto) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El impacto especificado no existe.';
    END IF;

    INSERT INTO tbl_tipo_danno (
        id_tipo_danno, nombre_tipo_danno, descripcion, id_categoria, id_localidad, id_impacto, estado_tipo_danno
    )
    VALUES (
        p_id_tipo_danno, p_nombre_tipo_danno, p_descripcion, p_id_categoria, p_id_localidad, p_id_impacto, 1
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertar_tbl_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_tbl_usuarios`(
    IN p_usuario VARCHAR(50),
    IN p_contrasena VARCHAR(255),
    IN p_id_persona INT
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM tbl_persona 
        WHERE id_persona = p_id_persona AND estado_persona = 1
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La persona con el id especificado no existe o está inactiva.';
    END IF;

    INSERT INTO tbl_usuarios (usuario, contrasena, id_persona, estado_usuarios)
    VALUES (p_usuario, p_contrasena, p_id_persona, 1);

    SELECT LAST_INSERT_ID() AS id_usuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_adicional_persona` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_adicional_persona`()
BEGIN
    SELECT * FROM tbl_adicional_persona
    WHERE estado_adicional_persona = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_barrio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_barrio`(IN p_id_localidad VARCHAR(10))
BEGIN
    SELECT 
        b.id_barrio,
        b.nombre_barrio,
        l.nombre_localidad AS localidad_perteneciente,
        b.id_localidad
    FROM 
        tbl_barrio b
    JOIN 
        tbl_localidades l ON b.id_localidad = l.id_localidad
    WHERE 
        b.id_localidad = p_id_localidad;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_categoria_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_categoria_ambiental`()
BEGIN
    SELECT id_categoria, nombre_categoria
    FROM tbl_categoria_ambiental;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_estado_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_estado_ticket`()
BEGIN
    SELECT * FROM tbl_estado_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_genero` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_genero`()
BEGIN
    SELECT id_genero, nombre_genero
    FROM tbl_genero
    WHERE estado_genero = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_impacto_ambiental` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_impacto_ambiental`()
BEGIN
    SELECT id_impacto, tipo_impacto, descripcion
    FROM tbl_impacto_ambiental;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_localidades` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_localidades`()
BEGIN
    SELECT id_localidad, nombre_localidad
    FROM tbl_localidades
    WHERE estado_localidades = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_respuesta_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_respuesta_ticket`()
BEGIN
    SELECT id_respuesta, id_ticket, id_persona, respuesta, fecha_respuesta
    FROM tbl_respuesta_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_rol`()
BEGIN
    SELECT id_rol, nombre_rol, descripcion_rol, tipo_rol
    FROM tbl_rol
    WHERE estado_rol = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_severidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_severidad`()
BEGIN
    SELECT id_severidad, nivel_severidad
    FROM tbl_severidad
    WHERE estado_severidad = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_tickets`()
BEGIN
    SELECT 
        id_ticket, 
        descripcion, 
        fecha_creacion, 
        id_categoria, 
        id_severidad, 
        id_estado, 
        id_localidad, 
        id_impacto, 
        id_persona, 
        id_barrio, 
        evidencia,
        estado_ticket AS estado 
    FROM tbl_tickets;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_mostrar_tbl_usuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_mostrar_tbl_usuarios`()
BEGIN
    SELECT 
        p.id_persona,
        CONCAT(p.nombre_persona, ' ', p.apellido_persona) AS nombre,
        a.correo_persona AS correo
    FROM tbl_persona p
    INNER JOIN tbl_adicional_persona a ON p.id_persona = a.id_persona
    WHERE p.estado_persona = 1 AND a.estado_adicional_persona = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtener_evidencia_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtener_evidencia_ticket`(IN p_id_ticket INT)
BEGIN
    SELECT evidencia
    FROM tbl_tickets
    WHERE id_ticket = p_id_ticket;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_roles_autoridad_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_roles_autoridad_tbl_rol`()
BEGIN
    SELECT id_rol, nombre_rol
    FROM tbl_rol
    WHERE tipo_rol = 'Autoridad' AND estado_rol = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_roles_basicos_tbl_rol` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_roles_basicos_tbl_rol`()
BEGIN
    SELECT id_rol, nombre_rol
    FROM tbl_rol
    WHERE tipo_rol = 'Básico' AND estado_rol = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_verificar_usuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_verificar_usuario`(
    IN p_usuario VARCHAR(50)
)
BEGIN
    SELECT p.direccion_persona, p.telefono_persona, p.correo_persona, u.id_usuario
    FROM tbl_adicional_persona p
    INNER JOIN tbl_usuarios u ON p.id_persona = u.id_persona
    WHERE (u.usuario = p_usuario OR p.correo_persona = p_usuario)
      AND u.estado_usuarios = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ver_historial_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ver_historial_tickets`(IN id_usuario INT)
BEGIN
    SELECT t.id_ticket, t.descripcion, e.nombre_estado
    FROM tbl_tickets t
    JOIN tbl_estado_ticket e ON t.estado_id = e.id_estado
    WHERE t.id_usuario = id_usuario
    ORDER BY t.fecha_creacion DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-30 23:04:20
