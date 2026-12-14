/*
SQLyog Enterprise - MySQL GUI v8.12 
MySQL - 5.5.5-10.4.32-MariaDB : Database - empresa_sa
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`empresa_sa` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `empresa_sa`;

/*Table structure for table `categorias` */

DROP TABLE IF EXISTS `categorias`;

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(40) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `categorias` */

insert  into `categorias`(`id_categoria`,`descritivo`) values (1,'Discos rigidos'),(2,'Notebook'),(3,'Placas-Mães'),(4,'Mouses'),(5,'Gabinetes'),(6,'Pendrives'),(7,'Teclados'),(8,'Monitores'),(9,'Impressoras'),(10,'Cabos e Adaptadores'),(11,'Fone de ouvido'),(12,'caixas de som');

/*Table structure for table `clientes` */

DROP TABLE IF EXISTS `clientes`;

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) NOT NULL,
  `sexo` enum('F','M') DEFAULT NULL,
  `datan` date NOT NULL,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `clientes` */

insert  into `clientes`(`id_cliente`,`nome`,`sexo`,`datan`) values (1,'Ana Silva','F','1992-07-15'),(2,'Pedro Souza','M','1988-12-03'),(3,'Mariana Oliveira','F','1995-05-20'),(4,'Lucas Pereira','M','1991-09-10'),(5,'Sofia Costa','F','1997-03-01'),(6,'Gabriel Rocha','M','1985-11-25'),(7,'Isabela Santos','F','2001-06-08'),(8,'Matheus Alves','M','1999-01-18'),(9,'Julia Fernandes','F','1993-04-22'),(10,'Ricardo Gomes','M','1987-08-05'),(11,'Larissa Rodrigues','F','2000-10-30'),(12,'Bruno Carvalho','M','1996-02-14'),(13,'Amanda Lima','F','1994-12-01'),(14,'Felipe Barros','M','1989-07-07'),(15,'Natália Ribeiro','F','1998-09-19'),(16,'José Maria','M','1965-04-03'),(17,'Wdson de Oliveira','M','1986-08-02'),(18,'Camila Mendes','F','1994-11-22'),(19,'Rafael Costa','M','1990-08-15');

/*Table structure for table `forma_pagto` */

DROP TABLE IF EXISTS `forma_pagto`;

