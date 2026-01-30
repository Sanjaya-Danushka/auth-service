CREATE USER IF NOT EXISTS 'auth_user'@'localhost'
IDENTIFIED BY 'Aauth123';

CREATE DATABASE IF NOT EXISTS auth;

GRANT ALL PRIVILEGES ON auth.* TO 'auth_user'@'localhost';
FLUSH PRIVILEGES;

USE auth;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL
);

INSERT INTO users (email,password) VALUES ('dsanjaya712@gmail.com','Admin123')
