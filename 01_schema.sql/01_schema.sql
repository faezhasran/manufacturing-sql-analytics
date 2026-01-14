-- ============================
-- DATABASE & TABLE SETUP
-- ============================

-- Create database only if it doesn't exist
CREATE DATABASE IF NOT EXISTS manufacturing_analytics;
USE manufacturing_analytics;

-- Drop table if exists to avoid conflicts
DROP TABLE IF EXISTS production_output;

-- Create production_output table
CREATE TABLE production_output (
    product_code VARCHAR(20),
    product_id VARCHAR(30),
    machine_id VARCHAR(10),
    production_date DATE,
    total_qty INT,
    good_qty INT,
    defect_qty INT
);