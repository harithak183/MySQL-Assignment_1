# MySQL Assignment 1 – DDL Commands & Constraints

## 1. Introduction

### What is SQL?

SQL (Structured Query Language) is a standard language used to communicate with relational databases. It allows users to create, retrieve, insert, update, and delete data stored in databases.

### What is MySQL?

MySQL is an open-source Relational Database Management System (RDBMS) that uses SQL to store, manage, and retrieve data. It organizes information into tables consisting of rows and columns.

### What is DDL?

DDL (Data Definition Language) is a category of SQL commands used to define and modify the structure of database objects such as databases and tables.

**Common DDL Commands:**

- `CREATE` – Creates databases and tables.
- `ALTER` – Modifies the structure of existing tables.
- `RENAME` – Renames existing tables.
- `TRUNCATE` – Removes all records from a table while retaining its structure.
- `DROP` – Deletes database objects such as tables and databases.

### What are Constraints?

Constraints are rules applied to table columns to maintain data accuracy, consistency, and integrity.

**Common MySQL Constraints:**

- `PRIMARY KEY` – Uniquely identifies each record in a table.
- `NOT NULL` – Prevents a column from storing NULL values.
- `UNIQUE` – Prevents duplicate values in a column.
- `AUTO_INCREMENT` – Automatically generates sequential numeric identifiers.
- `CHECK` – Restricts values based on a specified condition.
- `DEFAULT` – Assigns a default value when no value is provided.
- `FOREIGN KEY` – Establishes relationships between tables.

## 2. Assignment Objectives

The objective of this assignment is to understand and implement MySQL DDL commands and constraints through the creation and modification of an Employee Database.

The assignment covers:

- Creating a database and tables using `CREATE`.
- Modifying table structures using `ALTER`.
- Renaming tables using `RENAME`.
- Removing all records using `TRUNCATE`.
- Deleting tables and databases using `DROP`.
- Implementing constraints to maintain data integrity.
- Establishing relationships between tables using foreign keys.

## 3. Database Schema

The assignment uses an Employee Database consisting of three tables:

- **Departments** – Stores department-related information.
- **Location** – Stores location-related information.
- **Employees** – Stores employee details and references the Departments and Location tables.

## 4. SQL Implementation

The SQL queries are organized according to the assignment requirements:

1. DDL Commands
   - Table Creation
   - Table Alteration
   - Table Renaming
   - Table Truncation
   - Database and Table Dropping

2. Constraints
   - Database Recreation
   - Departments Table Constraints
   - Location Table Constraints
   - Employees Table Constraints

## 5. Key Learnings

- Understanding SQL and MySQL fundamentals.
- Working with DDL commands to manage database structures.
- Applying constraints to maintain data integrity.
- Creating primary key and foreign key relationships.
- Understanding the importance of database schema design.
