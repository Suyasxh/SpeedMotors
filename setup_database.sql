CREATE DATABASE IF NOT EXISTS speedmotors_db;
CREATE USER IF NOT EXISTS 'speedmotors_user'@'localhost' IDENTIFIED BY 'speedmotors_password';
GRANT ALL PRIVILEGES ON speedmotors_db.* TO 'speedmotors_user'@'localhost';
FLUSH PRIVILEGES;