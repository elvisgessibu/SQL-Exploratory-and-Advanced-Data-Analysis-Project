/*
======================================
Database Exploration
======================================
Purpose:
  - To explore the structure of the database, including lists of table names and their schemas
  - To explore the columns and metadata of the 'dim_customers' table

Table used:
  - INFORMATION_SCHEMA.TABLES
  - INFORMATION_SCHEMA.COLUMNS
========================================
*/

-- Explore All Tables in the Database
SELECT
  TABLE_CATALOG,
  TABLE_SCHEMA,
  TABLE_NAME,
  TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES;

-- Explore All Columns in the Database
SELECT
  TABLE_CATALOG,
  TABLE_SCHEMA,
  TABLE_NAME,
  COLUMN_NAME,
  ORDINAL POSITION
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers';
