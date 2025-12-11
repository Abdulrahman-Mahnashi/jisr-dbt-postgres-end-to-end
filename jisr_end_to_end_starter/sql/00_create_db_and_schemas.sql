-- 00_create_db_and_schemas.sql
-- Create database and schemas for JISR demo
-- Run in 'postgres' database (or any superuser session)

DO $$
BEGIN
   PERFORM 1 FROM pg_database WHERE datname = 'jisr_demo';
   IF NOT FOUND THEN
      EXECUTE 'CREATE DATABASE jisr_demo';
   END IF;
END $$;

\c jisr_demo

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS marts;

-- Core RAW tables
CREATE TABLE IF NOT EXISTS raw.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  employee_code TEXT,
  first_name_ar TEXT,
  last_name_ar TEXT,
  hire_date DATE,
  status TEXT
);

CREATE TABLE IF NOT EXISTS raw.employment_contracts (
  contract_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT REFERENCES raw.employees(employee_id),
  contract_type TEXT,
  start_date DATE,
  end_date DATE,
  base_salary NUMERIC(12,2),
  housing_allowance NUMERIC(12,2),
  transport_allowance NUMERIC(12,2),
  currency TEXT
);

CREATE TABLE IF NOT EXISTS raw.salary_components (
  component_code TEXT PRIMARY KEY,
  name_ar TEXT,
  component_type TEXT,          -- earning / deduction
  taxable BOOLEAN,
  default_amount NUMERIC(12,2),
  priority_order INT
);
