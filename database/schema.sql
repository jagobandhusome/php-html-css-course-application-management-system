-- Schema only. No applicant or organisation data.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `course_applications` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `course_applications`;

CREATE TABLE IF NOT EXISTS `course_registration` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `fullname` varchar(25) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `fathername` varchar(25) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `mothername` varchar(25) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(35) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `address` varchar(150) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `organization` varchar(35) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `appoinment` varchar(35) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `degree` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `gpa` varchar(20) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `board` varchar(25) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `year` year(4) NOT NULL,
  `courses` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `information` varchar(100) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `contactnumber` int(14) NOT NULL,
  `payment` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `bankdraftimage` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `pictureid` varchar(30) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `code` varchar(150) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `regdate` date NOT NULL,
  `active` int(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
