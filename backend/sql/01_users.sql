-- 实验一：用户业务表（在具有建库权限的实验实例上执行一次）。
CREATE DATABASE IF NOT EXISTS user_lab CHARACTER SET utf8mb4;
CREATE USER IF NOT EXISTS 'labuser'@'localhost' IDENTIFIED BY 'change_this_password';
GRANT ALL PRIVILEGES ON user_lab.* TO 'labuser'@'localhost';
USE user_lab;
CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL
);
