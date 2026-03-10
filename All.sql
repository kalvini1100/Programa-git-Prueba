
										-- TIENDA_DB
CREATE DATABASE tienda_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO products (name, category, stock, price, image_url) VALUES
('Camiseta Clásica', 'Ropa', 25, 49900, 'https://via.placeholder.com/600x400?text=Camiseta'),
('Zapatos Deportivos', 'Calzado', 15, 129900, 'https://via.placeholder.com/600x400?text=Zapatos');

INSERT INTO products (name, category, stock, price, image_url) VALUES
('Camiseta Clásica', 'Ropa', 25, 49900, 'https://via.placeholder.com/600x400?text=Camiseta'),
('Zapatos Deportivos', 'Calzado', 15, 129900, 'https://via.placeholder.com/600x400?text=Zapatos'),
('Reloj de Pulsera', 'Accesorios', 10, 89900, 'https://via.placeholder.com/600x400?text=Reloj'),
('Bolso Casual', 'Accesorios', 8, 69900, 'https://via.placeholder.com/600x400?text=Bolso'),
('Pantalón Jeans', 'Ropa', 12, 79900, 'https://via.placeholder.com/600x400?text=Jeans'),
('Audífonos Bluetooth', 'Tecnología', 20, 149900, 'https://via.placeholder.com/600x400?text=Audifonos');

CREATE DATABASE tienda_db;
USE tienda_db;

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    imagen_url VARCHAR(255)
);

INSERT INTO producto (nombre, precio, categoria, stock, imagen)
SELECT * FROM (SELECT 'Camiseta Clásica', 49900, 'Ropa', 25, 'https://via.placeholder.com/600x400?text=Camiseta') AS tmp
WHERE NOT EXISTS (SELECT nombre FROM producto WHERE nombre = 'Camiseta Clásica') LIMIT 1;

INSERT INTO producto (nombre, precio, categoria, stock, imagen)
SELECT * FROM (SELECT 'Zapatos Deportivos', 129900, 'Calzado', 15, 'https://via.placeholder.com/600x400?text=Zapatos') AS tmp
WHERE NOT EXISTS (SELECT nombre FROM producto WHERE nombre = 'Zapatos Deportivos') LIMIT 1;

-- ... y así con los demás

DELETE FROM producto;
ALTER TABLE producto AUTO_INCREMENT = 1;

DROP TABLE producto;
DELETE FROM producto WHERE id > 30;
DELETE FROM producto WHERE nombre = 'Camiseta Clásica';

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE producto;
TRUNCATE TABLE orden;
TRUNCATE TABLE detalle_orden;
SET FOREIGN_KEY_CHECKS = 1;

-- 🔧 Reinicio completo de las tablas del proyecto de tienda virtual
-- Autor: Aegon & Diego
-- Uso: Ejecutar este script cuando quieras limpiar completamente las tablas y reiniciar IDs

-- Desactivar restricciones de claves foráneas temporalmente
SET FOREIGN_KEY_CHECKS = 0;

-- Vaciar las tablas en orden (para evitar conflictos por relaciones)
TRUNCATE TABLE detalle_orden;
TRUNCATE TABLE orden;
TRUNCATE TABLE producto;

-- Reiniciar el contador AUTO_INCREMENT
ALTER TABLE detalle_orden AUTO_INCREMENT = 1;
ALTER TABLE orden AUTO_INCREMENT = 1;
ALTER TABLE producto AUTO_INCREMENT = 1;

-- Reactivar las restricciones de claves foráneas
SET FOREIGN_KEY_CHECKS = 1;

-- (Opcional) Insertar datos de ejemplo si lo deseas
INSERT INTO producto (nombre, descripcion, precio, stock, imagen_url) VALUES
('Camiseta Clásica', 'Camiseta de algodón 100% blanca.', 35000, 25, 'img/camiseta1.jpg'),
('Pantalón Jeans', 'Jeans azul oscuro corte regular.', 89000, 15, 'img/jeans1.jpg'),
('Tenis Deportivos', 'Tenis cómodos para correr o caminar.', 120000, 20, 'img/tenis1.jpg'),
('Chaqueta de Cuero', 'Chaqueta sintética negra con forro interno.', 150000, 10, 'img/chaqueta1.jpg'),
('Gorra Negra', 'Gorra ajustable color negro, estilo urbano.', 25000, 40, 'img/gorra1.jpg'),
('Reloj Deportivo', 'Reloj digital resistente al agua.', 75000, 12, 'img/reloj1.jpg');

