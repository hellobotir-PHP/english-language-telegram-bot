-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Хост: localhost:3306
-- Время создания: Мар 08 2026 г., 17:12
-- Версия сервера: 10.11.16-MariaDB-cll-lve
-- Версия PHP: 8.4.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `corebotu_zbase`
--

-- --------------------------------------------------------

--
-- Структура таблицы `mainEnglishLessons`
--

CREATE TABLE `mainEnglishLessons` (
  `id` int(10) UNSIGNED NOT NULL,
  `levelId` int(10) UNSIGNED NOT NULL,
  `lesson` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `mainEnglishLessons`
--

INSERT INTO `mainEnglishLessons` (`id`, `levelId`, `lesson`) VALUES
(1, 1, '📘 1-DARS: Ingliz alifbosi va talaffuz (A1)\r\n1️⃣ Ingliz alifbosi (26 harf)\r\nIngliz tilida 26 ta harf bor:\r\nA B C D E F G\r\nH I J K L M N\r\nO P Q R S T\r\nU V W X Y Z\r\nTalaffuzi (eshitib, baland ayting):\r\nA — ey\r\nB — bi:\r\nC — si:\r\nD — di:\r\nE — i:\r\nF — ef\r\nG — ji:\r\nH — eych\r\nI — ay\r\nJ — jey\r\nK — key\r\nL — el\r\nM — em\r\nN — en\r\nO — ou\r\nP — pi:\r\nQ — kyu:\r\nR — a:\r\nS — es\r\nT — ti:\r\nU — yu:\r\nV — vi:\r\nW — dablu\r\nX — eks\r\nY — way\r\nZ — zed\r\n'),

-- --------------------------------------------------------

--
-- Структура таблицы `mainEnglishLevels`
--

CREATE TABLE `mainEnglishLevels` (
  `id` int(10) UNSIGNED NOT NULL,
  `levelName` varchar(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `mainEnglishLevels`
--

INSERT INTO `mainEnglishLevels` (`id`, `levelName`) VALUES
(1, 'A1'),
(2, 'A2'),
(3, 'B1'),
(4, 'B2'),
(5, 'C1'),
(6, 'C2');

-- --------------------------------------------------------

--
-- Структура таблицы `mainEnglishPhrases`
--

CREATE TABLE `mainEnglishPhrases` (
  `id` int(10) UNSIGNED NOT NULL,
  `enWord` longtext DEFAULT NULL,
  `enSpelling` longtext DEFAULT NULL,
  `uzWord` longtext DEFAULT NULL,
  `ruWord` longtext DEFAULT NULL,
  `trWord` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `mainEnglishPhrases`
--

INSERT INTO `mainEnglishPhrases` (`id`, `enWord`, `enSpelling`, `uzWord`, `ruWord`, `trWord`) VALUES
(1, 'Hello', 'he-LOW', 'Salom', 'Привет', 'Merhaba'),
(2, 'Good morning', 'gud MOR-ning', 'Xayrli tong', 'Доброе утро', 'Günaydın'),
(3, 'Good afternoon', 'gud af-ter-NOON', 'Xayrli kun', 'Добрый день', 'Tünaydın'),
(4, 'Good evening', 'gud EE-ven-ing', 'Xayrli kech', 'Добрый вечер', 'İyi akşamlar'),
(5, 'Good night', 'gud NIGHT', 'Xayrli tun', 'Спокойной ночи', 'İyi geceler'),
(6, 'How are you?', 'how ar YU', 'Qalaysiz?', 'Как дела?', 'Nasılsın?'),
(7, 'I am fine', 'ay em FINE', 'Yaxshiman', 'Я в порядке', 'Ben iyiyim'),
(8, 'Thank you', 'THANK yu', 'Rahmat', 'Спасибо', 'Teşekkür ederim'),
(9, 'You are welcome', 'yu ar WEL-kum', 'Arzimaydi', 'Пожалуйста', 'Rica ederim'),
(10, 'Excuse me', 'eks-KYUZ mi', 'Kechirasiz', 'Извините', 'Affedersiniz');

-- --------------------------------------------------------

--
-- Структура таблицы `mainEnglishUsers`
--

CREATE TABLE `mainEnglishUsers` (
  `id` int(10) UNSIGNED NOT NULL,
  `idTelegram` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `levelId` int(10) UNSIGNED NOT NULL,
  `history` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `mainEnglishUsers`
--

INSERT INTO `mainEnglishUsers` (`id`, `idTelegram`, `name`, `levelId`, `history`) VALUES
(1, 00000121, 'Ботиржон', 1, '{\"position\":\"mainMenu\",\"lesson\":1,\"vocabulary\":1,\"phrase\":1}');

-- --------------------------------------------------------

--
-- Структура таблицы `mainEnglishVocabulary`
--

CREATE TABLE `mainEnglishVocabulary` (
  `id` int(10) UNSIGNED NOT NULL,
  `enWord` varchar(255) NOT NULL,
  `enSpelling` varchar(255) DEFAULT NULL,
  `uzWord` varchar(255) DEFAULT NULL,
  `ruWord` varchar(255) DEFAULT NULL,
  `trWord` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `mainEnglishVocabulary`
--

INSERT INTO `mainEnglishVocabulary` (`id`, `enWord`, `enSpelling`, `uzWord`, `ruWord`, `trWord`) VALUES
(1, 'Hello', 'he-LOW', 'Salom', 'Привет', 'Merhaba'),
(2, 'Good', 'gud', 'Yaxshi', 'Хороший', 'İyi'),
(3, 'Morning', 'MOR-ning', 'Tong', 'Утро', 'Sabah'),
(4, 'Afternoon', 'af-ter-NOON', 'Kun', 'День', 'Öğleden sonra'),
(5, 'Evening', 'EE-ven-ing', 'Kech', 'Вечер', 'Akşam'),
(6, 'Night', 'NIGHT', 'Tun', 'Ночь', 'Gece'),
(7, 'How', 'how', 'Qanday', 'Как', 'Nasıl'),
(8, 'Are', 'ar', 'siz', 'Есть', 'mısınız'),
(9, 'You', 'yu', 'Siz', 'Вы', 'Sen'),
(10, 'I', 'ay', 'Men', 'Я', 'Ben');

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
