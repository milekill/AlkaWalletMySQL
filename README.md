# Alke Wallet MySQL

## Interaccion con la base de datos para una billetera digital y transacciones de usuarios.

    Desarrollada con MySQL

    **Proyecto ABP Modulo 5**

    https://github.com/milekill/AlkaWalletMySQL.git

    02-08-2026 Valparaíso, Chile.

    Andreas Müller S.

Versión:1.0.1.1

Como instalar proyecto: este proyecto no necesita instalación, su puede utilizar directamente con MySQL.

----------------------------------------


1. Las bases de datos relacionales (Lección 1)
Objetivo: ejecutar sentencias en SQLOnline y organizar scripts.sql desde Visual Studio Code.
Tareas a desarrollar:
•	Crear una cuenta (gratuita) en sqliteonline.com (modo MySQL 8) u otra plataforma equivalente.
	Este trabajo fue hecho con MySQL Shell
- \sql
- \connect root@localhost	
![Myqls](/Pantallas/Recursos_iniciales/01.png)
 

•	Configurar Visual Studio Code con la extensión SQLTools (o similar) y crear el archivo AlkeWallet.sql.
	Archivo Alke_wallet.sql para scripts:
![Alke_wallet.sql](/Pantallas/Recursos_iniciales/02.png)
 
•	Ejecutar en SQLOnline los comandos CREATE DATABASE AlkeWallet; USE AlkeWallet; y verificar la creación con SHOW DATABASES;.
		Create and Use database:
-	CREATE DATABASE IF NOT EXISTS alke_wallet;
-	USE alke_wallet;
![Create and Use database](/Pantallas/Recursos_iniciales/03.png)
 
Show Database:
o	SHOW DATABASE;
![Show Database](/Pantallas/Recursos_iniciales/04.png)
 
•	Explorar objetos básicos mediante comandos SHOW TABLES; y DESCRIBE <table>.
o	DESCRIBE Moneda;
![DESCRIBE](/Pantallas/Recursos_iniciales/05.png)
 
o	SHOW TABLES;
![SHOW](/Pantallas/Recursos_iniciales/06.png)
 

•	Tabla comparativa: RDBMS libres vs. comerciales.
![comparativa](/Pantallas/Recursos_iniciales/07.png)
 	Libres	Comerciales
Ejemplos	PostgreSQL, MySQL, MariaDB, SQLite	Oracle Database, Microsoft SQL Server, IBM DB2
Costo Inicial	Gratis para descargar y usar (sin costo de licencia).	 Costos elevados por licencias de uso por núcleo, servidor o usuario.
Soporte Técnico	Basado en comunidades de desarrolladores, foros y empresas de terceros opcionales.	 Soporte oficial directo del proveedor 24/7 y con tiempos de respuesta garantizados por contrato.
Rendimiento y Estabilidad	Muy altos en cargas estándar y en constante evolución gracias a la comunidad.	 Altamente optimizados para entornos corporativos masivos, con herramientas nativas de diagnóstico complejo.


2. Consultas a una o varias tablas (Lección 2)
•	Ejecutar consultas SELECT básicas sobre la tabla usuario.
SELECT nombre FROM Usuarios;
![SELECT básicas](/Pantallas/Recursos_iniciales/08.png)
 

•	Implementar filtros dinámicos con WHERE y operadores lógicos.
SELECT nombre AS consulta FROM Usuarios WHERE user_id = 1;
![filtros](/Pantallas/Recursos_iniciales/09.png)
 
•	Unir las tablas transacción y usuario mediante INNER JOIN. 
SELECT t.transaction_id, u.nombre AS emisor, t.importe
FROM Transaccion t
INNER JOIN Usuarios u ON t.sender_user_id = u.user_id;
![INNER JOIN](/Pantallas/Recursos_iniciales/10.png)
 

•	Practicar sub‐consultas para obtener el total de transacciones por usuario.
SELECT u.nombre, t.total_transacciones
FROM Usuarios u
JOIN (SELECT sender_user_id, COUNT(*) AS total_transacciones
    	FROM transaccion
    	GROUP BY sender_user_id) t 
ON u.user_id = t.sender_user_id;

![sub‐consultas](/Pantallas/Recursos_iniciales/11.png)
 

	* Tarea Plus: Crear una vista que muestre el top‐5 de usuarios con mayor saldo.
SELECT user_id, nombre, saldo AS id, nombre, saldo
FROM Usuarios
ORDER BY saldo DESC
LIMIT 5;

![top‐5 de usuarios](/Pantallas/Recursos_iniciales/12.png)
 
3. Sentencias para la manipulación de datos y transaccionalidad (Lección 3)
•	Insertar registros de prueba en usuario, moneda y transacción.
Datos
INSERT INTO Usuarios (nombre, correo, contrasena, saldo)
VALUES 
('Carola Martínez', 'carola@mail.cl', 'clave123', 50000.00),
('Diego Soto', 'diego@mail.cl', 'clave456', 120000.00),
('Luis Lopez', 'luis@mail.cl', 'clave333', 200000.00),
('María Vega', 'maria@mail.cl', 'clave789', 750000.00);

SELECT * FROM Usuarios;
![INSERT INTO Usuarios](/Pantallas/Recursos_iniciales/13.png)
 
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
![INSERT INTO Transaccion](/Pantallas/Recursos_iniciales/14.png)
 

