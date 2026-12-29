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


## 1. DDL Commands

### i) Table Creation (CREATE)

Created a database named `employees` and selected it using the `USE` command. Created the following three tables based on the Employee Database schema:

**1. Departments Table**
- Created the `Departments` table to store department-related information.
- Defined `department_id` as the Primary Key to uniquely identify each department.
- Used `VARCHAR(100)` with the `NOT NULL` constraint for `department_name` to ensure that department names are provided.

**2. Location Table**
- Created the `Location` table to store location-related information.
- Defined `location_id` as the Primary Key to uniquely identify each location.
- Used `VARCHAR(30)` with the `NOT NULL` constraint for the `location` column.

**3. Employees Table**
- Created the `Employees` table to store employee details.
- Defined `employee_id` as the Primary Key to uniquely identify each employee.
- Used `NOT NULL` for `employee_name` to ensure that employee names are provided.
- Used the `ENUM` data type for the `gender` column to restrict values to 'M' or 'F'.
- Used `DECIMAL(10,2)` for the `salary` column to store salary values with two decimal places.
- Established Foreign Key relationships using `department_id` and `location_id` to link the `Employees` table with the `Departments` and `Location` tables, respectively.

**Verification:**
- Used the `SHOW TABLES` command to verify the creation of all three tables.
- Used the `DESC` command to inspect the structure of each table.


## 2. Table Alteration (ALTER):
The ALTER TABLE command is used to modify the structure of an existing table, such as adding, modifying, dropping, or renaming columns without deleting the table or its existing records.

⦿ Add a new column named "email" to the Employees table to store employee email addresses.
- **Adding a Column:** Used the `ALTER TABLE` command with the `ADD COLUMN` clause to add a new column named `email` to the `Employees` table. Defined it as `VARCHAR(100)` to store email addresses and applied the `UNIQUE` constraint to prevent duplicate email values.

ALTER TABLE Employees
ADD COLUMN email VARCHAR(100) UNIQUE;

Explanation:
- ALTER TABLE – Modifies the structure of an existing table.
- Employees – Specifies the table to be modified.
- ADD COLUMN – Adds a new column to the table.
- email – Name of the new column.
- VARCHAR(100) – Defines the column as a variable-length string with a maximum of 100 characters.
- UNIQUE – Ensures that duplicate email addresses are not allowed.

⦿ Modify the data type of the "designation" column in the Employees table to support a wider range of values.
- **Modifying a Column:** Used the `ALTER TABLE` command with the `MODIFY COLUMN` clause to change the data type of the `designation` column to `VARCHAR(200)`, allowing longer designation values to be stored.

ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(200);

Explanation:
- ALTER TABLE – Modifies the structure of an existing table.
- Employees – Specifies the table to be modified.
- MODIFY COLUMN – Changes the data type or size of an existing column.
- designation – Specifies the column to be modified.
- VARCHAR(200) – Increases the maximum character length to 200 to accommodate longer designation values.

⦿ Drop the “age” column from the Employees table.
- **Dropping a Column:** Used the `ALTER TABLE` command with the `DROP COLUMN` clause to remove the `age` column from the `Employees` table.

ALTER TABLE Employees
DROP COLUMN age;

Explanation :
- ALTER TABLE – Modifies the structure of an existing table.
- Employees – Specifies the table to be modified.
- DROP COLUMN – Removes an existing column from the table.
- age – Specifies the column to be deleted.

⦿ Rename the “hire_date” column to “date_of_joining”.
- **Renaming a Column:** Used the `ALTER TABLE` command with the `RENAME COLUMN` clause to rename the `hire_date` column to `date_of_joining` in the `Employees` table.

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

Explanation :
- ALTER TABLE – Modifies the structure of an existing table.
- Employees – Specifies the table to be modified.
- RENAME COLUMN – Renames an existing column.
- hire_date – Specifies the existing column name.
- TO date_of_joining – Assigns the new column name.

3. Table Renaming (RENAME)
The RENAME TABLE command is used to change the name of an existing table without changing its structure or stored data.

3.1. Rename Departments to Departments_Info

RENAME TABLE Departments TO Departments_Info;

explanation:
- RENAME TABLE – Changes the name of an existing table.
- Departments – Specifies the existing table name.
- TO Departments_Info – Assigns the new table name.

3.2
⦿ Rename the "Location" table to "Locations".
RENAME TABLE Location TO Locations;

explanation:
- RENAME TABLE – Renames an existing table.
- Location – Specifies the existing table name.
- TO Locations – Assigns the new table name.
  
