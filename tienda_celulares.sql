-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 18-10-2025 a las 06:39:33
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda_celulares`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `caracteristicas` text DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `marca`, `modelo`, `precio`, `caracteristicas`, `imagen`) VALUES
(1, 'Samsung', 'Galaxy S23 Ultra', 4899.00, '12GB RAM, 256GB, Cámara 200MP, Android 13', 'https://via.placeholder.com/320x240?text=Galaxy+S23+Ultra'),
(2, 'Apple', 'iPhone 15 Pro Max', 5999.00, '8GB RAM, 256GB, iOS 17, Cámara 48MP', 'https://via.placeholder.com/320x240?text=iPhone+15+Pro+Max'),
(3, 'Xiaomi', 'Redmi Note 12 Pro', 1299.00, '8GB RAM, 128GB, Android 13, Cámara 108MP', 'https://via.placeholder.com/320x240?text=Redmi+Note+12+Pro'),
(4, 'Motorola', 'Edge 40 Neo', 1399.00, '8GB RAM, 256GB, Cámara 50MP, Android 13', 'https://via.placeholder.com/320x240?text=Motorola+Edge+40+Neo'),
(5, 'OnePlus', 'Nord 3', 1699.00, '12GB RAM, 256GB, Cámara 50MP, Android 13', 'https://via.placeholder.com/320x240?text=OnePlus+Nord+3'),
(6, 'Realme', 'GT Neo 5', 1499.00, '16GB RAM, 256GB, Carga 150W, Android 13', 'https://via.placeholder.com/320x240?text=Realme+GT+Neo+5'),
(7, 'Huawei', 'P60 Pro', 3999.00, '8GB RAM, 256GB, Cámara Leica, HarmonyOS', 'https://via.placeholder.com/320x240?text=Huawei+P60+Pro'),
(8, 'Infinix', 'Zero 30 5G', 999.00, '8GB RAM, 256GB, Cámara 108MP, Android 13', 'https://via.placeholder.com/320x240?text=Infinix+Zero+30+5G'),
(9, 'Oppo', 'Reno10 Pro', 1899.00, '12GB RAM, 256GB, Cámara 50MP, Android 13', 'https://via.placeholder.com/320x240?text=Oppo+Reno10+Pro'),
(10, 'Honor', 'Magic 5 Lite', 1199.00, '8GB RAM, 128GB, Cámara 64MP, Android 13', 'https://via.placeholder.com/320x240?text=Honor+Magic+5+Lite');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
