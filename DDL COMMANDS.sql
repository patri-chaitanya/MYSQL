-- creating new database
-- syntax: CREATE DATABASE database_name;
CREATE DATABASE IT_Company;

DROP DATABASE IT_Company;
-- Creates the New database if database not exists
CREATE DATABASE IF NOT EXISTS IT_Company;

CREATE DATABASE IF NOT EXISTS NON_IT_Company;

-- use database syntax: USE Database_name
USE IT_COMPANY;


-- Creating new table
-- syntax: CREATE TABLE Tablename(col_name1 datatype,col2_name2 datatype);
CREATE TABLE employees(
emp_id INT,
Name CHARACTER(30),
Age INT
);

-- It describe the table structure
select * from employees;

-- another way of describe the table structure
Describe employees;

-- Add new column to an existing table
-- syntax: ALTER TABLE Table_name ADD COLUMN Col_name datatype:

ALTER TABLE employees add column salary int;
DESCRIBE employees;

ALTER TABLE employees add column salary2 int;

DESCRIBE employees;

-- Droping the column from an existing table
-- Syntax: ALTER TABLE Table_name Drop COLUMN Col_name;
ALTER TABLE employees drop column salary2;
Describe employees;

-- Renaming table name
-- Syntax: RENAME TABLE OLD_TABLE_NAME TO NEW_TABLE_NAME;
Rename table employees to Employees_info;

-- Renaming the column name in the table 
-- Syntax: ALTER TABLE TABLE_NAME RENAME COLUMN OLD_COLUMN_NAME TO NEW_COLUMN_NAME;
ALTER TABLE EMPLOYEES_INFO 
Rename COLUMN NAME TO EMP_NAME;

Describe employees_info;


-- MODIFY THE COLUMN DATATYPE
-- SYNTAX: ALTER TABLE TABLE_NAME MODIFY col_name NEW_Datatype;
ALTER TABLE EMPLOYEES_INFO MODIFY EMP_NAME VARCHAR(50);

DESCRIBE EMPLOYEES_INFO;

-- DROP the database if exists
DROP DATABASE IF EXISTS non_it_company;

use it_company;












