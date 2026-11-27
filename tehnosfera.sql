-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 27, 2026 at 03:15 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tehnosfera`
--

-- --------------------------------------------------------

--
-- Table structure for table `kategorii`
--

CREATE TABLE `kategorii` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategorii`
--

INSERT INTO `kategorii` (`id`, `name`) VALUES
(1, 'Флешка'),
(2, 'Ноутбук'),
(3, 'Видеокарта'),
(4, 'Клавиатура'),
(5, 'Мышь');

-- --------------------------------------------------------

--
-- Table structure for table `modeli`
--

CREATE TABLE `modeli` (
  `id` int NOT NULL,
  `kategory_id` int NOT NULL,
  `pogkategory` varchar(50) NOT NULL,
  `naimenovanie` varchar(50) NOT NULL,
  `proizvoditel` varchar(50) NOT NULL,
  `photo` varchar(255) NOT NULL DEFAULT 'photo.png',
  `opisanie` text NOT NULL,
  `haracteristiki` text NOT NULL,
  `stoimost` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `modeli`
--

INSERT INTO `modeli` (`id`, `kategory_id`, `pogkategory`, `naimenovanie`, `proizvoditel`, `photo`, `opisanie`, `haracteristiki`, `stoimost`) VALUES
(3, 1, 'Мини флешка', 'Флешка \"TOP\"', '\"TOOOP\"', 'photo.png', 'крутая флешка', '1 флешка чёрный цвет', 100000.00),
(4, 2, 'Игровой ', 'Игровой ноутбук \"MAY\"', '\"MAYYYY\"', 'photo.png', 'ИГРОВОЙ НОУТБУК ААА', 'Зарядка тайпси ноутбук крутой', 123123.00),
(5, 3, 'Игровая', 'Видеокарта RAZOR', 'Razor', 'photo.png', 'не знаю видеокарта как видеокарта', 'я если честно даже не понимаю что такое видеокарта', 150000.00),
(6, 4, 'Светящаяся', 'Клавиатура с подсветкой', '\"PPP\"', 'photo.png', 'светится', 'светится', 12000.00),
(7, 5, 'Игровая', 'Игровая мышь', '\"do\"', 'photo.png', 'красивая ', 'быстрая', 5000.00);

-- --------------------------------------------------------

--
-- Table structure for table `modifikacii`
--

CREATE TABLE `modifikacii` (
  `id` int NOT NULL,
  `modifikacia` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `modifikacii`
--

INSERT INTO `modifikacii` (`id`, `modifikacia`) VALUES
(1, '16гб'),
(2, '8гб'),
(3, 'Проводная'),
(4, 'Беспроводная'),
(5, 'Черный цвет');

-- --------------------------------------------------------

--
-- Table structure for table `polzovateli`
--

CREATE TABLE `polzovateli` (
  `id` int NOT NULL,
  `familia` varchar(50) NOT NULL,
  `imya` varchar(50) NOT NULL,
  `otchestvo` varchar(50) DEFAULT NULL,
  `role` enum('Administrator','Menejer','AvtorizirovanniyPolzovatel') NOT NULL,
  `login` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `polzovateli`
--

INSERT INTO `polzovateli` (`id`, `familia`, `imya`, `otchestvo`, `role`, `login`) VALUES
(1, 'Елсаков', 'Максим', 'Олегович', 'Administrator', 'elsakivv34'),
(2, 'Швец', 'Юлия', 'Александровна', 'Menejer', 'rrooosjju1'),
(3, 'Кошкин', 'Арда', NULL, 'AvtorizirovanniyPolzovatel', '45jfjfj'),
(4, 'Кукла', 'Соня', NULL, 'AvtorizirovanniyPolzovatel', '1fsdfds'),
(5, 'Кот', 'Анатолий', 'Котов', 'AvtorizirovanniyPolzovatel', 'DEMO111');

-- --------------------------------------------------------

--
-- Table structure for table `sostav_zakaza`
--

CREATE TABLE `sostav_zakaza` (
  `id` int NOT NULL,
  `zakaz_id` int NOT NULL,
  `model_id` int NOT NULL,
  `modifikaciya_id` int NOT NULL,
  `kolicestvoo` int NOT NULL,
  `cena_za_edinicy` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sostav_zakaza`
--

INSERT INTO `sostav_zakaza` (`id`, `zakaz_id`, `model_id`, `modifikaciya_id`, `kolicestvoo`, `cena_za_edinicy`) VALUES
(1, 1, 3, 4, 3, 5454.00),
(2, 2, 5, 4, 534543, 435345.00),
(3, 3, 3, 1, 5435, 543.00),
(4, 4, 4, 2, 656, 655.00),
(5, 5, 7, 1, 767, 76.00);

-- --------------------------------------------------------

--
-- Table structure for table `tovarnaya_pozicia`
--

CREATE TABLE `tovarnaya_pozicia` (
  `id` int NOT NULL,
  `model_id` int NOT NULL,
  `modifikacia_id` int NOT NULL,
  `kolicestvo` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tovarnaya_pozicia`
--

INSERT INTO `tovarnaya_pozicia` (`id`, `model_id`, `modifikacia_id`, `kolicestvo`) VALUES
(1, 4, 1, 4),
(2, 5, 4, 6),
(3, 3, 5, 4),
(4, 6, 3, 42),
(5, 3, 5, 45);

-- --------------------------------------------------------

--
-- Table structure for table `zakazi`
--

CREATE TABLE `zakazi` (
  `id` int NOT NULL,
  `polzovatel_id` int NOT NULL,
  `data_zakaza` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `itogovaua_summa` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `zakazi`
--

INSERT INTO `zakazi` (`id`, `polzovatel_id`, `data_zakaza`, `itogovaua_summa`) VALUES
(1, 2, '2026-11-27 18:06:47', 12323.00),
(2, 1, '2026-11-27 18:06:47', 32132.00),
(3, 5, '2026-11-27 18:06:47', 32321.00),
(4, 4, '2026-11-27 18:06:47', 21323.00),
(5, 3, '2026-11-27 18:06:47', 33333.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kategorii`
--
ALTER TABLE `kategorii`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `modeli`
--
ALTER TABLE `modeli`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategory_id` (`kategory_id`);

--
-- Indexes for table `modifikacii`
--
ALTER TABLE `modifikacii`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `polzovateli`
--
ALTER TABLE `polzovateli`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zakaz_id` (`zakaz_id`),
  ADD KEY `modifikaciya_id` (`modifikaciya_id`),
  ADD KEY `model_id` (`model_id`);

--
-- Indexes for table `tovarnaya_pozicia`
--
ALTER TABLE `tovarnaya_pozicia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `model_id` (`model_id`),
  ADD KEY `modifikacia_id` (`modifikacia_id`);

--
-- Indexes for table `zakazi`
--
ALTER TABLE `zakazi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `polzovatel_id` (`polzovatel_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategorii`
--
ALTER TABLE `kategorii`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `modeli`
--
ALTER TABLE `modeli`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `modifikacii`
--
ALTER TABLE `modifikacii`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `polzovateli`
--
ALTER TABLE `polzovateli`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tovarnaya_pozicia`
--
ALTER TABLE `tovarnaya_pozicia`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `zakazi`
--
ALTER TABLE `zakazi`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `modeli`
--
ALTER TABLE `modeli`
  ADD CONSTRAINT `modeli_ibfk_1` FOREIGN KEY (`kategory_id`) REFERENCES `kategorii` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `sostav_zakaza`
--
ALTER TABLE `sostav_zakaza`
  ADD CONSTRAINT `sostav_zakaza_ibfk_1` FOREIGN KEY (`model_id`) REFERENCES `modeli` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `sostav_zakaza_ibfk_2` FOREIGN KEY (`modifikaciya_id`) REFERENCES `modifikacii` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `sostav_zakaza_ibfk_3` FOREIGN KEY (`zakaz_id`) REFERENCES `zakazi` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `tovarnaya_pozicia`
--
ALTER TABLE `tovarnaya_pozicia`
  ADD CONSTRAINT `tovarnaya_pozicia_ibfk_1` FOREIGN KEY (`model_id`) REFERENCES `modeli` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `tovarnaya_pozicia_ibfk_2` FOREIGN KEY (`modifikacia_id`) REFERENCES `modifikacii` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `zakazi`
--
ALTER TABLE `zakazi`
  ADD CONSTRAINT `zakazi_ibfk_1` FOREIGN KEY (`polzovatel_id`) REFERENCES `polzovateli` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
