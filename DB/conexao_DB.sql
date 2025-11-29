-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: conexao_estagio_db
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

USE conexao-rds;

-- Table structure for table `acesso_log_candidato`
--

DROP TABLE IF EXISTS `acesso_log_candidato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acesso_log_candidato` (
  `Tipo_usuario` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_acesso_log` int NOT NULL AUTO_INCREMENT,
  `FK_candidato_acesso` int NOT NULL,
  `Nome` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Data_e_Hora` datetime NOT NULL,
  `2FA` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_acesso_log`),
  KEY `FK_candidato_acesso_idx` (`FK_candidato_acesso`),
  CONSTRAINT `FK_candidato_acesso` FOREIGN KEY (`FK_candidato_acesso`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acesso_log_candidato`
--

LOCK TABLES `acesso_log_candidato` WRITE;
/*!40000 ALTER TABLE `acesso_log_candidato` DISABLE KEYS */;
INSERT INTO `acesso_log_candidato` VALUES ('candidato',44,2,'Hygor Felipe','2025-10-01 19:46:55','Jaqueline'),('adm',45,0,'Hygor Felipe','2025-10-01 19:46:35','07/09/1999');
/*!40000 ALTER TABLE `acesso_log_candidato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `acesso_log_empresa`
--

DROP TABLE IF EXISTS `acesso_log_empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acesso_log_empresa` (
  `ID_acesso_log_empresa` int NOT NULL AUTO_INCREMENT,
  `Tipo_usuario` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Nome_empresa` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Data_Hora` datetime NOT NULL,
  `2FA` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FK_empresa_acesso` int NOT NULL,
  PRIMARY KEY (`ID_acesso_log_empresa`),
  KEY `FK_empresa_acesso_idx` (`FK_empresa_acesso`),
  CONSTRAINT `FK_empresa_acesso` FOREIGN KEY (`FK_empresa_acesso`) REFERENCES `empresa_cad` (`ID_empresa_cad`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acesso_log_empresa`
--

LOCK TABLES `acesso_log_empresa` WRITE;
/*!40000 ALTER TABLE `acesso_log_empresa` DISABLE KEYS */;
INSERT INTO `acesso_log_empresa` VALUES (7,'empresa','Soluções Inovadoras LTDA','2024-06-20 23:17:30','',1),(8,'empresa','DataMax S.A.','2024-06-21 14:29:32','',2),(24,'empresa','DataTech','2024-06-21 13:38:03','',5);
/*!40000 ALTER TABLE `acesso_log_empresa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aplicacao`
--

DROP TABLE IF EXISTS `aplicacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aplicacao` (
  `ID_aplicacao` int NOT NULL AUTO_INCREMENT,
  `FK_ID_CadastroVagas` int NOT NULL,
  `FK_ID_candidato` int NOT NULL,
  `DataAplicacao` date NOT NULL,
  PRIMARY KEY (`ID_aplicacao`),
  KEY `FK_ID_CadastroVagas_idx` (`FK_ID_CadastroVagas`),
  KEY `FK_ID_candidato_idx` (`FK_ID_candidato`),
  CONSTRAINT `FK_ID_CadastroVagas` FOREIGN KEY (`FK_ID_CadastroVagas`) REFERENCES `cadastro_vagas` (`ID_CadastroVagas`),
  CONSTRAINT `FK_ID_candidato` FOREIGN KEY (`FK_ID_candidato`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aplicacao`
--

LOCK TABLES `aplicacao` WRITE;
/*!40000 ALTER TABLE `aplicacao` DISABLE KEYS */;
INSERT INTO `aplicacao` VALUES (13,2,2,'0000-00-00'),(14,6,2,'0000-00-00'),(16,4,2,'0000-00-00');
/*!40000 ALTER TABLE `aplicacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cadastro_vagas`
--

DROP TABLE IF EXISTS `cadastro_vagas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadastro_vagas` (
  `ID_CadastroVagas` int NOT NULL AUTO_INCREMENT,
  `FK_empresa_vagas` int NOT NULL,
  `skill_vaga` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `titulo_vaga` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tecnologias` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_encerramento` date NOT NULL,
  `nome_empresa` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tamanho_empresa` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `modelo_trabalho` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `salario` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `tipo_contrato` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `descricao` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `atividades` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `requisitos` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `data_publicacao` date NOT NULL,
  PRIMARY KEY (`ID_CadastroVagas`),
  KEY `FK_empresa_vaga_idx` (`FK_empresa_vagas`),
  CONSTRAINT `FK_empresa_vaga` FOREIGN KEY (`FK_empresa_vagas`) REFERENCES `empresa_cad` (`ID_empresa_cad`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cadastro_vagas`
--

LOCK TABLES `cadastro_vagas` WRITE;
/*!40000 ALTER TABLE `cadastro_vagas` DISABLE KEYS */;
INSERT INTO `cadastro_vagas` VALUES (2,2,'back-end','Estagiário em Ciência de Dados','python,sqlite','2024-10-31','DataMax S.A.','pequena-media','Presencial','2.000','estagio','A DataMax é uma empresa líder em soluções de big data, ajudando empresas a tomar decisões baseadas em dados','Limpeza e análise de dados, desenvolvimento de modelos de machine learning.','Conhecimento em SQL e Python, familiaridade com conceitos de machine learning.','0000-00-00'),(3,3,'front-end','Estagiário em Desenvolvimento Full Stack','java,angular,spring','2024-11-15','TechNova S.A.','pequena-media','hibrido','1.800','estagio','A TechNova é uma empresa de tecnologia que oferece soluções inovadoras para empresas de diversos setores.','Desenvolvimento de funcionalidades no front-end e back-end.','Conhecimento em Java e Spring Boot, familiaridade com Angular.','0000-00-00'),(4,4,'back-end','Estagiário em Análise de Dados','python,r','2024-11-30','DataFlow LTDA','grande-empresa','Presencial','2.200','estagio','A DataFlow é uma empresa líder em análise de dados, ajudando empresas a tomar decisões baseadas em dados.','Análise exploratória de dados, criação de relatórios e dashboards.','Conhecimento em R e Python, familiaridade com conceitos de estatística.','0000-00-00'),(5,2,'front-end','Estagiário em Desenvolvimento de Software','front-end','2024-10-30','DataMax S.A.','microempresa','Home-office(remoto)','1.500','estagio','tal','tal','tal','0000-00-00'),(6,1,'front-end','Estagiário front end','front-end,react,javaScript','2024-08-30','solucoes inovadoras','grande-empresa','Home-office(remoto)','1.500','estagio','tal','tal','tal','0000-00-00'),(7,3,'fullstack','Estagiário de Desenvolvimento Web','react,django','2024-07-30','TechNova S.A.','pequena-media','Presencial','1.200','estagio','Auxiliar no desenvolvimento de sistemas web usando Django e React.','Participar do ciclo de desenvolvimento de software.\r\nCriar e manter APIs RESTful.\r\nDesenvolver interfaces de usuário responsivas.','Cursando Ciência da Computação, Engenharia de Software ou áreas afins.\r\nConhecimento em Python e JavaScript.\r\nInteresse em desenvolvimento web.','0000-00-00'),(8,5,'back-end','Estagiário de Análise de Dados','java,php,python,sql_server','2024-08-15','DataTech','pequena-media','hibrido','1.000','estagio',' Apoiar na análise e visualização de dados para tomada de decisões.','Coletar e limpar dados.\r\nCriar dashboards e relatórios.\r\nRealizar análises exploratórias.','Cursando Estatística, Ciência de Dados ou áreas relacionadas.\r\nConhecimento em SQL e ferramentas de BI.','0000-00-00');
/*!40000 ALTER TABLE `cadastro_vagas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `candidato`
--

DROP TABLE IF EXISTS `candidato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `candidato` (
  `Tipo_usuario` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_candidato` int NOT NULL AUTO_INCREMENT,
  `Nome` varchar(30) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Sobrenome` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Email` varchar(40) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Telefone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `CPF` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `Senha` varchar(250) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `candidato`
--

LOCK TABLES `candidato` WRITE;
/*!40000 ALTER TABLE `candidato` DISABLE KEYS */;
INSERT INTO `candidato` VALUES ('adm',0,'Hygor Felipe','','hygorAdm@gmail.com','','','12345678'),('candidato',2,'Hygor Felipe','Silva Xavier Cortes','hygor.fsxc@gmail.com','(21) 11111-1122','188.888.888-88','12345678'),('candidato',10,'Sarah ','dos Santos de Aguiar de castro','sarahaguiar@gmail.com','(21) 98765-4321','188.888.888-88','naomeama');
/*!40000 ALTER TABLE `candidato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empresa_cad`
--

DROP TABLE IF EXISTS `empresa_cad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empresa_cad` (
  `Tipo_usuario` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ID_empresa_cad` int NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(155) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_empresa` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `senha` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `qlt_estagiarios` int NOT NULL,
  `tamanho_empresa` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_empresa_cad`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empresa_cad`
--

LOCK TABLES `empresa_cad` WRITE;
/*!40000 ALTER TABLE `empresa_cad` DISABLE KEYS */;
INSERT INTO `empresa_cad` VALUES ('empresa',1,'Soluções Inovadoras Tecnologia Limitada','Soluções Inovadoras LTDA','contato@solucoesinovadoras.com.br','38.654.919/0001-71','(21) 91234-5678','12345678',2,'pequena-media'),('empresa',2,'DataMax Soluções em Big Data S.A.','DataMax S.A.','rh@datamax.com.br','91.260.871/0001-08','(11) 98765-4320','12345678',3,'pequena-media'),('empresa',3,'TechNova Soluções em Tecnologia S.A.','TechNova S.A.','recrutamento@technova.com.br','67.918.452/0001-28','(31) 92345-6789','12345678',2,'pequena-media'),('empresa',4,'DataFlow Análise de Dados Limitada','DataFlow LTDA','vagas@dataflow.com.br','18.394.821/0001-15','(11) 98765-4321','12345678',3,'grande'),('empresa',5,'DataTech Analytics S.A.','DataTech','recrutamento@datatech.com','98.765.432/0001-98','(21) 91234-5678','12345678',2,'pequena-media');
/*!40000 ALTER TABLE `empresa_cad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `formacao`
--

DROP TABLE IF EXISTS `formacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `formacao` (
  `ID_formacao` int NOT NULL AUTO_INCREMENT,
  `FK_candidato_form` int NOT NULL,
  `tipo_ensino` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `periodo_curso` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `instituicao_ensino` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipo_formacao` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `curso` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_termino` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_formacao`),
  KEY `FK_candidato_idx` (`FK_candidato_form`),
  CONSTRAINT `FK_candidato_form` FOREIGN KEY (`FK_candidato_form`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `formacao`
--

LOCK TABLES `formacao` WRITE;
/*!40000 ALTER TABLE `formacao` DISABLE KEYS */;
INSERT INTO `formacao` VALUES (69,2,'presencial','noturno','unisuam','tecnologo','Analise e desenvolvimento de sistemas','2025'),(70,10,'semipresencial','noturno','anhanguera','bacharelado','Fisioterapia','2028');
/*!40000 ALTER TABLE `formacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habilidades`
--

DROP TABLE IF EXISTS `habilidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habilidades` (
  `ID_habilidades` int NOT NULL AUTO_INCREMENT,
  `FK_candidatoHab` int NOT NULL,
  `tecnologias` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sobre` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_habilidades`),
  KEY `FK_candidatoHab_idx` (`FK_candidatoHab`),
  CONSTRAINT `FK_candidatoHab` FOREIGN KEY (`FK_candidatoHab`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habilidades`
--

LOCK TABLES `habilidades` WRITE;
/*!40000 ALTER TABLE `habilidades` DISABLE KEYS */;
INSERT INTO `habilidades` VALUES (2,2,'javaScript, php, mysql, html, css','meu nome é hygor');
/*!40000 ALTER TABLE `habilidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `infog_candidato`
--

DROP TABLE IF EXISTS `infog_candidato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `infog_candidato` (
  `ID_InfoG` int NOT NULL AUTO_INCREMENT,
  `FK_candidato` int NOT NULL,
  `data_nasc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `genero` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `2FA_pergunta` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `2FA_resposta` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `estado_civil` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `link_L` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `link_P` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `img_Profile` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_InfoG`),
  KEY `FK_candidato_idx` (`FK_candidato`),
  CONSTRAINT `FK_candidato` FOREIGN KEY (`FK_candidato`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `infog_candidato`
--

LOCK TABLES `infog_candidato` WRITE;
/*!40000 ALTER TABLE `infog_candidato` DISABLE KEYS */;
INSERT INTO `infog_candidato` VALUES (3,2,'07/09/1999','masculino','nome-mae','Jaqueline','solteiro','http://localhost/Site%20conexao%20estagios/formulario_informa%C3%A7oes_gerais.php','http://localhost/Site%20conexao%20estagios/formulario_informa%C3%A7oes_gerais.php','pic_img/WhatsApp Image 2024-01-10 at 23.46.39.jpeg'),(21,10,'28/09/2004','feminino','data-nascimento','28/09/2004','solteiro','','',''),(23,0,'','','data-nascimento','07/09/1999','','','','');
/*!40000 ALTER TABLE `infog_candidato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `localidade`
--

DROP TABLE IF EXISTS `localidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `localidade` (
  `ID_localidade` int NOT NULL AUTO_INCREMENT,
  `FK_candidato_local` int NOT NULL,
  `cep` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `endereco` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` int NOT NULL,
  `complemento` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_localidade`),
  KEY `FK_candidato_local_idx` (`FK_candidato_local`),
  CONSTRAINT `FK_candidato_local` FOREIGN KEY (`FK_candidato_local`) REFERENCES `candidato` (`ID_candidato`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `localidade`
--

LOCK TABLES `localidade` WRITE;
/*!40000 ALTER TABLE `localidade` DISABLE KEYS */;
INSERT INTO `localidade` VALUES (23,2,'23580250','Estrada da Paciência',0,'','Paciência','Rio de Janeiro','RJ'),(24,10,'23066227','Rua Vinte e Três',0,'','Paciência','Rio de Janeiro','RJ');
/*!40000 ALTER TABLE `localidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `localidade_empresa`
--

DROP TABLE IF EXISTS `localidade_empresa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `localidade_empresa` (
  `ID_localidadeEmpresa` int NOT NULL AUTO_INCREMENT,
  `FK_empresa_cad` int NOT NULL,
  `cep` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `endereco` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` int NOT NULL,
  `complemento` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`ID_localidadeEmpresa`),
  KEY `FK_empresa_cad_idx` (`FK_empresa_cad`),
  CONSTRAINT `FK_empresa_cad` FOREIGN KEY (`FK_empresa_cad`) REFERENCES `empresa_cad` (`ID_empresa_cad`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `localidade_empresa`
--

LOCK TABLES `localidade_empresa` WRITE;
/*!40000 ALTER TABLE `localidade_empresa` DISABLE KEYS */;
INSERT INTO `localidade_empresa` VALUES (1,1,'23595039','Rua E',0,'','Santa Cruz','Rio de Janeiro','RJ'),(2,2,'13105812','Rua do Melro',0,'','Residencial Parque das Araucárias','Campinas','SP'),(3,3,'31742525','Rua João da Silva',0,'','Jardim Felicidade','Belo Horizonte','MG'),(5,4,'19901060','Rua Campos Novos Paulista',0,'','Jardim Matilde','Ourinhos','SP'),(6,5,'27273670','Rua Sapucaia',0,'','Siderlândia','Volta Redonda','RJ');
/*!40000 ALTER TABLE `localidade_empresa` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-05 17:37:59
