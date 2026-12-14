/*
SQLyog Enterprise - MySQL GUI v8.12 
MySQL - 5.5.5-10.4.32-MariaDB : Database - biblioteca_universitaria
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`biblioteca_universitaria` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `biblioteca_universitaria`;

/*Table structure for table `alunos` */

DROP TABLE IF EXISTS `alunos`;

CREATE TABLE `alunos` (
  `id_aluno` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) NOT NULL,
  `sexo` enum('F','M') NOT NULL,
  `data_nascimento` date NOT NULL,
  `id_curso_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_aluno`),
  KEY `id_curso_fk` (`id_curso_fk`),
  CONSTRAINT `alunos_curso_fk` FOREIGN KEY (`id_curso_fk`) REFERENCES `cursos` (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `alunos` */

insert  into `alunos`(`id_aluno`,`nome`,`sexo`,`data_nascimento`,`id_curso_fk`) values (1,'Lucas Almeida','M','2001-05-14',1),(2,'Mariana Ferreira','F','2002-11-22',2),(3,'Gabriel Santos','M','2000-08-30',1),(4,'Beatriz Lima','F','2003-02-10',3),(5,'Rafael Costa','M','2001-11-05',2),(6,'Camila Souza','F','2002-07-19',4),(7,'Thiago Oliveira','M','1999-12-01',1),(8,'Juliana Martins','F','2003-09-25',2),(9,'Felipe Rocha','M','2001-03-17',3),(10,'Larissa Mendes','F','2002-04-12',1);

/*Table structure for table `categorias` */

DROP TABLE IF EXISTS `categorias`;

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `categorias` */

insert  into `categorias`(`id_categoria`,`descritivo`) values (1,'Banco de Dados'),(2,'Segurança da Informação'),(3,'Engenharia de Software'),(4,'Redes de Computadores'),(5,'Inteligência Artificial'),(6,'Computação Quântica');

/*Table structure for table `cursos` */

DROP TABLE IF EXISTS `cursos`;

CREATE TABLE `cursos` (
  `id_curso` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(60) NOT NULL,
  PRIMARY KEY (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `cursos` */

insert  into `cursos`(`id_curso`,`nome`) values (1,'Análise e Desenvolvimento de Sistemas'),(2,'Segurança da Informação'),(3,'Gestão da Tecnologia da Informação'),(4,'Ciência de Dados');

/*Table structure for table `editoras` */

DROP TABLE IF EXISTS `editoras`;

CREATE TABLE `editoras` (
  `id_editora` int(11) NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(80) NOT NULL,
  `cidade` varchar(50) NOT NULL,
  PRIMARY KEY (`id_editora`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `editoras` */

insert  into `editoras`(`id_editora`,`razao_social`,`cidade`) values (1,'Novatec Editora','São Paulo'),(2,'Alta Books','Rio de Janeiro'),(3,'Bookman','Porto Alegre'),(4,'Pearson Brasil','São Paulo'),(5,'Érica Saraiva','São Paulo');

/*Table structure for table `emprestimos` */

DROP TABLE IF EXISTS `emprestimos`;

CREATE TABLE `emprestimos` (
  `id_emprestimo` int(11) NOT NULL AUTO_INCREMENT,
  `data_retirada` date NOT NULL,
  `data_prevista` date NOT NULL,
  `valor_multa` decimal(8,2) DEFAULT 0.00,
  `id_aluno_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_emprestimo`),
  KEY `id_aluno_fk` (`id_aluno_fk`),
  CONSTRAINT `emprestimos_aluno_fk` FOREIGN KEY (`id_aluno_fk`) REFERENCES `alunos` (`id_aluno`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `emprestimos` */

insert  into `emprestimos`(`id_emprestimo`,`data_retirada`,`data_prevista`,`valor_multa`,`id_aluno_fk`) values (1,'2026-10-01','2026-10-08','15.00',1),(2,'2026-10-02','2026-10-09','0.00',2),(3,'2026-10-03','2026-10-10','22.50',3),(4,'2026-10-05','2026-10-12','10.00',1),(5,'2026-10-07','2026-10-14','0.00',4),(6,'2026-10-10','2026-10-17','30.00',5),(7,'2026-10-12','2026-10-19','12.00',2),(8,'2026-10-15','2026-10-22','0.00',6),(9,'2026-10-18','2026-10-25','18.00',7),(10,'2026-10-20','2026-10-27','25.00',8),(11,'2026-10-22','2026-10-29','0.00',9),(12,'2026-10-25','2026-11-01','14.00',3);

/*Table structure for table `itens_emprestimos` */

DROP TABLE IF EXISTS `itens_emprestimos`;

CREATE TABLE `itens_emprestimos` (
  `id_item_emprestimo` int(11) NOT NULL AUTO_INCREMENT,
  `quantidade` int(11) NOT NULL,
  `id_emprestimo_fk` int(11) NOT NULL,
  `id_livro_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_item_emprestimo`),
  KEY `id_emprestimo_fk` (`id_emprestimo_fk`),
  KEY `id_livro_fk` (`id_livro_fk`),
  CONSTRAINT `itens_emp_emprestimo_fk` FOREIGN KEY (`id_emprestimo_fk`) REFERENCES `emprestimos` (`id_emprestimo`),
  CONSTRAINT `itens_emp_livro_fk` FOREIGN KEY (`id_livro_fk`) REFERENCES `livros` (`id_livro`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `itens_emprestimos` */

insert  into `itens_emprestimos`(`id_item_emprestimo`,`quantidade`,`id_emprestimo_fk`,`id_livro_fk`) values (1,2,1,1),(2,1,1,2),(3,1,2,4),(4,2,2,5),(5,3,3,1),(6,1,3,7),(7,2,4,2),(8,1,4,3),(9,2,5,7),(10,1,5,8),(11,2,6,4),(12,2,6,6),(13,1,7,5),(14,2,7,6),(15,1,8,11),(16,2,8,9),(17,3,9,2),(18,1,9,10),(19,2,10,4),(20,1,11,9),(21,2,12,3),(22,1,12,10);

/*Table structure for table `livros` */

DROP TABLE IF EXISTS `livros`;

CREATE TABLE `livros` (
  `id_livro` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) NOT NULL,
  `valor_reposicao` decimal(8,2) NOT NULL,
  `estoque_disponivel` int(11) NOT NULL,
  `id_categoria_fk` int(11) NOT NULL,
  `id_editora_fk` int(11) NOT NULL,
  PRIMARY KEY (`id_livro`),
  KEY `id_categoria_fk` (`id_categoria_fk`),
  KEY `id_editora_fk` (`id_editora_fk`),
  CONSTRAINT `livros_categoria_fk` FOREIGN KEY (`id_categoria_fk`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `livros_editora_fk` FOREIGN KEY (`id_editora_fk`) REFERENCES `editoras` (`id_editora`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `livros` */

insert  into `livros`(`id_livro`,`titulo`,`valor_reposicao`,`estoque_disponivel`,`id_categoria_fk`,`id_editora_fk`) values (1,'Sistemas de Banco de Dados','180.00',10,1,4),(2,'SQL Prático e Avançado','120.00',15,1,1),(3,'Modelagem de Dados Relacionais','110.00',8,1,2),(4,'Segurança em Redes e Sistemas','160.00',12,2,1),(5,'Criptografia e Segurança Digital','195.00',6,2,3),(6,'Hacking Ético e Pentest','150.00',9,2,2),(7,'Engenharia de Software Moderna','140.00',14,3,3),(8,'Arquitetura Limpa','130.00',11,3,2),(9,'Redes de Computadores e Internet','210.00',7,4,4),(10,'Administração de Servidores Linux','125.00',10,1,1),(11,'Aprendizado de Máquina na Prática','175.00',5,5,1),(12,'Fundamentos de NoSQL e MongoDB','135.00',0,1,1);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