CREATE TABLE `forma_pagto` (
  `id_fp` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(40) NOT NULL,
  PRIMARY KEY (`id_fp`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `forma_pagto` */

insert  into `forma_pagto`(`id_fp`,`descritivo`) values (1,'dinheiro'),(2,'cartão credito'),(3,'boleto bancário');

/*Table structure for table `fornecedores` */

DROP TABLE IF EXISTS `fornecedores`;

CREATE TABLE `fornecedores` (
  `id_fornecedor` int(11) NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(80) NOT NULL,
  `e_mail` varchar(80) NOT NULL,
  PRIMARY KEY (`id_fornecedor`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `fornecedores` */

insert  into `fornecedores`(`id_fornecedor`,`razao_social`,`e_mail`) values (1,'Tech Solutions Ltda.','contato@techsolutions.com.br'),(2,'InfoMais Distribuidora','vendas@infomais.com'),(3,'Eletrônicos Online SA','comercial@eletronicosonline.com'),(4,'Digital Market Place','atendimento@digitalmp.com'),(5,'Componentes Express','pedidos@componentesexpress.com.br'),(6,'Mundo da Informática','info@mundodainformatica.com'),(7,'Rede de Suprimentos TI','suporte@redesupti.com.br'),(8,'InovaTech Brasil','inova@inovatech.com.br'),(9,'Central de Peças e Acessórios','pecas@centralacessorios.com'),(10,'Mega Hardware','megahardware@mega.com'),(11,'teste','teste');

/*Table structure for table `itens_nfc` */

DROP TABLE IF EXISTS `itens_nfc`;

CREATE TABLE `itens_nfc` (
  `id_infc` int(11) NOT NULL AUTO_INCREMENT,
  `id_nfc` int(11) NOT NULL,
  `id_produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `custo` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id_infc`),
  KEY `id_nfc` (`id_nfc`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `itens_nfc_nfc_fk` FOREIGN KEY (`id_nfc`) REFERENCES `nf_compras` (`id_nfc`),
  CONSTRAINT `itens_nfc_prod_fk` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `itens_nfc` */

insert  into `itens_nfc`(`id_infc`,`id_nfc`,`id_produto`,`quantidade`,`custo`) values (1,2001,1,5,'300.00'),(2,2001,2,10,'180.00'),(3,2002,6,2,'1300.00'),(4,2003,9,3,'450.00'),(5,2004,3,7,'400.00'),(6,2005,12,15,'80.00'),(7,2006,15,4,'350.00'),(8,2007,7,6,'1700.00'),(9,2008,11,8,'600.00'),(10,2009,16,20,'20.00'),(11,2010,20,12,'70.00'),(12,2011,21,5,'380.00'),(13,2011,22,3,'650.00'),(14,2012,23,10,'280.00'),(15,2013,27,4,'200.00'),(16,2014,28,9,'120.00'),(17,2015,29,2,'250.00'),(18,2016,30,11,'90.00'),(19,2017,1,3,'310.00'),(20,2017,5,7,'120.00'),(21,2018,8,1,'2100.00'),(22,2019,14,5,'280.00'),(23,2020,18,10,'60.00'),(24,2020,25,20,'10.00');

/*Table structure for table `itens_nfv` */

DROP TABLE IF EXISTS `itens_nfv`;

CREATE TABLE `itens_nfv` (
  `id_infv` int(11) NOT NULL AUTO_INCREMENT,
  `id_nfv` int(11) NOT NULL,
  `id_produto` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `venda` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id_infv`),
  KEY `id_produto` (`id_produto`),
  KEY `id_nfv` (`id_nfv`),
  CONSTRAINT `itens_nfv_nfv_fk` FOREIGN KEY (`id_nfv`) REFERENCES `nf_vendas` (`id_nfv`),
  CONSTRAINT `itens_nfv_prod_fk` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `itens_nfv` */

insert  into `itens_nfv`(`id_infv`,`id_nfv`,`id_produto`,`quantidade`,`venda`) values (1,1,1,1,'525.00'),(2,1,4,1,'350.00'),(3,2,6,1,'2100.00'),(4,3,9,1,'700.00'),(5,4,2,1,'280.00'),(6,5,12,1,'140.00'),(7,6,15,1,'560.00'),(8,7,1,2,'525.00'),(9,8,7,1,'2800.00'),(10,8,8,1,'3500.00'),(11,9,9,1,'700.00'),(12,10,5,1,'210.00'),(13,11,20,1,'120.00'),(14,12,25,1,'24.00'),(15,13,26,1,'60.00'),(16,14,4,1,'350.00'),(17,15,22,1,'945.00'),(18,16,16,1,'45.00'),(19,17,17,1,'70.00'),(20,18,18,1,'108.00'),(21,19,19,1,'217.50'),(22,20,28,1,'225.00'),(23,3,10,1,'840.00'),(24,5,13,1,'280.00'),(25,7,3,1,'630.00'),(26,9,11,1,'980.00'),(27,11,14,1,'420.00'),(28,13,27,1,'350.00'),(29,15,21,1,'560.00'),(30,17,18,1,'108.00'),(31,19,1,1,'525.00'),(32,2,8,1,'3500.00'),(33,4,11,1,'980.00'),(34,6,1,1,'525.00'),(35,8,15,1,'560.00'),(36,10,19,1,'217.50'),(37,12,23,1,'420.00'),(38,14,29,1,'420.00'),(39,16,20,1,'120.00'),(40,18,25,1,'24.00'),(41,23,31,2,'168.00');

/*Table structure for table `log_alteracao_precos` */

DROP TABLE IF EXISTS `log_alteracao_precos`;

CREATE TABLE `log_alteracao_precos` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_produto` int(11) NOT NULL,
  `preco_venda_antigo` decimal(8,2) NOT NULL,
  `preco_venda_novo` decimal(8,2) NOT NULL,
  `data_alteracao` datetime NOT NULL,
  PRIMARY KEY (`id_log`),
  KEY `id_produto` (`id_produto`),
  CONSTRAINT `log_precos_prod_fk` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `log_alteracao_precos` */

/*Table structure for table `nf_compras` */

DROP TABLE IF EXISTS `nf_compras`;

CREATE TABLE `nf_compras` (
  `id_nfc` int(11) NOT NULL,
  `emissao` date NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `id_fornecedor` int(11) NOT NULL,
  `id_fp` int(11) NOT NULL,
  PRIMARY KEY (`id_nfc`),
  KEY `id_fornecedor` (`id_fornecedor`),
  KEY `id_fp` (`id_fp`),
  CONSTRAINT `nf_compras_forn_fk` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedores` (`id_fornecedor`),
  CONSTRAINT `nf_compras_fp_fk` FOREIGN KEY (`id_fp`) REFERENCES `forma_pagto` (`id_fp`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `nf_compras` */

insert  into `nf_compras`(`id_nfc`,`emissao`,`valor`,`id_fornecedor`,`id_fp`) values (2001,'2026-04-20','3300.00',1,1),(2002,'2026-04-20','2600.00',2,2),(2003,'2026-04-21','1350.00',3,1),(2004,'2026-04-21','2800.00',4,2),(2005,'2026-04-22','1200.00',5,1),(2006,'2026-04-22','1400.00',6,2),(2007,'2026-04-23','10200.00',7,1),(2008,'2026-04-23','4800.00',8,2),(2009,'2026-04-24','400.00',9,1),(2010,'2026-04-24','840.00',10,2),(2011,'2026-04-25','3850.00',1,1),(2012,'2026-04-25','2800.00',2,2),(2013,'2026-04-26','800.00',3,1),(2014,'2026-04-26','1080.00',4,2),(2015,'2026-04-27','500.00',5,1),(2016,'2026-04-27','990.00',6,2),(2017,'2026-04-28','1770.00',7,1),(2018,'2026-04-28','2100.00',8,2),(2019,'2026-04-29','1400.00',9,1),(2020,'2026-04-29','800.00',10,2);

/*Table structure for table `nf_vendas` */

DROP TABLE IF EXISTS `nf_vendas`;

CREATE TABLE `nf_vendas` (
  `id_nfv` int(11) NOT NULL AUTO_INCREMENT,
  `emissao` date NOT NULL,
  `valor` decimal(8,2) NOT NULL,
  `id_vendedor` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `id_fp` int(11) NOT NULL,
  PRIMARY KEY (`id_nfv`),
  KEY `id_vendedor` (`id_vendedor`),
  KEY `id_cliente` (`id_cliente`),
  KEY `id_fp` (`id_fp`),
  CONSTRAINT `nf_vendas_cli_fk` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `nf_vendas_fp_fk` FOREIGN KEY (`id_fp`) REFERENCES `forma_pagto` (`id_fp`),
  CONSTRAINT `nf_vendas_vend_fk` FOREIGN KEY (`id_vendedor`) REFERENCES `vendedores` (`id_vendedor`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `nf_vendas` */

insert  into `nf_vendas`(`id_nfv`,`emissao`,`valor`,`id_vendedor`,`id_cliente`,`id_fp`) values (1,'2026-04-26','875.00',1,1,1),(2,'2026-04-26','5600.00',2,2,2),(3,'2026-04-27','1540.00',3,3,3),(4,'2026-04-27','1260.00',4,4,1),(5,'2026-04-28','420.00',5,5,2),(6,'2026-04-28','1085.00',6,6,3),(7,'2026-04-29','1155.00',7,7,1),(8,'2026-04-29','6860.00',8,8,2),(9,'2026-04-30','1680.00',9,9,3),(10,'2026-04-30','427.50',10,10,1),(11,'2026-05-01','540.00',1,11,2),(12,'2026-05-01','444.00',1,12,3),(13,'2026-05-02','410.00',3,13,1),(14,'2026-05-02','770.00',4,14,2),(15,'2026-05-03','1505.00',5,15,3),(16,'2026-05-03','165.00',6,1,2),(17,'2026-05-04','178.00',7,2,2),(18,'2026-05-04','132.00',8,3,3),(19,'2026-05-05','742.50',9,4,1),(20,'2026-05-05','405.00',10,5,2),(21,'2026-09-18','1000.00',1,16,1),(22,'2026-09-18','2000.00',1,10,2),(23,'2026-05-10','336.00',2,18,2);

/*Table structure for table `produtos` */

DROP TABLE IF EXISTS `produtos`;

CREATE TABLE `produtos` (
  `id_produto` int(11) NOT NULL AUTO_INCREMENT,
  `descritivo` varchar(40) NOT NULL,
  `custo` decimal(8,2) NOT NULL,
  `lucro` int(11) NOT NULL,
  `venda` decimal(8,2) NOT NULL,
  `estoque` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  PRIMARY KEY (`id_produto`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `id_categoria_fk` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `produtos` */

insert  into `produtos`(`id_produto`,`descritivo`,`custo`,`lucro`,`venda`,`estoque`,`id_categoria`) values (1,'HD Externo 2TB','350.00',50,'845.53',75,1),(2,'HD Externo 1TB','200.00',40,'450.95',139,1),(3,'HD Externo 4TB','450.00',40,'838.53',129,1),(4,'HD Interno SSD 480GB','250.00',40,'563.68',118,1),(5,'HD Interno SSD 250GB','150.00',40,'338.21',89,1),(6,'Notebook Intel Core i3','1500.00',40,'2100.00',69,2),(7,'Notebook Intel Core i5','2000.00',40,'3500.00',129,2),(8,'Notebook Intel Core i7','2500.00',40,'3500.00',198,2),(9,'Placa-Mãe Gigabyte H410M S2','500.00',40,'770.00',83,3),(10,'Placa-Mãe Gigabyte C621 AORUS XTREME','600.00',40,'840.00',144,3),(11,'Placa-Mãe Gigabyte GA-E6010N','700.00',40,'980.00',198,3),(12,'Mouse Gamer BLACK HAWK OM-703','100.00',40,'248.02',49,4),(13,'Mouse Gamer SPIDER VENOM OM-704','200.00',40,'496.05',3,4),(14,'Mouse Gamer SPIDER TARANTULA OM-702','300.00',40,'744.05',349,4),(15,'Mouse Gamer PRO M7','400.00',40,'901.89',248,4),(16,'Pendrive 32GB','30.00',50,'65.89',299,6),(17,'Pendrive 64GB','50.00',40,'102.49',249,6),(18,'Pendrive 128GB','80.00',35,'158.13',198,6),(19,'Teclado Mecânico Gamer','150.00',45,'318.45',98,7),(20,'Teclado Sem Fio','80.00',50,'175.69',148,7),(21,'Monitor LED 24\"','400.00',40,'745.36',89,8),(22,'Monitor Curvo 27\"','700.00',35,'945.00',59,8),(23,'Impressora Jato de Tinta Colorida','300.00',40,'614.92',74,9),(25,'Cabo HDMI 2m','15.00',60,'38.64',398,10),(26,'Adaptador USB-C para HDMI','40.00',50,'96.64',199,10),(27,'Gabinete Gamer com LED','250.00',40,'512.44',109,5),(28,'Gabinete ATX Mid-Tower','150.00',50,'329.43',159,5),(29,'SSD M.2 NVMe 500GB','300.00',40,'676.41',99,1),(30,'Memória RAM 8GB DDR4','120.00',50,'263.54',179,3),(31,'Webcam Full HD 1080p','120.00',40,'168.00',4,10);

/*Table structure for table `vendedores` */

DROP TABLE IF EXISTS `vendedores`;

CREATE TABLE `vendedores` (
  `id_vendedor` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(40) NOT NULL,
  `comissao` int(11) NOT NULL,
  `salario_fixo` decimal(8,2) DEFAULT NULL,
  `sexo` enum('F','M') DEFAULT NULL,
  PRIMARY KEY (`id_vendedor`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

/*Data for the table `vendedores` */

insert  into `vendedores`(`id_vendedor`,`nome`,`comissao`,`salario_fixo`,`sexo`) values (1,'Gilmar Cação',20,'1200.00','M'),(2,'Arnaldo Sanchez',10,'1597.00','M'),(3,'Fernando Tiosso',15,'1200.00','M'),(4,'Carlos Bifi',10,'1200.00','M'),(5,'Francisco Silva',10,'1200.00','M'),(6,'Marilia Souza',15,'1200.00','F'),(7,'Natalia',15,'1200.00','F'),(8,'Isabela',10,'1597.00','F'),(9,'Ligia Maria',8,'1500.00','F'),(10,'Patrícia Mendes',12,'1300.00','F'),(11,'Wdson de Oliveira',50,'3500.00','M'),(12,'Antonio José',10,'1000.00','M');

/* Procedure structure for procedure `proc_rel_clientes` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_rel_clientes` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_rel_clientes`(in cod int)
begin
  if (cod is null) then
     select * from clientes;
  else
   if (cod in (select id_cliente from clientes)) then
      select * from clientes where id_cliente = cod;
   else
     select concat("Cliente ",cod, " não cadastrado!!") as msg;
   end if;
  end if;
end */$$
DELIMITER ;

/* Procedure structure for procedure `proc_rel_nf` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_rel_nf` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_rel_nf`(in nfv int)
begin
 if (nfv in (select id_nfv from nf_vendas)) then
   select p.descritivo "Produto",
          iv.quantidade "Quantidade",
          iv.venda "Valor_Unitário",
          iv.quantidade*iv.venda "SubTotal"
   from produtos p inner JOIN itens_nfv iv
   on (p.id_produto=iv.id_produto)
   where iv.id_nfv = nfv;
 else
  select concat("Nota fiscal ",nfv," não cadastrada") as msg;
 end if;
end */$$
DELIMITER ;

/* Procedure structure for procedure `proc_rel_prod_cate` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_rel_prod_cate` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_rel_prod_cate`(in codc int)
begin
  if (codc in (select id_categoria from categorias)) then
   if (codc in (select distinct id_categoria from produtos)) then
     select c.id_categoria "Código",
            c.descritivo "Categoria",
            p.descritivo "Produto"
     from categorias c inner join produtos p
     on (c.id_categoria=p.id_categoria)
     where p.id_categoria = codc;
   else
     select concat("Categoria ",codc, " não possui produtos") as msg;
   end if;
  else
     select concat("Categoria não cadastrada")as msg;  
  end if;
end */$$
DELIMITER ;

/* Procedure structure for procedure `proc_rel_vendas` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_rel_vendas` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_rel_vendas`(in datai date, dataf date)
begin
 if (EXISTS(select * from nf_vendas 
            where emissao BETWEEN datai and dataf)) then
  select nf.id_nfv "NroNF", 
     concat("R$ ",format(nf.valor,2,"de_DE")) "Valor",
     DATE_FORMAT(nf.emissao,"%d/%m/%Y") "Emissão",
     v.nome "Vendedor"
  from vendedores v inner join nf_vendas nf
  on (v.id_vendedor=nf.id_vendedor)
  where emissao BETWEEN datai AND dataf;
 else
   select concat("Não existe registros para o periodo indicado de ",date_format(datai,"%d/%m/%Y"), " a ", 
   date_format(dataf,"%d/%m/%Y")) as msg;
 end if;
end */$$
DELIMITER ;

/* Procedure structure for procedure `proc_rel_vendedor` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_rel_vendedor` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_rel_vendedor`(in codv int)
begin
 if (codv in (select id_vendedor from vendedores)) then
   if (codv in (select id_vendedor from nf_vendas)) then
     select v.id_vendedor "Código",
            v.nome "Vendedor",
      concat("R$ ",format(sum(nf.valor),2,"de_DE")) "Total_Vendido",
      concat(v.comissao," %") "Comissão",
      concat("R$ ",format(sum(nf.valor)*v.comissao/100,2,"de_DE")) "Valor_Comissão"
     from vendedores v inner join nf_vendas nf
     on (v.id_vendedor=nf.id_vendedor) 
     where v.id_vendedor = codv;
   else
    select concat("Vendedor ",codv, " não possui vendas") as msg;
   end if;
 else 
   select concat("Vendedor ",codv, " não cadastrado") as msg;
 end if;
end */$$
DELIMITER ;

/* Procedure structure for procedure `proc_tabela_precos` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_tabela_precos` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`localhost` PROCEDURE `proc_tabela_precos`(in cod int)
begin
  # corpo da procedure
  if (cod = 1) then
   select id_produto "Código",
          descritivo "Produto",
          concat("R$ ",format(custo,2,"de_DE")) "Custo",
          concat("R$ ",format(venda,2,"de_DE")) "Venda"
   from produtos;
  else
   if (cod = 2) then
     SELECT id_produto "Código",
       descritivo "Produto",
       CONCAT("R$ ",FORMAT(venda,2,"de_DE")) "Venda"
     FROM produtos;
   else
    select concat("Parâmetro ",cod, " inválido") as msg;   
   end if;
  end if;
end */$$
DELIMITER ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
