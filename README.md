# MySQL Assignment 1 – DDL Commands & Constraints

## Project Overview

This project demonstrates the practical implementation of Data Definition Language (DDL) commands and database constraints using MySQL.

The assignment focuses on creating and managing an employee database, modifying table structures, implementing relational constraints, and verifying database integrity using SQL queries.

## Database Structure

**Database Name:** `employee`

The database consists of three tables:

- **Departments** – Stores department information.
- **Location** – Stores location details.
- **Employees** – Stores employee information and maintains relationships with the Departments and Location tables.

## Part A – DDL Commands

The following DDL operations were implemented:

- **CREATE:** Created the employee database and three tables.
- **ALTER:** Added an email column, modified the designation datatype, dropped the age column, and renamed the hire_date column.
- **RENAME:** Renamed Departments to Departments_Info and Location to Locations.
- **TRUNCATE:** Removed all records from the Employees table.
- **DROP:** Dropped the Employees table and the employee database.

## Part B – Database Constraints

| Table | Constraint | Purpose |
|---|---|---|
| Departments | PRIMARY KEY | Uniquely identifies each department |
| Departments | NOT NULL | Ensures department names are provided |
| Departments | UNIQUE | Prevents duplicate department names |
| Location | AUTO_INCREMENT | Generates sequential location IDs |
| Location | PRIMARY KEY | Uniquely identifies each location |
| Location | NOT NULL | Prevents missing location values |
| Location | UNIQUE | Prevents duplicate locations |
| Employees | PRIMARY KEY | Uniquely identifies each employee |
| Employees | NOT NULL | Ensures employee names are provided |
| Employees | ENUM | Restricts gender values to M or F |
| Employees | CHECK | Ensures employee age is 18 or above |
| Employees | DEFAULT | Assigns the current date when hire_date is omitted |
| Employees | FOREIGN KEY | Establishes relationships with Departments and Location |

## SQL Concepts Practised

- Database creation and management
- Table creation and modification
- DDL commands
- Primary and foreign keys
- UNIQUE and NOT NULL constraints
- AUTO_INCREMENT
- ENUM datatype
- CHECK constraints
- DEFAULT values
- INFORMATION_SCHEMA
- Database structure and constraint verification

## Project Files

| File / Folder | Description |
|---|---|
| `MySQL_Assignment_1_Final.sql` | Complete SQL assignment script |
| `MySQL_Assignment_1_Instructions.pdf` | Original university assignment instructions |
| `Screenshots/` | SQL execution and verification evidence |

## Execution Evidence

The `Screenshots/` directory contains 16 screenshots documenting database creation, table structures, DDL operations, constraint implementation, and verification results.

## Tools Used

- MySQL Server
- MySQL Workbench
- SQL

## Learning Outcome

Through this assignment, I gained practical experience in creating and managing relational database structures, implementing database constraints, and verifying data integrity using MySQL.

---

**Project:** MySQL Assignment 1 – DDL Commands & Constraints  
**Author:** Gloriya V. Johnson