-- ✅ Fin del script de reinicio

SELECT * FROM orders;
SELECT * FROM order_items;

-- Agregar campo del método de pago
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);

-- Agregar campo del teléfono del comprador
ALTER TABLE orders ADD COLUMN buyer_phone VARCHAR(20);

-- Eliminar todos los ítems relacionados
DELETE FROM order_items WHERE order_id = 5;

-- Luego eliminar el pedido
DELETE FROM orders WHERE id = 5;

DELETE FROM order_items;
DELETE FROM orders;

ALTER TABLE orders 
ADD COLUMN buyer_phone VARCHAR(255),
ADD COLUMN payment_method VARCHAR(255);

DROP TABLE orders;

SELECT * FROM orders ORDER BY id DESC LIMIT 1;

SELECT DATABASE();

-- FIN DE TIENDA_DB

														-- INICIO SICI. 

-- 1. CREACIÓN DE LA BASE DE DATOS
CREATE DATABASE IF NOT EXISTS SICI;
USE SICI;

-- 2. TABLA DE ROLES (1 → N CON USUARIOS)
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(255)
);

-- 2.1 insercion de los 4 roles
INSERT INTO roles (nombre, descripcion) VALUES
('Administrador', 'Control total del sistema.'),
('Master', 'Gestión avanzada y administración intermedia.'),
('Operario', 'Registro y actualización de información.'),
('Supervisor', 'Supervisión y control sobre la operación.');

-- 3. TABLA DE USUARIOS (N → 1 HACIA ROLES)
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    identificacion VARCHAR(50) NOT NULL UNIQUE,
    rol_id INT NOT NULL,
    cargo VARCHAR(100),
    telefono VARCHAR(50),
    direccion VARCHAR(255),
    correo VARCHAR(100),
    estado VARCHAR(50),
    medio_ingreso VARCHAR(50),
    cantidad_info_ingresada INT DEFAULT 0,
    ubicacion VARCHAR(255),
    ip VARCHAR(50),
    username VARCHAR(100) UNIQUE NOT NULL,

    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

-- 4. TABLAS DE FORMULARIOS (CLIENTE, PROVEEDOR, TERCERO, ACTIVO, SERVICIO, PRODUCTO), Todas tienen la misma estructura, ligadas al usuario que registró la información.
-- Estructura base para las 6 tablas:
-- el like crea las demas tablas como la que se selecciona
CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,

    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

CREATE TABLE proveedor LIKE cliente;
ALTER TABLE proveedor MODIFY id INT AUTO_INCREMENT PRIMARY KEY;

CREATE TABLE tercero LIKE cliente;
ALTER TABLE tercero MODIFY id INT AUTO_INCREMENT PRIMARY KEY;

CREATE TABLE activo LIKE cliente;
ALTER TABLE activo MODIFY id INT AUTO_INCREMENT PRIMARY KEY;

CREATE TABLE servicio LIKE cliente;
ALTER TABLE servicio MODIFY id INT AUTO_INCREMENT PRIMARY KEY;

CREATE TABLE producto LIKE cliente;
ALTER TABLE producto MODIFY id INT AUTO_INCREMENT PRIMARY KEY;

-- 5. TABLA DE INVENTARIO, Relacionada al usuario que registra el movimiento.
CREATE TABLE inventario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(100),
    nombre VARCHAR(100),
    categoria VARCHAR(100),
    precio DECIMAL(10,2),
    cantidad INT,
    acciones VARCHAR(255),
    anotaciones TEXT,
    descripcion TEXT,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    fecha_fabricacion DATE,
    fecha_implementacion DATE,
    fecha_vinculacion DATE,
    producto VARCHAR(100),
    tipo VARCHAR(100),
    motivo VARCHAR(255),
    tipo_movimiento VARCHAR(100),
    usuario_id INT NOT NULL,

    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 6. TABLA DE HOJAS DE VIDA DE COMPUTADORES, También relacionada directamente al usuario.
