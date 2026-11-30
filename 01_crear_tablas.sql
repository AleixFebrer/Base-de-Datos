-- BD02 | Aleix Febrer Febrer
-- Esquema nuevo para poder repetir la práctica sin modificar gimnasio_bd02.
CREATE DATABASE gimnasio_bd02_demo;
USE gimnasio_bd02_demo;

-- Ejercicio 1
CREATE TABLE CLIENT (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE EQUIPMENT (
    equipment_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    category ENUM('Free Weight', 'Cardio', 'Strength') NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,
    CONSTRAINT chk_quantity_positive CHECK (quantity > 0)
);

CREATE TABLE RENT (
    rent_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME NULL,
    FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
    FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)
);

SHOW TABLES;
