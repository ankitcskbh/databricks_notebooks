-- Databricks notebook source
-- This is a Databricks SQL notebook stored as a .sql file
-- You can import this into Databricks and each "COMMAND" block becomes a cell

-- COMMAND ----------
-- 1. Create a schema (database) if it does not exist

CREATE SCHEMA IF NOT EXISTS demo_db;
USE demo_db;

-- COMMAND ----------
-- 2. Create a sample table

CREATE OR REPLACE TABLE demo_db.customers (
  customer_id   INT,
  customer_name STRING,
  country       STRING,
  signup_date   DATE
);

-- COMMAND ----------
-- 3. Insert some sample data

INSERT INTO demo_db.customers (customer_id, customer_name, country, signup_date)
VALUES
  (1, 'Alice',  'India', '2024-01-01'),
  (2, 'Bob',    'USA',   '2024-02-15'),
  (3, 'Chloe',  'UK',    '2024-03-10'),
  (4, 'David',  'India', '2024-03-25');

-- COMMAND ----------
-- 4. Basic select

SELECT * 
FROM demo_db.customers;

-- COMMAND ----------
-- 5. Simple filter and order

SELECT 
  customer_id,
  customer_name,
  country,
  signup_date
FROM demo_db.customers
WHERE country = 'India'
ORDER BY signup_date DESC;

-- COMMAND ----------
-- 6. Aggregation example

SELECT 
  country,
  COUNT(*) AS total_customers
FROM demo_db.customers
GROUP BY country
ORDER BY total_customers DESC;

-- COMMAND ----------
-- 7. Using a view

CREATE OR REPLACE VIEW demo_db.indian_customers AS
SELECT *
FROM demo_db.customers
WHERE country = 'India';

SELECT * FROM demo_db.indian_customers;

-- COMMAND ----------
-- 8. Example of parameterization using Datab