CREATE TABLE hoja_vida_computador (
    id INT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    fecha_fabricacion DATE,
    estado VARCHAR(100),
    descripcion TEXT,
    propietario VARCHAR(100),
    fecha_entrada DATE,
    fecha_salida DATE,
    concepto TEXT,
    costo DECIMAL(10,2),
    analisis TEXT,
    usuario_id INT NOT NULL,

    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- eliminacion de las tablas con like
DROP TABLE IF EXISTS proveedor;
DROP TABLE IF EXISTS tercero;
DROP TABLE IF EXISTS activo;
DROP TABLE IF EXISTS servicio;
DROP TABLE IF EXISTS producto;

-- creacion de tablas independientes por error en el sistema
-- Tabla proveedor
CREATE TABLE proveedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla tercero
CREATE TABLE tercero (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla activo
CREATE TABLE activo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla servicio
CREATE TABLE servicio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tabla producto
CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    cedula_nit VARCHAR(100),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(50),
    numero_contacto VARCHAR(50),
    direccion VARCHAR(255),
    descripcion TEXT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);


									-- INICIO DE SICI_DB
-- 1. Crear la base de datos
CREATE DATABASE IF NOT EXISTS sici_db;
USE sici_db;

-- 2. Tabla roles
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

-- 2.1 insercion de los 4 roles
INSERT INTO roles (nombre, descripcion) VALUES
('Administrador', 'Control total del sistema.'),
('Master', 'Gestión avanzada y administración intermedia.'),
('Operario', 'Registro y actualización de información.'),
('Supervisor', 'Supervisión y control sobre la operación.');

-- 3. Tabla usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    identificacion VARCHAR(50) NOT NULL UNIQUE,
    cargo VARCHAR(100),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    correo VARCHAR(150) UNIQUE,
    estado VARCHAR(50),
    medio_ingreso VARCHAR(100),
    cantidad_info_ingresada INT DEFAULT 0,
    ubicacion VARCHAR(150),
    ip VARCHAR(50),
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol_id INT NOT NULL,
    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

-- 4. Tabla login_registro (bitácora de accesos)
CREATE TABLE login_registro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_ingreso DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip VARCHAR(50),
    ubicacion VARCHAR(150),
    medio_ingreso VARCHAR(100),
    estado VARCHAR(50),
    cantidad_registros_creados INT,
    descripcion VARCHAR(255),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 5. Tabla categoria (para productos, servicios, activos)
CREATE TABLE categoria (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255)
);

