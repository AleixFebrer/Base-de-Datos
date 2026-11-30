USE gimnasio_bd02_demo;

-- Ejercicio 2
-- 1. Añadir el nivel del equipo.
ALTER TABLE EQUIPMENT
ADD COLUMN tier ENUM('Free', 'Normal', 'Premium') NOT NULL;

-- 2. Fijar una cantidad mínima de 3.
ALTER TABLE EQUIPMENT
ADD CONSTRAINT chk_quantity_minimum CHECK (quantity >= 3);

-- 3. Validar la fecha de registro.
ALTER TABLE CLIENT
ADD CONSTRAINT chk_registration_date
CHECK (registration_date > '2026-03-13');

-- 4. Limitar la hora de inicio del alquiler.
ALTER TABLE RENT
ADD CONSTRAINT chk_rent_start_time
CHECK (TIME(start_date) BETWEEN '06:00:00' AND '21:00:00');

-- 5. Quitar la restricción anterior de cantidad.
ALTER TABLE EQUIPMENT DROP CHECK chk_quantity_positive;

-- 6. Quitar la columna de teléfono.
ALTER TABLE CLIENT DROP COLUMN phone;

-- 7. Evitar nombres de equipos repetidos.
ALTER TABLE EQUIPMENT
ADD CONSTRAINT uq_equipment_name UNIQUE (name);

-- 8. Definir una clave primaria compuesta.
ALTER TABLE RENT
    ADD UNIQUE KEY uq_rent_id (rent_id),
    DROP PRIMARY KEY,
    ADD PRIMARY KEY (client_id, equipment_id);

-- 9. Permitir solo un alquiler abierto por cliente.
CREATE UNIQUE INDEX uq_rent_active_client
ON RENT ((CASE WHEN end_date IS NULL THEN client_id ELSE NULL END));

SHOW INDEX FROM RENT WHERE Key_name = 'uq_rent_active_client';

-- 10. Renombrar CLIENT.
RENAME TABLE CLIENT TO MEMBER;

-- 11. Eliminar RENT.
DROP TABLE RENT;
SHOW TABLES;

-- 12. Crear el usuario si no existe y darle permisos sobre el equipo.
CREATE USER IF NOT EXISTS 'aleix'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
GRANT SELECT, INSERT ON gimnasio_bd02_demo.EQUIPMENT TO 'aleix'@'localhost';
SHOW GRANTS FOR 'aleix'@'localhost';

