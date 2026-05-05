-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 05-05-2026 a las 21:22:02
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
-- Base de datos: `barberpro_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `barberos`
--

CREATE TABLE `barberos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `horario_inicio` time DEFAULT '09:00:00',
  `horario_fin` time DEFAULT '20:00:00',
  `dias_atencion` varchar(50) DEFAULT '1,2,3,4,5,6'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `barberos`
--

INSERT INTO `barberos` (`id`, `usuario_id`, `horario_inicio`, `horario_fin`, `dias_atencion`) VALUES
(1, 1, '09:00:00', '20:00:00', '1,2,3,4,5,6'),
(2, 2, '09:00:00', '20:00:00', '1,2,3,4,5,6'),
(3, 3, '09:00:00', '20:00:00', '1,2,3,4,5,6');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `barbero_servicios`
--

CREATE TABLE `barbero_servicios` (
  `barbero_id` int(11) NOT NULL,
  `servicio_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `barbero_servicios`
--

INSERT INTO `barbero_servicios` (`barbero_id`, `servicio_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(3, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `duracion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id`, `nombre`, `duracion`) VALUES
(1, 'Corte de pelo', 30),
(2, 'Barba', 20),
(3, 'Corte + Barba', 45),
(4, 'Tintura', 60);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `turnos`
--

CREATE TABLE `turnos` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `barbero_id` int(11) NOT NULL,
  `servicio_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `notas` text DEFAULT NULL,
  `estado` enum('pendiente','confirmado','cancelado','completado') DEFAULT 'pendiente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `turnos`
--

INSERT INTO `turnos` (`id`, `cliente_id`, `barbero_id`, `servicio_id`, `fecha`, `hora`, `notas`, `estado`, `created_at`) VALUES
(5, 6, 1, 1, '2026-05-05', '19:00:00', '', 'cancelado', '2026-05-05 16:09:02'),
(6, 6, 1, 2, '2026-05-07', '14:00:00', '', 'confirmado', '2026-05-05 16:09:16'),
(7, 6, 1, 1, '2026-05-06', '09:00:00', '', 'pendiente', '2026-05-05 16:40:25'),
(8, 6, 3, 3, '2026-05-06', '18:45:00', '', 'pendiente', '2026-05-05 16:47:43'),
(10, 6, 1, 1, '2026-05-05', '09:15:00', '', 'pendiente', '2026-05-05 17:30:04'),
(11, 6, 1, 1, '2026-05-05', '16:00:00', 'Corte a tijera', 'confirmado', '2026-05-05 18:01:15'),
(12, 7, 2, 1, '2026-05-05', '11:30:00', '', 'confirmado', '2026-05-05 18:08:04'),
(13, 7, 1, 1, '2026-05-21', '09:00:00', '', 'cancelado', '2026-05-05 18:10:57'),
(14, 7, 1, 1, '2026-05-07', '09:00:00', '', 'pendiente', '2026-05-05 18:13:17'),
(15, 6, 2, 4, '2026-05-08', '13:15:00', '', 'pendiente', '2026-05-05 19:18:58');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rol` enum('admin','barbero','cliente') DEFAULT 'cliente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `username`, `password`, `nombre`, `email`, `rol`) VALUES
(1, 'enzo_barber', '123', 'Enzo Barber', NULL, 'barbero'),
(2, 'franco_style', '123', 'Franco Style', NULL, 'barbero'),
(3, 'luca_master', '123', 'Luca Master', NULL, 'barbero'),
(5, 'admin', '123', 'Administrador Barber', 'admin@barberia.com', 'admin'),
(6, 'Pedro Canales', '123', 'Pedro Canales', 'pedrocanales@gmail.com', 'cliente'),
(7, 'Thiago gerson', '123', 'Thiago gerson', 'thiago.gerson@gmail.com', 'cliente');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `barberos`
--
ALTER TABLE `barberos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `barbero_servicios`
--
ALTER TABLE `barbero_servicios`
  ADD PRIMARY KEY (`barbero_id`,`servicio_id`),
  ADD KEY `servicio_id` (`servicio_id`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`cliente_id`),
  ADD KEY `barbero_id` (`barbero_id`),
  ADD KEY `servicio_id` (`servicio_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `barberos`
--
ALTER TABLE `barberos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `turnos`
--
ALTER TABLE `turnos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `barberos`
--
ALTER TABLE `barberos`
  ADD CONSTRAINT `barberos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `barbero_servicios`
--
ALTER TABLE `barbero_servicios`
  ADD CONSTRAINT `barbero_servicios_ibfk_1` FOREIGN KEY (`barbero_id`) REFERENCES `barberos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `barbero_servicios_ibfk_2` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `turnos`
--
ALTER TABLE `turnos`
  ADD CONSTRAINT `turnos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `usuarios` (`id`),
  ADD CONSTRAINT `turnos_ibfk_2` FOREIGN KEY (`barbero_id`) REFERENCES `barberos` (`id`),
  ADD CONSTRAINT `turnos_ibfk_3` FOREIGN KEY (`servicio_id`) REFERENCES `servicios` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
