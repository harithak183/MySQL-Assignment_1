create database employee;
use  employee;
create table Departments(department_id int primary key,department_name varchar(100) not null);
create table Location(location_id int primary key,location varchar(30) not null);
create table Employees(employee_id int primary key,employee_name varchar(50) not null,
gender enum('M','F'),age int,hire_date date,designation varchar(100),
department_id int,
foreign key (department_id) REFERENCES  Departments(department_id),
location_id int,
foreign key (location_id) REFERENCES  Location(location_id),
salary decimal(10,2));

SHOW TABLES;
ALTER TABLE Employees
ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);

ALTER TABLE Employees
DROP COLUMN age;
desc employees;
rename table location to Locations;
rename table Departments to Departments_Info;
SHOW TABLES;

truncate table employees;
select * from employees;
DROP TABLE Employees;
DROP DATABASE employee;
SHOW DATABASES;
SHOW TABLES ;

-- CONSTRAINTS--
DROP DATABASE IF EXISTS employee;
create database employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

SHOW DATABASES;
SHOW TABLES ;