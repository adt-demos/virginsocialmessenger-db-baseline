SET SESSION sql_require_primary_key = 0;
DROP TABLE IF EXISTS `zzzz`;
/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.6-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: 10.0.1.4    Database: nxy7jqrbkn
-- ------------------------------------------------------
-- Server version	11.8.6-MariaDB-0+deb13u1 from Debian

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `block_users`
--

DROP TABLE IF EXISTS `block_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `block_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `blocked_by` int(11) NOT NULL,
  `blocked_user` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blocked_by` (`blocked_by`,`blocked_user`),
  KEY `blocked_user` (`blocked_user`),
  CONSTRAINT `block_users_ibfk_1` FOREIGN KEY (`blocked_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `block_users_ibfk_2` FOREIGN KEY (`blocked_user`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `block_users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `block_users` WRITE;
/*!40000 ALTER TABLE `block_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `block_users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `status` enum('unread','read') DEFAULT 'unread',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `sender_id` (`sender_id`),
  KEY `receiver_id` (`receiver_id`),
  CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES
(1,2,1,'Hello!','read','2026-09-20 09:24:03'),
(2,2,1,'Iqbolshoh, how are you?','read','2026-09-20 09:24:03'),
(3,2,1,'Can you help me with creating a website?','read','2026-09-20 09:24:03'),
(4,1,2,'Hello! Of course, what kind of website do you need? Is it for your business or a personal blog?','read','2026-09-20 09:24:03'),
(5,2,1,'I need a website for my business. I want to open an online store.','read','2026-09-20 09:24:03'),
(6,1,2,'Great! There are many possibilities for an online store. What kind of products will you be selling?','read','2026-09-20 09:24:03'),
(7,2,1,'I will be selling clothing. A variety of items, including men\'s, women\'s, and children\'s clothing.','read','2026-09-20 09:24:03'),
(8,1,2,'Nice! What design and features do you want for the site?','read','2026-09-20 09:24:03'),
(9,2,1,'I prefer a minimalist design. The site should have a homepage, store, promotions, and product categories.','read','2026-09-20 09:24:03'),
(10,1,2,'Got it. We also need to add payment systems and delivery functions to the site.','read','2026-09-20 09:24:03'),
(11,2,1,'Yes, payment systems and delivery options are necessary. I also need to add pricing and promotions for the products.','read','2026-09-20 09:24:03'),
(12,1,2,'What other features would you like to add? Would you need filters or a search system?','read','2026-09-20 09:24:03'),
(13,2,1,'Filters and a search system are very important. We need to filter products by type, price, and brand.','read','2026-09-20 09:24:03'),
(14,1,2,'Great. Can you provide more details about the design? What about the colors and the overall look?','read','2026-09-20 09:24:03'),
(15,2,1,'The colors should be in muted tones, mostly white, black, and gray. It should be simple and easy to read.','read','2026-09-20 09:24:03'),
(16,1,2,'Understood. Would you like to apply your personal branding to the site? For example, a logo or brand colors?','read','2026-09-20 09:24:03'),
(17,2,1,'Yes, definitely. A logo and brand colors are needed to create the identity of my business.','read','2026-09-20 09:24:03'),
(18,1,2,'Great! What other pages do you need? A contact page or customer reviews page?','read','2026-09-20 09:24:03'),
(19,2,1,'Yes, I need a contact page and a customer reviews page. It will make the site more trustworthy.','read','2026-09-20 09:24:03'),
(20,1,2,'Do you need login and registration pages?','read','2026-09-20 09:24:03'),
(21,2,1,'Yes, of course. Users should be able to create accounts and track their orders.','read','2026-09-20 09:24:03'),
(22,1,2,'One more question: Would you like to make the site mobile-responsive?','read','2026-09-20 09:24:03'),
(23,2,1,'Yes, the site must be mobile-friendly. A lot of users access websites from their phones.','read','2026-09-20 09:24:03'),
(24,1,2,'Great! How much time do you need to create the site?','read','2026-09-20 09:24:03'),
(25,2,1,'I need to create the site as soon as possible. How long does it usually take?','read','2026-09-20 09:24:03'),
(26,1,2,'If we are only creating the homepage and the store, it will take 2-3 weeks, but with all additional features, it could take a month.','read','2026-09-20 09:24:03'),
(27,2,1,'Got it, that\'s good. How do you price your services?','read','2026-09-20 09:24:03'),
(28,1,2,'Our services are high quality, and our prices are competitive. We offer great value for the service we provide.','read','2026-09-20 09:24:03'),
(29,2,1,'How do you set the prices?','read','2026-09-20 09:24:03'),
(30,1,2,'The prices vary depending on the complexity of the project. Standard packages start from $500, but prices can change for special requirements.','read','2026-09-20 09:24:03'),
(31,2,1,'How can I make the payment?','read','2026-09-20 09:24:03'),
(32,1,2,'You can make the payment through bank transfer, PayPal, or Stripe.','read','2026-09-20 09:24:03'),
(33,2,1,'Great. What services are currently offered?','read','2026-09-20 09:24:03'),
(34,1,2,'We are continuously improving our services. We offer website creation, SEO, marketing, and additional services as well.','read','2026-09-20 09:24:03'),
(35,2,1,'Thanks for introducing your services. If I have more questions, I’ll definitely reach out.','read','2026-09-20 09:24:03'),
(36,1,2,'Of course, feel free to contact us with any questions. We are always ready to help.','read','2026-09-20 09:24:03'),
(37,2,1,'Thanks! I look forward to working with you.','read','2026-09-20 09:24:03'),
(38,1,2,'I’ll be waiting! If you need anything else, you can contact us.','read','2026-09-20 09:24:03'),
(39,2,1,'Thanks, I’ll get back to you soon.','read','2026-09-20 09:24:03'),
(40,1,2,'I’ll be waiting. Let me know if you need anything.','read','2026-09-20 09:24:03'),
(41,2,1,'We should consider all the possibilities when creating the site. Can we discuss good strategies and marketing techniques?','read','2026-09-20 09:24:03'),
(42,1,2,'Of course! Marketing is very important for an online store. We can boost it through SEO and social media.','read','2026-09-20 09:24:03'),
(43,2,1,'I’d like to learn more about SEO. How can we get the site ranked higher?','read','2026-09-20 09:24:03'),
(44,1,2,'To optimize the site for SEO, it’s important to choose the right content, improve the speed, and adjust button texts.','read','2026-09-20 09:24:03'),
(45,2,1,'Okay, what should we focus on in terms of content? How should we write product descriptions?','read','2026-09-20 09:24:03'),
(46,1,2,'Product descriptions should be engaging and clear. We need to understand user needs and create good content.','read','2026-09-20 09:24:03'),
(47,2,1,'What about other marketing techniques? Do you recommend specific social media ads?','read','2026-09-20 09:24:03'),
(48,1,2,'Targeted ads on social media are very effective. You can reach the right audience and create engaging visual content.','read','2026-09-20 09:24:03'),
(49,2,1,'I’d like to learn more about targeted ads. How does that work?','read','2026-09-20 09:24:03'),
(50,1,2,'Targeted ads are shown based on users’ interests, age group, and location. This ensures maximum effectiveness.','read','2026-09-20 09:24:03'),
(51,2,1,'That’s very interesting. So we only target our audience, right?','read','2026-09-20 09:24:03'),
(52,1,2,'Exactly. This helps save the advertising budget.','read','2026-09-20 09:24:03'),
(53,2,1,'Thank you for all the useful advice. Which platform would you recommend for creating the site?','read','2026-09-20 09:24:03'),
(54,1,2,'If you want to create a simple site, WordPress or Shopify are great options. For more custom needs, you can use Laravel or Node.js.','read','2026-09-20 09:24:03'),
(55,2,1,'That’s right, I prefer Laravel. It’s very powerful and flexible.','read','2026-09-20 09:24:03'),
(56,1,2,'Yes, Laravel is a very strong framework. It will be an ideal choice for you!','read','2026-09-20 09:24:03'),
(57,2,1,'I really appreciate your help. I might have more questions later.','read','2026-09-20 09:24:03'),
(58,1,2,'Of course, I’m always ready to help. I look forward to you continuing to use my services.','read','2026-09-20 09:24:03'),
(59,1,2,'If you have any more questions or need assistance, feel free to contact me anytime. I\'m always ready to help. You can reach me through the following channels:\n\nWebsite: iqbolshoh.uz\nEmail: iilhomjonov777@gmail.com\nGitHub: github.com/iqbolshoh\nTelegram: t.me/+998776030033\nWhatsApp: wa.me/998776030033\nInstagram: instagram.com/iqbolshoh.dev\nYouTube: youtube.com/@Iqbolshoh_dev','read','2026-09-20 09:24:03');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(30) NOT NULL,
  `email` varchar(150) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT 'default.png',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Iqbolshoh Ilhomjonov','iilhomjonov777@gmail.com','iqbolshoh','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','c7380cd60cacb65ec9a12b56c70999d3.jpg','2026-09-20 09:24:03'),
(2,'client User','client@iqbolshoh.uz','client','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','588223e26ce06bd4c1e7970f1dca11f6.jpg','2026-09-20 09:24:03'),
(3,'User Three','user3@iqbolshoh.uz','user_3','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','default.png','2026-09-20 09:24:03'),
(4,'User Four','user4@iqbolshoh.uz','user_4','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','default.png','2026-09-20 09:24:03'),
(5,'User Five','user5@iqbolshoh.uz','user_5','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','default.png','2026-09-20 09:24:03'),
(6,'User Six','user6@iqbolshoh.uz','user_6','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','default.png','2026-09-20 09:24:03'),
(7,'User Seven','user7@iqbolshoh.uz','user_7','52be5ff91284c65bac56f280df55f797a5c505f7ef66317ff358e34791507027','default.png','2026-09-20 09:24:03'),
(8,'Test','test1234@jdnj.com','webmaster','9bf638074abb21f971ce6b922c52db68f18a1924801cab4fa116068fabe5fe70','default.png','2026-09-20 09:30:34');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping routines for database 'nxy7jqrbkn'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-09-20 10:37:09
DROP TABLE IF EXISTS `zzzz`;
CREATE TABLE `zzzz` ( `idxx` int(10) unsigned NOT NULL, PRIMARY KEY (`idxx`) ) Engine=INNODB CHARSET=utf8mb4;
