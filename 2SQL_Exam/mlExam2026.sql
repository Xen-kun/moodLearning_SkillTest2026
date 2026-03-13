-- Create Database
CREATE DATABASE IF NOT EXISTS ml_exam2026;
USE ml_exam2026;

-- Create users table
CREATE TABLE users(
id INT PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(10),
`password` VARCHAR(255),
email VARCHAR(255),
firstname VARCHAR(255),
lastname VARCHAR(255),
created_at datetime
);

-- Create roles table
CREATE TABLE roles(
id INT PRIMARY KEY AUTO_INCREMENT,
`name` VARCHAR(255),
shortname VARCHAR(50)
);

-- Create user-roles table
CREATE TABLE user_roles(
id INT PRIMARY KEY AUTO_INCREMENT,
roleid INT(11),
userid INT(11),
FOREIGN KEY (roleid) REFERENCES roles(id),
FOREIGN KEY (userid) REFERENCES users(id)
);

-- Create departments table
CREATE TABLE departments(
id INT PRIMARY KEy AUTO_INCREMENT,
name VARCHAR(255),
shortname VARCHAR(50)
);

-- Create user_departments table
CREATE TABLE user_department(
id INT PRIMARY KEY AUTO_INCREMENT,
deptid INT(11),
userid INT(11),
FOREIGN KEY (deptid) REFERENCES departments(id),
FOREIGN KEY (userid) REFERENCES users(id)
)

