-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3308
-- Tiempo de generación: 03-09-2025 a las 20:49:06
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
-- Base de datos: `vm_ssd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_admin`
--

CREATE TABLE `vm_admin` (
  `ID_Administrador` int(11) NOT NULL,
  `usuario` varchar(50) DEFAULT NULL,
  `Contrasena` varchar(255) DEFAULT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `creado` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_carrito`
--

CREATE TABLE `vm_carrito` (
  `ID_Carrito` int(11) NOT NULL,
  `ID_Usuario` int(11) NOT NULL,
  `ID_Producto` int(11) NOT NULL,
  `Nombre` varchar(255) NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Cantidad` int(11) NOT NULL,
  `Fecha_agregado` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_mensajes`
--

CREATE TABLE `vm_mensajes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `mensaje` text NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_orden`
--

CREATE TABLE `vm_orden` (
  `ID_Pedido` int(11) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Direccion` varchar(255) DEFAULT NULL,
  `Fecha` datetime DEFAULT current_timestamp(),
  `Estado` enum('Pendiente','Completado') DEFAULT 'Pendiente',
  `Total` decimal(10,2) DEFAULT 0.00,
  `ID_Usuario` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_pedidodetalle`
--

CREATE TABLE `vm_pedidodetalle` (
  `ID_Detalle` int(11) NOT NULL,
  `ID_Pedido` int(11) NOT NULL,
  `NombreProducto` varchar(100) NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_producto`
--

CREATE TABLE `vm_producto` (
  `ID_Producto` int(11) NOT NULL,
  `Nombre` varchar(100) NOT NULL,
  `Descripcion` varchar(255) NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `Categoria` varchar(50) NOT NULL,
  `Imagen` varchar(255) DEFAULT NULL,
  `Fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Volcado de datos para la tabla `vm_producto`
--

INSERT INTO `vm_producto` (`ID_Producto`, `Nombre`, `Descripcion`, `Precio`, `Categoria`, `Imagen`, `Fecha_creacion`) VALUES
(1, 'Pollo', 'Pollo fresco de alta calidad, criado en óptimas condiciones para garantizar su sabor ', 20000.00, 'Comida rápida', '1755651035_home-img-3.png', '2025-08-20 00:50:35'),
(2, 'HAMBURGUESA HOT', '\"Carne jugosa, lechuga crespa, encurtido de tocineta, pan artesanal, queso fresco, salsas, piña asada\"', 15000.00, 'Comida rápida', '1755652900_img1.jpg.png', '2025-08-20 01:21:40'),
(3, 'POLLO', 'Pollo fresco de alta calidad, criado en óptimas condiciones para garantizar su sabor', 20000.00, 'Comida rápida', '1755653529_1755651035_home-img-3.png', '2025-08-20 01:32:09'),
(4, 'PERRITO MÁXIMO', '\"Pan suave, salchicha de ternera, lechuga crespa, papas fosforito, salsas, tocineta encurtida, cebolla, caramelizada, pepinillos, pico de gallo\"', 17000.00, 'Comida rápida', '1755654236_img2.jpg.png', '2025-08-20 01:43:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vm_usuario`
--

CREATE TABLE `vm_usuario` (
  `ID_Usuario` int(11) NOT NULL,
  `Tipo_usuario` varchar(45) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `Contrasena` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `vm_admin`
--
ALTER TABLE `vm_admin`
  ADD PRIMARY KEY (`ID_Administrador`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- Indices de la tabla `vm_carrito`
--
ALTER TABLE `vm_carrito`
  ADD PRIMARY KEY (`ID_Carrito`);

--
-- Indices de la tabla `vm_mensajes`
--
ALTER TABLE `vm_mensajes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `vm_orden`
--
ALTER TABLE `vm_orden`
  ADD PRIMARY KEY (`ID_Pedido`);

--
-- Indices de la tabla `vm_pedidodetalle`
--
ALTER TABLE `vm_pedidodetalle`
  ADD PRIMARY KEY (`ID_Detalle`),
  ADD KEY `ID_Pedido` (`ID_Pedido`);

--
-- Indices de la tabla `vm_producto`
--
ALTER TABLE `vm_producto`
  ADD PRIMARY KEY (`ID_Producto`);

--
-- Indices de la tabla `vm_usuario`
--
ALTER TABLE `vm_usuario`
  ADD PRIMARY KEY (`ID_Usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `vm_admin`
--
ALTER TABLE `vm_admin`
  MODIFY `ID_Administrador` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vm_carrito`
--
ALTER TABLE `vm_carrito`
  MODIFY `ID_Carrito` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `vm_mensajes`
--
ALTER TABLE `vm_mensajes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vm_orden`
--
ALTER TABLE `vm_orden`
  MODIFY `ID_Pedido` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vm_pedidodetalle`
--
ALTER TABLE `vm_pedidodetalle`
  MODIFY `ID_Detalle` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vm_producto`
--
ALTER TABLE `vm_producto`
  MODIFY `ID_Producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `vm_usuario`
--
ALTER TABLE `vm_usuario`
  MODIFY `ID_Usuario` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `vm_pedidodetalle`
--
ALTER TABLE `vm_pedidodetalle`
  ADD CONSTRAINT `vm_pedidodetalle_ibfk_1` FOREIGN KEY (`ID_Pedido`) REFERENCES `vm_orden` (`ID_Pedido`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
