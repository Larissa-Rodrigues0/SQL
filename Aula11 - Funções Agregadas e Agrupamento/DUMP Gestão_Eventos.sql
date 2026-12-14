/*
SQLyog Enterprise - MySQL GUI v8.12 
MySQL - 5.5.5-10.4.32-MariaDB : Database - gestao_eventos_ads
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`gestao_eventos_ads` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `gestao_eventos_ads`;

/*Table structure for table `especialidades` */

DROP TABLE IF EXISTS `especialidades`;

CREATE TABLE `especialidades` (
  `id_especialidade` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_especialidade`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `especialidades` */

insert  into `especialidades`(`id_especialidade`,`descritivo`) values (1,'Lógica de Programação'),(2,'Hardware e Redes'),(3,'Desenvolvimento Web'),(4,'Suporte Técnico'),(5,'UX/UI Design'),(6,'Desenvolvimento Mobile'),(7,'Cloud Computing'),(8,'Inteligência Artificial'),(9,'Banco de Dados'),(10,'Segurança da Informação');

/*Table structure for table `eventos` */

DROP TABLE IF EXISTS `eventos`;

CREATE TABLE `eventos` (
  `id_evento` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `datae` date NOT NULL,
  `horarioe` time NOT NULL,
  `valor_ingresso` decimal(10,2) NOT NULL,
  `cidade` varchar(100) NOT NULL,
  `id_tipo_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_evento`),
  KEY `id_tipo_fk` (`id_tipo_fk`),
  CONSTRAINT `eventos_ibfk_1` FOREIGN KEY (`id_tipo_fk`) REFERENCES `tipos` (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `eventos` */

insert  into `eventos`(`id_evento`,`nome`,`datae`,`horarioe`,`valor_ingresso`,`cidade`,`id_tipo_fk`) values (1,'Introdução ao HTML5 e CSS3','2026-05-10','19:00:00','40.00','São Carlos',1),(2,'Montagem e Manutenção de PCs','2026-05-12','14:00:00','65.50','Araraquara',2),(3,'Carreira em TI: Onde Focar?','2026-05-15','08:30:00','0.00','Jahu',1),(4,'Algoritmos e Lógica do Zero','2026-05-20','19:30:00','25.00','São Carlos',4),(5,'O Futuro da Inteligência Artificial','2026-05-25','20:00:00','120.00','Ribeirão Preto',6),(6,'Segurança Digital para Iniciantes','2026-06-01','09:00:00','85.00','Ibaté',1),(7,'Dominando o Design Responsivo','2026-06-05','18:00:00','30.00','Araraquara',3),(8,'Arquitetura de Nuvem AWS Avançada','2026-06-10','10:00:00','200.00','São Carlos',4),(9,'Workshop Prático de UX/UI','2026-06-15','13:00:00','150.00','Jahu',4),(10,'Infraestrutura de Redes sem Fio','2026-06-20','14:00:00','55.00','São Carlos',2),(11,'Hackathon Universitário de Apps','2026-07-01','08:00:00','0.00','São Paulo',5),(12,'Banco de Dados NoSQL com MongoDB','2026-07-05','19:00:00','90.00','Campinas',2),(13,'Segurança em Redes Corporativas','2026-07-10','19:30:00','110.00','Ribeirão Preto',1),(14,'Desenvolvimento Mobile com Flutter','2026-07-15','14:00:00','130.00','Araraquara',4),(15,'Mesa Redonda: O Papel da TI na Saúde','2026-07-20','20:00:00','0.00','São Carlos',3),(16,'Big Data e Engenharia de Dados','2026-08-01','09:00:00','175.00','São Paulo',1),(17,'Automação de Processos com Python','2026-08-05','19:00:00','60.00','Campinas',4),(18,'DevOps na Prática com Docker','2026-08-10','18:30:00','140.00','São Carlos',2),(19,'Painel: Empreendedorismo Tech','2026-08-15','19:00:00','20.00','Ribeirão Preto',6),(20,'Testes Automatizados com Selenium','2026-08-20','14:00:00','75.00','Araraquara',2);

/*Table structure for table `eventos_palestrantes` */

DROP TABLE IF EXISTS `eventos_palestrantes`;

CREATE TABLE `eventos_palestrantes` (
  `id_even_pale` int(11) NOT NULL AUTO_INCREMENT,
  `id_evento_fk` int(11) NOT NULL,
  `id_palestrante_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_even_pale`),
  KEY `id_evento_fk` (`id_evento_fk`),
  KEY `id_palestrante_fk` (`id_palestrante_fk`),
  CONSTRAINT `eventos_palestrantes_ibfk_1` FOREIGN KEY (`id_evento_fk`) REFERENCES `eventos` (`id_evento`),
  CONSTRAINT `eventos_palestrantes_ibfk_2` FOREIGN KEY (`id_palestrante_fk`) REFERENCES `palestrantes` (`id_palestrante`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `eventos_palestrantes` */

insert  into `eventos_palestrantes`(`id_even_pale`,`id_evento_fk`,`id_palestrante_fk`) values (1,1,6),(2,1,18),(3,2,8),(4,2,12),(5,3,1),(6,3,4),(7,4,5),(8,4,14),(9,5,9),(10,5,15),(11,6,11),(12,6,20),(13,7,6),(14,7,13),(15,8,7),(16,8,16),(17,9,6),(18,9,13),(19,10,2),(20,10,8),(21,11,3),(22,11,8),(23,11,14),(24,12,10),(25,12,17),(26,13,11),(27,13,20),(28,14,3),(29,14,8),(30,15,1),(31,15,9),(32,15,15),(33,16,9),(34,16,17),(35,17,5),(36,17,14),(37,18,7),(38,18,16),(39,19,1),(40,19,4),(41,20,5),(42,20,18);

/*Table structure for table `eventos_participantes` */

DROP TABLE IF EXISTS `eventos_participantes`;

CREATE TABLE `eventos_participantes` (
  `id_even_part` int(11) NOT NULL AUTO_INCREMENT,
  `id_evento_fk` int(11) NOT NULL,
  `id_participante_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_even_part`),
  KEY `id_evento_fk` (`id_evento_fk`),
  KEY `id_participante_fk` (`id_participante_fk`),
  CONSTRAINT `eventos_participantes_ibfk_1` FOREIGN KEY (`id_evento_fk`) REFERENCES `eventos` (`id_evento`),
  CONSTRAINT `eventos_participantes_ibfk_2` FOREIGN KEY (`id_participante_fk`) REFERENCES `participantes` (`id_participante`)
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `eventos_participantes` */

insert  into `eventos_participantes`(`id_even_part`,`id_evento_fk`,`id_participante_fk`) values (1,1,1),(2,1,2),(3,1,3),(4,1,4),(5,1,5),(6,2,4),(7,2,6),(8,2,8),(9,2,10),(10,2,12),(11,2,14),(12,2,16),(13,2,18),(14,3,1),(15,3,3),(16,3,5),(17,3,7),(18,3,9),(19,3,11),(20,3,13),(21,3,15),(22,3,17),(23,3,19),(24,3,21),(25,3,23),(26,4,2),(27,4,4),(28,4,6),(29,4,8),(30,5,5),(31,5,10),(32,5,15),(33,5,20),(34,5,25),(35,5,26),(36,5,27),(37,5,28),(38,5,29),(39,5,30),(40,6,1),(41,6,6),(42,6,11),(43,6,16),(44,6,21),(45,6,26),(46,7,2),(47,7,9),(48,7,14),(49,8,3),(50,8,7),(51,8,11),(52,8,15),(53,8,19),(54,8,23),(55,8,27),(56,9,4),(57,9,8),(58,9,12),(59,9,16),(60,9,20),(61,10,1),(62,10,2),(63,10,3),(64,10,4),(65,10,5),(66,10,6),(67,10,7),(68,10,8),(69,10,9),(70,11,10),(71,11,11),(72,11,12),(73,11,13),(74,11,14),(75,11,15),(76,11,16),(77,11,17),(78,11,18),(79,11,19),(80,11,20),(81,11,21),(82,11,22),(83,11,23),(84,11,24),(85,12,25),(86,12,26),(87,12,27),(88,12,28),(89,12,29),(90,12,30),(91,13,1),(92,13,5),(93,13,9),(94,13,13),(95,14,2),(96,14,6),(97,14,10),(98,14,14),(99,14,18),(100,15,3),(101,15,7),(102,15,11),(103,15,15),(104,15,19),(105,15,23),(106,15,27),(107,15,30),(108,16,4),(109,16,8),(110,16,12),(111,16,16),(112,16,20),(113,16,24),(114,17,5),(115,17,10),(116,17,15),(117,17,20),(118,17,25),(119,17,28),(120,17,30),(121,18,1),(122,18,7),(123,18,14),(124,18,22),(125,19,2),(126,19,4),(127,19,6),(128,19,8),(129,19,10),(130,19,12),(131,19,14),(132,19,16),(133,19,18),(134,19,20),(135,20,3),(136,20,9),(137,20,15),(138,20,21),(139,20,29);

/*Table structure for table `palestrantes` */

DROP TABLE IF EXISTS `palestrantes`;

CREATE TABLE `palestrantes` (
  `id_palestrante` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `id_especialidade_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_palestrante`),
  KEY `id_especialidade_fk` (`id_especialidade_fk`),
  CONSTRAINT `palestrantes_ibfk_1` FOREIGN KEY (`id_especialidade_fk`) REFERENCES `especialidades` (`id_especialidade`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `palestrantes` */

insert  into `palestrantes`(`id_palestrante`,`nome`,`email`,`id_especialidade_fk`) values (1,'Ana Souza','ana.souza@email.com',4),(2,'Carlos Lima','carlos.redes@email.com',5),(3,'Beatriz Silva','bia.dev@email.com',6),(4,'Ricardo Gomes','ricardo.suporte@email.com',7),(5,'Mariana Costa','mari.logica@email.com',4),(6,'Sérgio Morocho','sergio.ux@email.com',3),(7,'Luciana Dias','lu.cloud@email.com',1),(8,'Fernando Prado','prado.mobile@email.com',2),(9,'Juliana Mendes','juliana.mendes@email.com',8),(10,'Marcos Vinicius','marcos.db@email.com',9),(11,'Camila Rocha','camila.sec@email.com',10),(12,'Roberto Santos','roberto.net@email.com',2),(13,'Patrícia Pillar','patricia.ui@email.com',5),(14,'Gabriel Medina','gabriel.code@email.com',1),(15,'Larissa Manoela','larissa.ia@email.com',8),(16,'Bruno Gagliasso','bruno.cloud@email.com',7),(17,'Tatiana Pais','tatiana.db@email.com',9),(18,'Eduardo Costa','eduardo.dev@email.com',3),(19,'Renata Sorrah','renata.suporte@email.com',4),(20,'Felipe Neto','felipe.sec@email.com',10);

/*Table structure for table `participantes` */

DROP TABLE IF EXISTS `participantes`;

CREATE TABLE `participantes` (
  `id_participante` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefone` char(11) NOT NULL,
  PRIMARY KEY (`id_participante`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `participantes` */

insert  into `participantes`(`id_participante`,`nome`,`email`,`telefone`) values (1,'Fernando Silva','nando@gmail.com','16991234455'),(2,'Juliana Paes','ju.paes@hotmail.com','16995566778'),(3,'Marcos Pontes','pontes@gmail.com','14998877665'),(4,'Fernanda Lima','fe.lima@outlook.com','16988223344'),(5,'Roberto Carlos','rei@gmail.com','11977665544'),(6,'Patricia Abravanel','patricia@sbt.com','11966554433'),(7,'Tiago Leifert','tiago@globo.com','21955443322'),(8,'Eliana Amaral','eliana@uol.com.br','11944332211'),(9,'Luciano Huck','huck@caldeirao.com','21933221100'),(10,'Fausto Silva','faustao@loco.com','11922110099'),(11,'Renata Vasconcelos','renata@jornal.com','21911009988'),(12,'William Bonner','bonner@jornal.com','21900998877'),(13,'Sandra Annenberg','sandra@uol.com','11988776655'),(14,'Evaristo Costa','eva@insta.com','12977665544'),(15,'Tadeu Schmidt','tadeu@bbb.com','21966554433'),(16,'Ana Maria Braga','anamaria@maisvoce.com','11955443322'),(17,'Celso Portiolli','celso@domingo.com','11944332211'),(18,'Ratinho Massa','ratinho@sbt.com.br','11933221100'),(19,'Sabrina Sato','sabrina@record.com','11922110099'),(20,'Marcos Mion','mion@caldeirao.com','11911009988'),(21,'Rodrigo Faro','faro@record.com','11900887766'),(22,'Cesar Filho','cesar@jornal.com','11988665544'),(23,'Ana Hickmann','hickmann@bela.com','11977554433'),(24,'Boni Oliveira','boni@tv.com','21966443322'),(25,'Silvio Santos','patrao@sbt.com','11955332211'),(26,'Xuxa Meneghel','xuxa@rainha.com','21944221100'),(27,'Angélica Kysel','angelica@vc.com','21933110099'),(28,'Fausto Fanti','fausto@hermes.com','11922009988'),(29,'Bruno Sutter','detonator@metal.com','11911998877'),(30,'Hermes Renato','hermes@teste.com','11900887766');

/*Table structure for table `tipos` */

DROP TABLE IF EXISTS `tipos`;

CREATE TABLE `tipos` (
  `id_tipo` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(100) NOT NULL,
  PRIMARY KEY (`id_tipo`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `tipos` */

insert  into `tipos`(`id_tipo`,`descritivo`) values (1,'Palestra'),(2,'Minicurso'),(3,'Mesa Redonda'),(4,'Workshop Técnico'),(5,'Hackathon'),(6,'Painel de Debates');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