-- 6. Tablas de formularios de datos, Todas tienen relación con el usuario que los creó.
-- Cliente
CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    cedula_nit VARCHAR(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Proveedor
CREATE TABLE proveedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    cedula_nit VARCHAR(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Tercero
CREATE TABLE tercero (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    cedula_nit VARCHAR(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Activo
CREATE TABLE activo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    fecha_fabricacion DATE,
    fecha_implementacion DATE,
    usuario_id INT NOT NULL,
    categoria_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

-- Servicio
CREATE TABLE servicio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    estado VARCHAR(50),
    correo VARCHAR(150),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    usuario_id INT NOT NULL,
    categoria_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

-- Producto
CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    precio DOUBLE,
    stock INT,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    usuario_id INT NOT NULL,
    categoria_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);

-- 7. Tabla inventario
CREATE TABLE inventario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(100),
    nombre VARCHAR(150),
    precio DOUBLE,
    cantidad INT,
    descripcion VARCHAR(255),
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    fecha_fabricacion DATE,
    fecha_implementacion DATE,
    fecha_vinculacion DATE,
    producto_id INT,
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (producto_id) REFERENCES producto(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 8. Tabla movimientos_inventario (entradas, salidas, ajustes)
CREATE TABLE movimientos_inventario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inventario_id INT NOT NULL,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    cantidad INT NOT NULL,
    tipo_movimiento VARCHAR(50) NOT NULL, 
    motivo VARCHAR(255),
    usuario_id INT NOT NULL,
    FOREIGN KEY (inventario_id) REFERENCES inventario(id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 9. Tabla hoja_vida_pc
CREATE TABLE hoja_vida_pc (
    id INT AUTO_INCREMENT PRIMARY KEY,
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    fecha_fabricacion DATE,
    estado VARCHAR(100),
    descripcion VARCHAR(255),
    propietario VARCHAR(150),
    fecha_entrada DATE,
    fecha_salida DATE,
    concepto VARCHAR(255),
    costo DOUBLE,
    analisis VARCHAR(255),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

			-- EVIDENCIA 1
			-- INFOLIBRETAS, se debe de realizar de nuevo ya que se borro por accidente este archivo, VER ARCHIVO Y EVIDENCIA CREADA HOY
            SET SQL_SAFE_UPDATES = 0;
-- La forma correcta de escribir la sentencia es
-- SET SQL_SAFE_UPDATES = 0;. Esta instrucción se usa en MySQL para desactivar el modo de actualización segura, lo que permite ejecutar sentencias UPDATE y DELETE sin una cláusula WHERE o sin usar la clave primaria en dicha cláusula. 

--    SET SQL_SAFE_UPDATES = 0;: Esta es la sintaxis correcta para desactivar temporalmente el modo seguro para la sesión actual.
--    Para reactivar: Puedes volver a activar el modo seguro ejecutando SET SQL_SAFE_UPDATES = 1;


			-- EVIDENCIA 2 Y 3
-- SICISS_DB: Sistema Integral de Control de Informacion para Systems Solution
-- 1. Crear la base de datos
CREATE DATABASE siciss_db;
USE siciss_db;

-- 2. Agregar la tabla roles
CREATE TABLE roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255)
);

-- 2.1 insercion de los 4 roles
INSERT INTO roles (nombre, descripcion) VALUES
('Administrador', 'Control total del sistema.'),
('Master', 'Gestión avanzada y administración intermedia.'),
('Operario', 'Registro y actualización de información.'),
('Supervisor', 'Supervisión y control sobre la operación.');

-- 3. Agregar la tabla usuarios
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(150) NOT NULL,
    apellidos VARCHAR(150) NOT NULL,
    tipo_identificacion VARCHAR(100),
    identificacion INT(50) NOT NULL UNIQUE,
    cargo VARCHAR(100),
    telefono INT(50),
    direccion VARCHAR(150),
    correo VARCHAR(150) UNIQUE,
    estado VARCHAR(50),
    medio_ingreso VARCHAR(100),
    cantidad_info_ingresada INT DEFAULT 0,
    ubicacion VARCHAR(150),
    ip INT(50),
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol_id INT NOT NULL,
    FOREIGN KEY (rol_id) REFERENCES roles(id)
);

-- 4. Creacion de las 6 tablas principales
-- 4.1 Cliente
CREATE TABLE cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(150),
    apellidos VARCHAR(150) NOT NULL,
    tipo_identificacion VARCHAR(100),
    cedula_nit INT(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono INT(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 4.2 Proveedor
CREATE TABLE proveedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(150),
    apellidos VARCHAR(150) NOT NULL,
    tipo_identificacion VARCHAR(100),
    cedula_nit INT(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono INT(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 4.3 Tercero
CREATE TABLE tercero (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(150),
    apellidos VARCHAR(150) NOT NULL,
    tipo_identificacion VARCHAR(100),
    cedula_nit INT(50),
    fecha_nacimiento DATE,
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    correo VARCHAR(150),
    estado VARCHAR(50),
    telefono INT(50),
    direccion VARCHAR(150),
    descripcion VARCHAR(255),
    tipo VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 4.4 Activo
CREATE TABLE activo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    valor DOUBLE,
    identificacion INT(255),
    tipo VARCHAR(100),
    fecha_fabricacion DATE,
    fecha_implementacion DATE,
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 4.5 Servicio
CREATE TABLE servicio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    encargado VARCHAR(255),
    valor DOUBLE,
    tipo VARCHAR(100),
    fecha_implementacion DATE,
    empresa VARCHAR(150),
    estado VARCHAR(50),
    correo VARCHAR(150),
    telefono VARCHAR(50),
    direccion VARCHAR(150),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- 4.6 Producto
CREATE TABLE producto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150),
    descripcion VARCHAR(255),
    precio DOUBLE,
    stock INT(255),
    marca VARCHAR(100),
    modelo VARCHAR(100),
    serial VARCHAR(100),
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);
