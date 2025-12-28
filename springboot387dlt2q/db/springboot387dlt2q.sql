-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: springboot387dlt2q
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `springboot387dlt2q`
--

/*!40000 DROP DATABASE IF EXISTS `springboot387dlt2q`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `springboot387dlt2q` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `springboot387dlt2q`;

--
-- Table structure for table `aboutus`
--

DROP TABLE IF EXISTS `aboutus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `aboutus` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='关于我们';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aboutus`
--

LOCK TABLES `aboutus` WRITE;
/*!40000 ALTER TABLE `aboutus` DISABLE KEYS */;
INSERT INTO `aboutus` VALUES (1,'2025-04-25 14:49:13','关于我们','ABOUT US','当你设想门外是寒冷可怕的世界时，你还应该开门出去看看，是否真的如此。如果你有信心，你对前途就不犹豫了。如果你有勇气，你就不怕前途是否有困难或危险了每个人心中都应有两盏灯，一盏是希望的灯，一盏是勇气的灯。有了这两盏灯，我们就不怕海上的黑暗和风涛的险恶了。人的一生很像是在雾中行走。远远望去，只是迷蒙一片，辨不出方向和吉凶。可是，当你鼓起勇气，放下恐惧和怀疑，一步一步向前走去的时候，你就会发现，每走一步，你都能把下一步路看得清楚一点。“往前走，别站在远远的地方观望！”你就可以找到你的方向。','upload/aboutus_picture1.jpg','upload/aboutus_picture2.jpg','upload/aboutus_picture3.jpg');
/*!40000 ALTER TABLE `aboutus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussjiankangzhishi`
--

DROP TABLE IF EXISTS `discussjiankangzhishi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussjiankangzhishi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康知识评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussjiankangzhishi`
--

LOCK TABLES `discussjiankangzhishi` WRITE;
/*!40000 ALTER TABLE `discussjiankangzhishi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussjiankangzhishi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum`
--

DROP TABLE IF EXISTS `forum`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forum` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '帖子内容',
  `parentid` bigint(20) DEFAULT NULL COMMENT '父节点id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `isdone` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `istop` int(11) DEFAULT '0' COMMENT '是否置顶',
  `toptime` datetime DEFAULT NULL COMMENT '置顶时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `cover` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `isanon` int(11) DEFAULT '0' COMMENT '是否匿名(1:是,0:否)',
  `delflag` int(11) DEFAULT '0' COMMENT '是否删除(1:是,0:否)',
  PRIMARY KEY (`id`),
  KEY `typename` (`typename`),
  CONSTRAINT `forum_ibfk_1` FOREIGN KEY (`typename`) REFERENCES `forumtype` (`typename`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='互动交流';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum`
--

LOCK TABLES `forum` WRITE;
/*!40000 ALTER TABLE `forum` DISABLE KEYS */;
INSERT INTO `forum` VALUES (1,'2025-04-25 14:49:13','帖子标题1','帖子内容1',0,1,'用户名1','upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg','开放',0,'2025-04-25 22:49:13','分类名称1','upload/forum_cover1.jpg,upload/forum_cover2.jpg,upload/forum_cover3.jpg',1,0),(2,'2025-04-25 14:49:13','帖子标题2','帖子内容2',0,2,'用户名2','upload/forum_avatarurl2.jpg,upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg','开放',0,'2025-04-25 22:49:13','分类名称2','upload/forum_cover2.jpg,upload/forum_cover3.jpg,upload/forum_cover4.jpg',2,0),(3,'2025-04-25 14:49:13','帖子标题3','帖子内容3',0,3,'用户名3','upload/forum_avatarurl3.jpg,upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg','开放',0,'2025-04-25 22:49:13','分类名称3','upload/forum_cover3.jpg,upload/forum_cover4.jpg,upload/forum_cover5.jpg',3,0),(4,'2025-04-25 14:49:13','帖子标题4','帖子内容4',0,4,'用户名4','upload/forum_avatarurl4.jpg,upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg','开放',0,'2025-04-25 22:49:13','分类名称4','upload/forum_cover4.jpg,upload/forum_cover5.jpg,upload/forum_cover6.jpg',4,0),(5,'2025-04-25 14:49:13','帖子标题5','帖子内容5',0,5,'用户名5','upload/forum_avatarurl5.jpg,upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg','开放',0,'2025-04-25 22:49:13','分类名称5','upload/forum_cover5.jpg,upload/forum_cover6.jpg,upload/forum_cover7.jpg',5,0),(6,'2025-04-25 14:49:13','帖子标题6','帖子内容6',0,6,'用户名6','upload/forum_avatarurl6.jpg,upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg','开放',0,'2025-04-25 22:49:13','分类名称6','upload/forum_cover6.jpg,upload/forum_cover7.jpg,upload/forum_cover8.jpg',6,0),(7,'2025-04-25 14:49:13','帖子标题7','帖子内容7',0,7,'用户名7','upload/forum_avatarurl7.jpg,upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg','开放',0,'2025-04-25 22:49:13','分类名称7','upload/forum_cover7.jpg,upload/forum_cover8.jpg,upload/forum_cover1.jpg',7,0),(8,'2025-04-25 14:49:13','帖子标题8','帖子内容8',0,8,'用户名8','upload/forum_avatarurl8.jpg,upload/forum_avatarurl1.jpg,upload/forum_avatarurl2.jpg','开放',0,'2025-04-25 22:49:13','分类名称8','upload/forum_cover8.jpg,upload/forum_cover1.jpg,upload/forum_cover2.jpg',8,0);
/*!40000 ALTER TABLE `forum` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumreport`
--

DROP TABLE IF EXISTS `forumreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumreport` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `forumid` bigint(20) DEFAULT NULL COMMENT '论坛id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '帖子标题',
  `userid` bigint(20) NOT NULL COMMENT '举报用户id',
  `username` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '举报用户名',
  `reporteduserid` bigint(20) NOT NULL COMMENT '被举报用户id',
  `reportedusername` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '被举报用户名',
  `reason` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '举报原因',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片补充',
  `handleadvise` longtext COLLATE utf8mb4_unicode_ci COMMENT '处理建议',
  `status` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '处理中' COMMENT '状态',
  `reporttype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '主题帖举报' COMMENT '举报类型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='互动交流举报';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumreport`
--

LOCK TABLES `forumreport` WRITE;
/*!40000 ALTER TABLE `forumreport` DISABLE KEYS */;
INSERT INTO `forumreport` VALUES (1,'2025-04-25 14:49:13',1,'帖子标题1',1,'举报用户名1',1,'被举报用户名1','举报原因1','upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg','处理建议1','处理中','主题帖举报'),(2,'2025-04-25 14:49:13',2,'帖子标题2',2,'举报用户名2',2,'被举报用户名2','举报原因2','upload/forumreport_picture2.jpg,upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg','处理建议2','处理中','主题帖举报'),(3,'2025-04-25 14:49:13',3,'帖子标题3',3,'举报用户名3',3,'被举报用户名3','举报原因3','upload/forumreport_picture3.jpg,upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg','处理建议3','处理中','主题帖举报'),(4,'2025-04-25 14:49:13',4,'帖子标题4',4,'举报用户名4',4,'被举报用户名4','举报原因4','upload/forumreport_picture4.jpg,upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg','处理建议4','处理中','主题帖举报'),(5,'2025-04-25 14:49:13',5,'帖子标题5',5,'举报用户名5',5,'被举报用户名5','举报原因5','upload/forumreport_picture5.jpg,upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg','处理建议5','处理中','主题帖举报'),(6,'2025-04-25 14:49:13',6,'帖子标题6',6,'举报用户名6',6,'被举报用户名6','举报原因6','upload/forumreport_picture6.jpg,upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg','处理建议6','处理中','主题帖举报'),(7,'2025-04-25 14:49:13',7,'帖子标题7',7,'举报用户名7',7,'被举报用户名7','举报原因7','upload/forumreport_picture7.jpg,upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg','处理建议7','处理中','主题帖举报'),(8,'2025-04-25 14:49:13',8,'帖子标题8',8,'举报用户名8',8,'被举报用户名8','举报原因8','upload/forumreport_picture8.jpg,upload/forumreport_picture1.jpg,upload/forumreport_picture2.jpg','处理建议8','处理中','主题帖举报');
/*!40000 ALTER TABLE `forumreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forumtype`
--

DROP TABLE IF EXISTS `forumtype`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `forumtype` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `typename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`),
  KEY `forumtype_8c3y` (`typename`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='互动交流类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forumtype`
--

LOCK TABLES `forumtype` WRITE;
/*!40000 ALTER TABLE `forumtype` DISABLE KEYS */;
INSERT INTO `forumtype` VALUES (1,'2025-04-25 14:49:13','分类名称1'),(2,'2025-04-25 14:49:13','分类名称2'),(3,'2025-04-25 14:49:13','分类名称3'),(4,'2025-04-25 14:49:13','分类名称4'),(5,'2025-04-25 14:49:13','分类名称5'),(6,'2025-04-25 14:49:13','分类名称6'),(7,'2025-04-25 14:49:13','分类名称7'),(8,'2025-04-25 14:49:13','分类名称8');
/*!40000 ALTER TABLE `forumtype` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangjihua`
--

DROP TABLE IF EXISTS `jiankangjihua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangjihua` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `fengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '封面',
  `yinshijianyi` longtext COLLATE utf8mb4_unicode_ci COMMENT '饮食建议',
  `yundongtuijian` longtext COLLATE utf8mb4_unicode_ci COMMENT '运动推荐',
  `zuoxidiaozheng` longtext COLLATE utf8mb4_unicode_ci COMMENT '作息调整',
  `jianyishijian` date DEFAULT NULL COMMENT '建议时间',
  `xiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '详情',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康计划';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangjihua`
--

LOCK TABLES `jiankangjihua` WRITE;
/*!40000 ALTER TABLE `jiankangjihua` DISABLE KEYS */;
INSERT INTO `jiankangjihua` VALUES (1,'2025-04-25 14:49:13','标题1','upload/jiankangjihua_fengmian1.jpg,upload/jiankangjihua_fengmian2.jpg,upload/jiankangjihua_fengmian3.jpg','饮食建议1','运动推荐1','作息调整1','2025-04-25','详情1','用户账号1','用户姓名1'),(2,'2025-04-25 14:49:13','标题2','upload/jiankangjihua_fengmian2.jpg,upload/jiankangjihua_fengmian3.jpg,upload/jiankangjihua_fengmian4.jpg','饮食建议2','运动推荐2','作息调整2','2025-04-25','详情2','用户账号2','用户姓名2'),(3,'2025-04-25 14:49:13','标题3','upload/jiankangjihua_fengmian3.jpg,upload/jiankangjihua_fengmian4.jpg,upload/jiankangjihua_fengmian5.jpg','饮食建议3','运动推荐3','作息调整3','2025-04-25','详情3','用户账号3','用户姓名3'),(4,'2025-04-25 14:49:13','标题4','upload/jiankangjihua_fengmian4.jpg,upload/jiankangjihua_fengmian5.jpg,upload/jiankangjihua_fengmian6.jpg','饮食建议4','运动推荐4','作息调整4','2025-04-25','详情4','用户账号4','用户姓名4'),(5,'2025-04-25 14:49:13','标题5','upload/jiankangjihua_fengmian5.jpg,upload/jiankangjihua_fengmian6.jpg,upload/jiankangjihua_fengmian7.jpg','饮食建议5','运动推荐5','作息调整5','2025-04-25','详情5','用户账号5','用户姓名5'),(6,'2025-04-25 14:49:13','标题6','upload/jiankangjihua_fengmian6.jpg,upload/jiankangjihua_fengmian7.jpg,upload/jiankangjihua_fengmian8.jpg','饮食建议6','运动推荐6','作息调整6','2025-04-25','详情6','用户账号6','用户姓名6'),(7,'2025-04-25 14:49:13','标题7','upload/jiankangjihua_fengmian7.jpg,upload/jiankangjihua_fengmian8.jpg,upload/jiankangjihua_fengmian1.jpg','饮食建议7','运动推荐7','作息调整7','2025-04-25','详情7','用户账号7','用户姓名7'),(8,'2025-04-25 14:49:13','标题8','upload/jiankangjihua_fengmian8.jpg,upload/jiankangjihua_fengmian1.jpg,upload/jiankangjihua_fengmian2.jpg','饮食建议8','运动推荐8','作息调整8','2025-04-25','详情8','用户账号8','用户姓名8');
/*!40000 ALTER TABLE `jiankangjihua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangshuju`
--

DROP TABLE IF EXISTS `jiankangshuju`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangshuju` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `dianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `shengao` double DEFAULT NULL COMMENT '身高',
  `tizhong` double DEFAULT NULL COMMENT '体重',
  `xueya` double DEFAULT NULL COMMENT '血压',
  `xinlv` double DEFAULT NULL COMMENT '心率',
  `xuezhi` double DEFAULT NULL COMMENT '血脂',
  `xuetang` double DEFAULT NULL COMMENT '血糖',
  `shuimianzhuangkuang` longtext COLLATE utf8mb4_unicode_ci COMMENT '睡眠状况',
  `xinlijiankang` longtext COLLATE utf8mb4_unicode_ci COMMENT '心里健康',
  `jiankangqingkuang` longtext COLLATE utf8mb4_unicode_ci COMMENT '健康情况',
  `dengjishijian` date DEFAULT NULL COMMENT '登记时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康数据';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangshuju`
--

LOCK TABLES `jiankangshuju` WRITE;
/*!40000 ALTER TABLE `jiankangshuju` DISABLE KEYS */;
INSERT INTO `jiankangshuju` VALUES (1,'2025-04-25 14:49:13','用户账号1','用户姓名1','性别1','upload/jiankangshuju_touxiang1.jpg,upload/jiankangshuju_touxiang2.jpg,upload/jiankangshuju_touxiang3.jpg','13823888881',1,1,1,1,1,1,1,'睡眠状况1','心里健康1','健康情况1','2025-04-25'),(2,'2025-04-25 14:49:13','用户账号2','用户姓名2','性别2','upload/jiankangshuju_touxiang2.jpg,upload/jiankangshuju_touxiang3.jpg,upload/jiankangshuju_touxiang4.jpg','13823888882',2,2,2,2,2,2,2,'睡眠状况2','心里健康2','健康情况2','2025-04-25'),(3,'2025-04-25 14:49:13','用户账号3','用户姓名3','性别3','upload/jiankangshuju_touxiang3.jpg,upload/jiankangshuju_touxiang4.jpg,upload/jiankangshuju_touxiang5.jpg','13823888883',3,3,3,3,3,3,3,'睡眠状况3','心里健康3','健康情况3','2025-04-25'),(4,'2025-04-25 14:49:13','用户账号4','用户姓名4','性别4','upload/jiankangshuju_touxiang4.jpg,upload/jiankangshuju_touxiang5.jpg,upload/jiankangshuju_touxiang6.jpg','13823888884',4,4,4,4,4,4,4,'睡眠状况4','心里健康4','健康情况4','2025-04-25'),(5,'2025-04-25 14:49:13','用户账号5','用户姓名5','性别5','upload/jiankangshuju_touxiang5.jpg,upload/jiankangshuju_touxiang6.jpg,upload/jiankangshuju_touxiang7.jpg','13823888885',5,5,5,5,5,5,5,'睡眠状况5','心里健康5','健康情况5','2025-04-25'),(6,'2025-04-25 14:49:13','用户账号6','用户姓名6','性别6','upload/jiankangshuju_touxiang6.jpg,upload/jiankangshuju_touxiang7.jpg,upload/jiankangshuju_touxiang8.jpg','13823888886',6,6,6,6,6,6,6,'睡眠状况6','心里健康6','健康情况6','2025-04-25'),(7,'2025-04-25 14:49:13','用户账号7','用户姓名7','性别7','upload/jiankangshuju_touxiang7.jpg,upload/jiankangshuju_touxiang8.jpg,upload/jiankangshuju_touxiang1.jpg','13823888887',7,7,7,7,7,7,7,'睡眠状况7','心里健康7','健康情况7','2025-04-25'),(8,'2025-04-25 14:49:13','用户账号8','用户姓名8','性别8','upload/jiankangshuju_touxiang8.jpg,upload/jiankangshuju_touxiang1.jpg,upload/jiankangshuju_touxiang2.jpg','13823888888',8,8,8,8,8,8,8,'睡眠状况8','心里健康8','健康情况8','2025-04-25');
/*!40000 ALTER TABLE `jiankangshuju` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiankangzhishi`
--

DROP TABLE IF EXISTS `jiankangzhishi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiankangzhishi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhishimingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '知识名称',
  `zhishifenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '知识分类',
  `zhishifengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '知识封面',
  `zhishishipin` longtext COLLATE utf8mb4_unicode_ci COMMENT '知识视频',
  `zhishineirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '知识内容',
  `zhishikepu` longtext COLLATE utf8mb4_unicode_ci COMMENT '知识科普',
  `faburiqi` date DEFAULT NULL COMMENT '发布日期',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='健康知识';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiankangzhishi`
--

LOCK TABLES `jiankangzhishi` WRITE;
/*!40000 ALTER TABLE `jiankangzhishi` DISABLE KEYS */;
INSERT INTO `jiankangzhishi` VALUES (1,'2025-04-25 14:49:13','知识名称1','知识分类1','upload/jiankangzhishi_zhishifengmian1.jpg,upload/jiankangzhishi_zhishifengmian2.jpg,upload/jiankangzhishi_zhishifengmian3.jpg','','知识内容1','知识科普1','2025-04-25','2025-04-25 22:49:13',1,0,1),(2,'2025-04-25 14:49:13','知识名称2','知识分类2','upload/jiankangzhishi_zhishifengmian2.jpg,upload/jiankangzhishi_zhishifengmian3.jpg,upload/jiankangzhishi_zhishifengmian4.jpg','','知识内容2','知识科普2','2025-04-25','2025-04-25 22:49:13',2,0,2),(3,'2025-04-25 14:49:13','知识名称3','知识分类3','upload/jiankangzhishi_zhishifengmian3.jpg,upload/jiankangzhishi_zhishifengmian4.jpg,upload/jiankangzhishi_zhishifengmian5.jpg','','知识内容3','知识科普3','2025-04-25','2025-04-25 22:49:13',3,0,3),(4,'2025-04-25 14:49:13','知识名称4','知识分类4','upload/jiankangzhishi_zhishifengmian4.jpg,upload/jiankangzhishi_zhishifengmian5.jpg,upload/jiankangzhishi_zhishifengmian6.jpg','','知识内容4','知识科普4','2025-04-25','2025-04-25 22:49:13',4,0,4),(5,'2025-04-25 14:49:13','知识名称5','知识分类5','upload/jiankangzhishi_zhishifengmian5.jpg,upload/jiankangzhishi_zhishifengmian6.jpg,upload/jiankangzhishi_zhishifengmian7.jpg','','知识内容5','知识科普5','2025-04-25','2025-04-25 22:49:13',5,0,5),(6,'2025-04-25 14:49:13','知识名称6','知识分类6','upload/jiankangzhishi_zhishifengmian6.jpg,upload/jiankangzhishi_zhishifengmian7.jpg,upload/jiankangzhishi_zhishifengmian8.jpg','','知识内容6','知识科普6','2025-04-25','2025-04-25 22:49:13',6,0,6),(7,'2025-04-25 14:49:13','知识名称7','知识分类7','upload/jiankangzhishi_zhishifengmian7.jpg,upload/jiankangzhishi_zhishifengmian8.jpg,upload/jiankangzhishi_zhishifengmian1.jpg','','知识内容7','知识科普7','2025-04-25','2025-04-25 22:49:13',7,0,7),(8,'2025-04-25 14:49:13','知识名称8','知识分类8','upload/jiankangzhishi_zhishifengmian8.jpg,upload/jiankangzhishi_zhishifengmian1.jpg,upload/jiankangzhishi_zhishifengmian2.jpg','','知识内容8','知识科普8','2025-04-25','2025-04-25 22:49:13',8,0,8);
/*!40000 ALTER TABLE `jiankangzhishi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `popupremind`
--

DROP TABLE IF EXISTS `popupremind`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `popupremind` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '发布人id',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '个人' COMMENT '类型',
  `brief` longtext COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `remindtime` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='弹窗提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `popupremind`
--

LOCK TABLES `popupremind` WRITE;
/*!40000 ALTER TABLE `popupremind` DISABLE KEYS */;
INSERT INTO `popupremind` VALUES (1,'2025-04-25 14:49:13',1,'标题1','个人','简介1','内容1','2025-04-25 22:49:13'),(2,'2025-04-25 14:49:13',2,'标题2','个人','简介2','内容2','2025-04-25 22:49:13'),(3,'2025-04-25 14:49:13',3,'标题3','个人','简介3','内容3','2025-04-25 22:49:13'),(4,'2025-04-25 14:49:13',4,'标题4','个人','简介4','内容4','2025-04-25 22:49:13'),(5,'2025-04-25 14:49:13',5,'标题5','个人','简介5','内容5','2025-04-25 22:49:13'),(6,'2025-04-25 14:49:13',6,'标题6','个人','简介6','内容6','2025-04-25 22:49:13'),(7,'2025-04-25 14:49:13',7,'标题7','个人','简介7','内容7','2025-04-25 22:49:13'),(8,'2025-04-25 14:49:13',8,'标题8','个人','简介8','内容8','2025-04-25 22:49:13'),(9,'2025-04-25 14:54:22',1,'健康数据录入','全局','健康数据录入','<p><span style=\"background-color: rgb(255, 255, 0);\">健康数据录入</span></p>','2025-04-25 21:00:21');
/*!40000 ALTER TABLE `popupremind` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ranshaokaluli`
--

DROP TABLE IF EXISTS `ranshaokaluli`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ranshaokaluli` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yundongxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '运动项目',
  `yundongqiangdu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '运动强度',
  `kaluli` double DEFAULT NULL COMMENT '卡路里/小时',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='燃烧卡路里';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ranshaokaluli`
--

LOCK TABLES `ranshaokaluli` WRITE;
/*!40000 ALTER TABLE `ranshaokaluli` DISABLE KEYS */;
INSERT INTO `ranshaokaluli` VALUES (1,'2025-04-25 14:49:13','运动项目1','高',1),(2,'2025-04-25 14:49:13','运动项目2','高',2),(3,'2025-04-25 14:49:13','运动项目3','高',3),(4,'2025-04-25 14:49:13','运动项目4','高',4),(5,'2025-04-25 14:49:13','运动项目5','高',5),(6,'2025-04-25 14:49:13','运动项目6','高',6),(7,'2025-04-25 14:49:13','运动项目7','高',7),(8,'2025-04-25 14:49:13','运动项目8','高',8);
/*!40000 ALTER TABLE `ranshaokaluli` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shiwureliang`
--

DROP TABLE IF EXISTS `shiwureliang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shiwureliang` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `shiwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食物类型',
  `reliangzhi` double DEFAULT NULL COMMENT '热量值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='食物热量';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shiwureliang`
--

LOCK TABLES `shiwureliang` WRITE;
/*!40000 ALTER TABLE `shiwureliang` DISABLE KEYS */;
INSERT INTO `shiwureliang` VALUES (1,'2025-04-25 14:49:13','食物类型1',1),(2,'2025-04-25 14:49:13','食物类型2',2),(3,'2025-04-25 14:49:13','食物类型3',3),(4,'2025-04-25 14:49:13','食物类型4',4),(5,'2025-04-25 14:49:13','食物类型5',5),(6,'2025-04-25 14:49:13','食物类型6',6),(7,'2025-04-25 14:49:13','食物类型7',7),(8,'2025-04-25 14:49:13','食物类型8',8);
/*!40000 ALTER TABLE `shiwureliang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1,'2025-04-25 14:55:08',11,9,'popupremind','健康数据录入',NULL,'61',NULL,NULL);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '副标题',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '内容',
  `picture1` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片1',
  `picture2` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片2',
  `picture3` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统简介';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2025-04-25 14:49:13','系统简介','SYSTEM INTRODUCTION','在平静的海平面上，每个人都可以成为领航员。但如果只有阳光而没有阴影，只有欢乐而没有痛苦，那就不是完整的人生。就拿最幸福的人来说吧——他的幸福是一团纠结的纱线。痛苦和幸福轮番而至，让我们悲喜交集，甚至死亡都让人生更加可爱。人在生命的严肃时刻，在悲伤与丧亲的阴影下，才最接近真实的自我。在生活和事业的各个方面，才智的功能远不如性格，头脑的功能远不如心性，天分远不如自制力、毅力与教养。我始终认为内心开始过严肃生活的人，他外在的生活会开始变得更为俭朴。在一个奢侈浪费的年代，但愿我能让世人了解：人类真正的需求是多么的稀少。不重蹈覆辙才是真正的醒悟。比别人优秀并无任何高贵之处，真正的高贵在于超越从前的自我。','upload/systemintro_picture1.jpg','upload/systemintro_picture2.jpg','upload/systemintro_picture3.jpg');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','8cxjcop7qnn3punx8wvfu7cslwc9r9k1','2025-04-25 14:53:00','2025-04-25 15:53:01'),(2,11,'用户账号1','yonghu','用户','woep81mfibhcuhrw4v3wh76juwfhbv8p','2025-04-25 14:54:47','2025-04-25 15:54:48');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2025-04-25 14:49:14');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yinshijilu`
--

DROP TABLE IF EXISTS `yinshijilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yinshijilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `jiluleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '记录类型',
  `jilushijian` date DEFAULT NULL COMMENT '记录时间',
  `shiwuleixing` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '食物类型',
  `allreliangzhi` double DEFAULT NULL COMMENT '总热量',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='饮食记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yinshijilu`
--

LOCK TABLES `yinshijilu` WRITE;
/*!40000 ALTER TABLE `yinshijilu` DISABLE KEYS */;
INSERT INTO `yinshijilu` VALUES (1,'2025-04-25 14:49:13','标题1','upload/yinshijilu_tupian1.jpg,upload/yinshijilu_tupian2.jpg,upload/yinshijilu_tupian3.jpg','早餐','2025-04-25','食物类型1',1,'用户账号1','用户姓名1'),(2,'2025-04-25 14:49:13','标题2','upload/yinshijilu_tupian2.jpg,upload/yinshijilu_tupian3.jpg,upload/yinshijilu_tupian4.jpg','早餐','2025-04-25','食物类型2',2,'用户账号2','用户姓名2'),(3,'2025-04-25 14:49:13','标题3','upload/yinshijilu_tupian3.jpg,upload/yinshijilu_tupian4.jpg,upload/yinshijilu_tupian5.jpg','早餐','2025-04-25','食物类型3',3,'用户账号3','用户姓名3'),(4,'2025-04-25 14:49:13','标题4','upload/yinshijilu_tupian4.jpg,upload/yinshijilu_tupian5.jpg,upload/yinshijilu_tupian6.jpg','早餐','2025-04-25','食物类型4',4,'用户账号4','用户姓名4'),(5,'2025-04-25 14:49:13','标题5','upload/yinshijilu_tupian5.jpg,upload/yinshijilu_tupian6.jpg,upload/yinshijilu_tupian7.jpg','早餐','2025-04-25','食物类型5',5,'用户账号5','用户姓名5'),(6,'2025-04-25 14:49:13','标题6','upload/yinshijilu_tupian6.jpg,upload/yinshijilu_tupian7.jpg,upload/yinshijilu_tupian8.jpg','早餐','2025-04-25','食物类型6',6,'用户账号6','用户姓名6'),(7,'2025-04-25 14:49:13','标题7','upload/yinshijilu_tupian7.jpg,upload/yinshijilu_tupian8.jpg,upload/yinshijilu_tupian1.jpg','早餐','2025-04-25','食物类型7',7,'用户账号7','用户姓名7'),(8,'2025-04-25 14:49:13','标题8','upload/yinshijilu_tupian8.jpg,upload/yinshijilu_tupian1.jpg,upload/yinshijilu_tupian2.jpg','早餐','2025-04-25','食物类型8',8,'用户账号8','用户姓名8');
/*!40000 ALTER TABLE `yinshijilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `dianhua` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `openid` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信openid',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信昵称',
  `avatarurl` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '微信头像',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (11,'2025-04-25 14:49:13','用户账号1','123456','用户姓名1','男','upload/yonghu_touxiang1.jpg','13823888881',1,'','',''),(12,'2025-04-25 14:49:13','用户账号2','123456','用户姓名2','男','upload/yonghu_touxiang2.jpg','13823888882',2,'','',''),(13,'2025-04-25 14:49:13','用户账号3','123456','用户姓名3','男','upload/yonghu_touxiang3.jpg','13823888883',3,'','',''),(14,'2025-04-25 14:49:13','用户账号4','123456','用户姓名4','男','upload/yonghu_touxiang4.jpg','13823888884',4,'','',''),(15,'2025-04-25 14:49:13','用户账号5','123456','用户姓名5','男','upload/yonghu_touxiang5.jpg','13823888885',5,'','',''),(16,'2025-04-25 14:49:13','用户账号6','123456','用户姓名6','男','upload/yonghu_touxiang6.jpg','13823888886',6,'','',''),(17,'2025-04-25 14:49:13','用户账号7','123456','用户姓名7','男','upload/yonghu_touxiang7.jpg','13823888887',7,'','',''),(18,'2025-04-25 14:49:13','用户账号8','123456','用户姓名8','男','upload/yonghu_touxiang8.jpg','13823888888',8,'','','');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yundongjilu`
--

DROP TABLE IF EXISTS `yundongjilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yundongjilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yundongxiangmu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '运动项目',
  `yundongfengmian` longtext COLLATE utf8mb4_unicode_ci COMMENT '运动封面',
  `yundongqiangdu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '运动强度',
  `yundongshizhang` int(11) DEFAULT NULL COMMENT '运动时长',
  `kaluli` double DEFAULT NULL COMMENT '卡路里/小时',
  `xiaohaokaluli` double DEFAULT NULL COMMENT '消耗卡路里',
  `jilushijian` date DEFAULT NULL COMMENT '记录时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='运动记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yundongjilu`
--

LOCK TABLES `yundongjilu` WRITE;
/*!40000 ALTER TABLE `yundongjilu` DISABLE KEYS */;
INSERT INTO `yundongjilu` VALUES (1,'2025-04-25 14:49:13','运动项目1','upload/yundongjilu_yundongfengmian1.jpg,upload/yundongjilu_yundongfengmian2.jpg,upload/yundongjilu_yundongfengmian3.jpg','运动强度1',1,1,1,'2025-04-25','用户账号1','用户姓名1'),(2,'2025-04-25 14:49:13','运动项目2','upload/yundongjilu_yundongfengmian2.jpg,upload/yundongjilu_yundongfengmian3.jpg,upload/yundongjilu_yundongfengmian4.jpg','运动强度2',2,2,2,'2025-04-25','用户账号2','用户姓名2'),(3,'2025-04-25 14:49:13','运动项目3','upload/yundongjilu_yundongfengmian3.jpg,upload/yundongjilu_yundongfengmian4.jpg,upload/yundongjilu_yundongfengmian5.jpg','运动强度3',3,3,3,'2025-04-25','用户账号3','用户姓名3'),(4,'2025-04-25 14:49:13','运动项目4','upload/yundongjilu_yundongfengmian4.jpg,upload/yundongjilu_yundongfengmian5.jpg,upload/yundongjilu_yundongfengmian6.jpg','运动强度4',4,4,4,'2025-04-25','用户账号4','用户姓名4'),(5,'2025-04-25 14:49:13','运动项目5','upload/yundongjilu_yundongfengmian5.jpg,upload/yundongjilu_yundongfengmian6.jpg,upload/yundongjilu_yundongfengmian7.jpg','运动强度5',5,5,5,'2025-04-25','用户账号5','用户姓名5'),(6,'2025-04-25 14:49:13','运动项目6','upload/yundongjilu_yundongfengmian6.jpg,upload/yundongjilu_yundongfengmian7.jpg,upload/yundongjilu_yundongfengmian8.jpg','运动强度6',6,6,6,'2025-04-25','用户账号6','用户姓名6'),(7,'2025-04-25 14:49:13','运动项目7','upload/yundongjilu_yundongfengmian7.jpg,upload/yundongjilu_yundongfengmian8.jpg,upload/yundongjilu_yundongfengmian1.jpg','运动强度7',7,7,7,'2025-04-25','用户账号7','用户姓名7'),(8,'2025-04-25 14:49:13','运动项目8','upload/yundongjilu_yundongfengmian8.jpg,upload/yundongjilu_yundongfengmian1.jpg,upload/yundongjilu_yundongfengmian2.jpg','运动强度8',8,8,8,'2025-04-25','用户账号8','用户姓名8');
/*!40000 ALTER TABLE `yundongjilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zhishifenlei`
--

DROP TABLE IF EXISTS `zhishifenlei`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zhishifenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhishifenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '知识分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='知识分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zhishifenlei`
--

LOCK TABLES `zhishifenlei` WRITE;
/*!40000 ALTER TABLE `zhishifenlei` DISABLE KEYS */;
INSERT INTO `zhishifenlei` VALUES (1,'2025-04-25 14:49:13','知识分类1'),(2,'2025-04-25 14:49:13','知识分类2'),(3,'2025-04-25 14:49:13','知识分类3'),(4,'2025-04-25 14:49:13','知识分类4'),(5,'2025-04-25 14:49:13','知识分类5'),(6,'2025-04-25 14:49:13','知识分类6'),(7,'2025-04-25 14:49:13','知识分类7'),(8,'2025-04-25 14:49:13','知识分类8');
/*!40000 ALTER TABLE `zhishifenlei` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-03 20:13:59
