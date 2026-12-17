-- ============================================================
-- MYSQL ASSIGNMENT 1
-- DDL COMMANDS AND CONSTRAINTS
-- Database: employee
-- ============================================================


-- ============================================================
-- PART A: DDL COMMANDS
-- ============================================================

-- 1. DATABASE AND TABLE CREATION

DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;


-- 1.1 Create Departments table

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);


-- 1.2 Create Location table

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);


-- 1.3 Create Employees table

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);


-- 2. TABLE ALTERATION

-- 2.1 Add email column

ALTER TABLE Employees
ADD COLUMN email VARCHAR(100);


-- 2.2 Modify designation datatype

ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(150);


-- 2.3 Drop age column

ALTER TABLE Employees
DROP COLUMN age;


-- 2.4 Rename hire_date column

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;


-- 3. TABLE RENAMING

-- 3.1 Rename Departments table

RENAME TABLE Departments TO Departments_Info;


-- 3.2 Rename Location table

RENAME TABLE Location TO Locations;


-- 4. TABLE TRUNCATION

TRUNCATE TABLE Employees;


-- 5. TABLE AND DATABASE DROPPING

-- 5.1 Drop Employees table

DROP TABLE Employees;


-- 5.2 Drop employee database

DROP DATABASE employee;



-- ============================================================
-- PART B: CONSTRAINTS
-- ============================================================

-- 1. DATABASE RECREATION

DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;


-- 2. DEPARTMENTS TABLE CONSTRAINTS

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);


-- 3. LOCATION TABLE CONSTRAINTS

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);


-- 4. EMPLOYEES TABLE CONSTRAINTS

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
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


-- ============================================================
-- 5. VERIFICATION
-- ============================================================

-- 5.1 Verify database

SELECT DATABASE();


-- 5.2 Verify all tables

SHOW TABLES;


-- 5.3 Verify Departments table

DESCRIBE Departments;

SHOW CREATE TABLE Departments;


-- 5.4 Verify Location table

DESCRIBE Location;

SHOW CREATE TABLE Location;


-- 5.5 Verify Employees table

DESCRIBE Employees;

SHOW CREATE TABLE Employees;


-- 5.6 Verify indexes and primary keys

SHOW INDEX FROM Departments;

SHOW INDEX FROM Location;

SHOW INDEX FROM Employees;


-- 5.7 Verify CHECK constraints

SELECT
    CONSTRAINT_NAME,
    CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'employee';


-- 5.8 Verify foreign key relationships

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'employee'
AND REFERENCED_TABLE_NAME IS NOT NULL;


-- ============================================================
-- END OF MYSQL ASSIGNMENT 1
-- ============================================================

SELECT
    COLUMN_NAME,
    COLUMN_DEFAULT,
    COLUMN_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME = 'Employees'
AND COLUMN_NAME IN ('gender', 'age', 'hire_date');