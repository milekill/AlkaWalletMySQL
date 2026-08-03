--Conexión:
\sql
\connect root@localhost

--Crea y usa la database:
CREATE DATABASE IF NOT EXISTS alke_wallet;
USE alke_wallet;

--Muestra la Database:
SHOW DATABASE;

--Crea Tabla Usuarios
CREATE TABLE Usuarios (user_id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, correo VARCHAR(100) UNIQUE NOT NULL, contrasena VARCHAR(255) NOT NULL, saldo DECIMAL(10,2) DEFAULT 0.00, fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP);

DESCRIBE Usuarios;

--Crea Tabla Transacción:
CREATE TABLE Transaccion (transaction_id INT AUTO_INCREMENT PRIMARY key, sender_user_id INT NOT NULL, receiver_user_id INT NOT NULL, importe DECIMAL(10,2) NOT NULL, transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN key (sender_user_id) REFERENCES Usuarios(user_id), FOREIGN KEY (receiver_user_id) REFERENCES Usuarios(user_id));

DESCRIBE Transaccion;

--Crea Tabla Moneda:
CREATE TABLE Moneda (currency_id INT AUTO_INCREMENT PRIMARY KEY, currency_name VARCHAR(50) NOT NULL, currency_symbol VARCHAR(10) NOT NULL);

DESCRIBE Moneda;

--Muestra las tablas
SHOW TABLES;

--Datos
--Usuarios
INSERT INTO Usuarios (nombre, correo, contrasena, saldo)
VALUES 
('Carola Martínez', 'carola@mail.cl', 'clave123', 50000.00),
('Diego Soto', 'diego@mail.cl', 'clave456', 120000.00),
('Luis Lopez', 'luis@mail.cl', 'clave333', 200000.00),
('María Vega', 'maria@mail.cl', 'clave789', 750000.00);

SELECT * FROM Usuarios;

--Transacciones
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe)
VALUES 
(1, 2, 10000.00),
(2, 3, 25000.00),
(3, 1, 40000.00),
(4, 1, 30000.00),
(2, 3, 7000.00),
(4, 1, 10000.00),
(4, 2, 5000.00);

SELECT * FROM Transaccion;

--Monedas
INSERT INTO Moneda (currency_name, currency_symbol)
VALUES 
('Peso Chileno', 'CLP'),
('Peso Argentino', 'ARG'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR');

SELECT * FROM Moneda;

--SELECT básico sobre la tabla usuario.
SELECT nombre FROM Usuarios;

--Filtro dinámico con WHERE y operadores lógicos.
SELECT nombre AS consulta FROM Usuarios WHERE user_id = 1;

--Unir las tablas transacción y usuario mediante INNER JOIN. 
SELECT t.transaction_id, u.nombre AS emisor, t.importe
FROM Transaccion t
INNER JOIN Usuarios u ON t.sender_user_id = u.user_id;

--Sub‐consulta para obtener el total de transacciones por usuario.
SELECT u.nombre, t.total_transacciones
FROM Usuarios u
JOIN (SELECT sender_user_id, COUNT(*) AS total_transacciones
    	FROM transaccion
    	GROUP BY sender_user_id) t 
ON u.user_id = t.sender_user_id;

--Tarea Plus: Crear una vista que muestre el top‐5 de usuarios con mayor saldo.
SELECT user_id, nombre, saldo AS id, nombre, saldo
FROM Usuarios
ORDER BY saldo DESC
LIMIT 5;

--Actualizar el saldo de un usuario luego de una transacción.
UPDATE Usuarios SET Saldo = Saldo - 1000 WHERE user_id = 1;

--Implementar una transacción con START TRANSACTION, COMMIT y ROLLBACK.
START TRANSACTION;
UPDATE Usuarios SET Saldo = Saldo - 1000 WHERE user_id = 1;
UPDATE Usuarios SET Saldo = Saldo + 1000 WHERE user_id = 2;
SELECT * FROM Usuarios;
COMMIT;

START TRANSACTION;
UPDATE Usuarios SET Saldo = Saldo - 1000 WHERE user_id = 1;
UPDATE Usuarios SET Saldo = Saldo + 1000 WHERE user_id = 2;
IF (SELECT saldo FROM Usuarios WHERE user_id = 1) < 0 THEN
  ROLLBACK;
END IF;

--Simular un error de integridad referencial y revertir la operación.
START TRANSACTION;
UPDATE Usuarios SET Saldo = Saldo - 5000 WHERE user_id = 1;
SELECT * FROM Usuarios;
ROLLBACK;
SELECT * FROM Usuarios;

--Diseñar un script que cargue 50 transacciones aleatorias usando secuencias.
INSERT INTO transaccion (sender_user_id, receiver_user_id, importe)
WITH RECURSIVE sequence AS (
    	SELECT 1 AS n
    	UNION ALL
    	SELECT n + 1 FROM sequence WHERE n < 5)
SELECT 
    		FLOOR(1 + RAND() * 10) AS sender_user_id,
    		FLOOR(1 + RAND() * 10) AS receiver_user_id,
    		ROUND(5 + RAND() * 99999, 2) AS importe
FROM sequence;

--Modificar la tabla usuario para añadir la fecha de creación usando ALTER TABLE.
ALTER TABLE Usuarios
ADD fecha_transaccion_2 DATETIME CURRENT_TIMESTAMP;