INSERT INTO Moneda (currency_name, currency_symbol)
VALUES 
('Peso Chileno', 'CLP'),
('Peso Argentino', 'ARG'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR');

SELECT * FROM Moneda;
![INSERT INTO Moneda](/Pantallas/Recursos_iniciales/15.png)
 

•	Actualizar el saldo de un usuario luego de una transacción.
UPDATE Usuarios SET Saldo = Saldo - 1000 WHERE user_id = 1;


•	Implementar una transacción con START TRANSACTION, COMMIT y ROLLBACK.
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

![START TRANSACTION](/Pantallas/Recursos_iniciales/16.png)

 
•	Simular un error de integridad referencial y revertir la operación.
START TRANSACTION;
UPDATE Usuarios SET Saldo = Saldo - 5000 WHERE user_id = 1;
SELECT * FROM Usuarios;
ROLLBACK;
SELECT * FROM Usuarios;

* Tarea Plus: Diseñar un script que cargue 50 transacciones aleatorias usando secuencias.
INSERT INTO transaccion (sender_user_id, receiver_user_id, importe)
WITH RECURSIVE sequence AS (
    	SELECT 1 AS n
    	UNION ALL
    	SELECT n + 1 FROM sequence WHERE n < 5)
SELECT 
    		FLOOR(1 + RAND() * 50) AS sender_user_id,
    		FLOOR(1 + RAND() * 50) AS receiver_user_id,
    		ROUND(5 + RAND() * 99999, 2) AS importe
FROM sequence;


•	Tabla explicativa de las propiedades ACID.
![Tabla explicativa ACID](/Pantallas/Recursos_iniciales/17.png)
 	Principios ACID	
Atomicidad	La transacción es una unidad indivisible. Se ejecuta todo o nada.	Si alguna operación falla, todas las anteriores se deshacen (rollback). Ejemplo: si retirar $100 falla, no se deposita nada en la otra cuenta.
Consistencia	Las transacciones llevan la base de datos de un estado válido a otro estado válido.	Se respetan todas las reglas de integridad, constraints y restricciones. Si algo las viola, la transacción se cancela.
Aislamiento	Las transacciones en ejecución son independientes, no se afectan entre sí.	Evita problemas como lecturas sucias, lecturas no repetibles y escrituras fantasma cuando muchos usuarios operan al mismo tiempo.
Durabilidad	Una vez confirmada la transacción, los cambios persisten para siempre.	Incluso si el servidor se apaga o hay un fallo eléctrico después del COMMIT, los datos siguen allí al reiniciar.


4. Sentencias para la definición de tablas (DDL) - (Lección 4)
•	Crear la base de datos AlkeWallet y seleccionar su uso.
o	CREATE DATABASE IF NOT EXISTS alke_wallet;
o	USE alke_wallet;
![Use database](/Pantallas/Recursos_iniciales/18.png)
 

•	Definir la tabla usuario con PRIMARY KEY (user_id) y atributos básicos.
Tabla Usuarios
o	CREATE TABLE Usuarios (user_id INT AUTO_INCREMENT PRIMARY KEY, nombre VARCHAR(100) NOT NULL, correo VARCHAR(100) UNIQUE NOT NULL, contrasena VARCHAR(255) NOT NULL, saldo DECIMAL(10,2) DEFAULT 0.00, fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP);

o	DESCRIBE Usuarios;

![TABLE Usuarios](/Pantallas/Recursos_iniciales/19.png)
 

•	Definir la tabla moneda (currency_id, currency_name, currency_symbol).
Tabla Moneda:
o	CREATE TABLE Moneda (currency_id INT AUTO_INCREMENT PRIMARY KEY, currency_name VARCHAR(50) NOT NULL, currency_symbol VARCHAR(10) NOT NULL);

o	DESCRIBE Moneda;

![TABLE Moneda](/Pantallas/Recursos_iniciales/20.png)
 
	
•	Definir la tabla transacción con claves foráneas a usuario y la moneda de la Wallet.
Tabla Transacción:
o	CREATE TABLE Transaccion (transaction_id INT AUTO_INCREMENT PRIMARY key, sender_user_id INT NOT NULL, receiver_user_id INT NOT NULL, importe DECIMAL(10,2) NOT NULL, transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP, FOREIGN key (sender_user_id) REFERENCES Usuarios(user_id), FOREIGN KEY (receiver_user_id) REFERENCES Usuarios(user_id));

o	DESCRIBE Transaccion;

![DETABLE Transaccion](/Pantallas/Recursos_iniciales/21.png)
 

•	Añadir restricciones NOT NULL e índices compuestos para optimizar búsquedas.
receiver_user_id INT NOT NULL, importe DECIMAL(10,2) NOT NULL.

*Tarea Plus: Modificar la tabla usuario para añadir la fecha de creación usando ALTER TABLE.
ALTER TABLE Usuarios
ADD fecha_transaccion_2 DATETIME CURRENT_TIMESTAMP;



5. El modelo entidad‐relación (Lección 5)
•	Extraer requerimientos y listar entidades, atributos y relaciones.
•	Dibujar el diagrama ER con una herramienta libre (p. ej., dbdiagram.io, drawSQL) o con la extensión draw.io en VS Code.
•	Definir cardinalidades y opcionalidades entre usuario, transacción y moneda.
•	Aplicar reglas de normalización hasta 3FN y documentar los cambios.
•	Generar el script DDL final de forma manual (o exportado desde la herramienta ERD) y probarlo en SQLOnline. 
![modelo1](/Pantallas/Recursos_iniciales/22.png)
![modelo2](/Pantallas/Recursos_iniciales/23.png)
 

--------------------------------------------------------------