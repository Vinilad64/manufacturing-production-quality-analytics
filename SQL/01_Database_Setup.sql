
-- Project: Manufacturing Production & Quality Analytics
-- Database: MySQL 
CREATE DATABASE IF NOT EXISTS manufacturing_quality;
USE manufacturing_quality;

DROP TABLE IF EXISTS production_quality;
CREATE TABLE production_quality (
    record_id INT PRIMARY KEY,
    production_date DATE NOT NULL,
    production_line VARCHAR(20) NOT NULL,
    shift VARCHAR(20) NOT NULL,
    product VARCHAR(50) NOT NULL,
    batch_id VARCHAR(40) NOT NULL UNIQUE,
    planned_units INT NOT NULL,
    produced_units INT NOT NULL,
    good_units INT NOT NULL,
    rejected_units INT NOT NULL,
    downtime_minutes INT NOT NULL,
    primary_defect_type VARCHAR(40) NOT NULL,
    CHECK (planned_units >= 0),
    CHECK (produced_units >= 0),
    CHECK (good_units >= 0),
    CHECK (rejected_units >= 0),
    CHECK (good_units + rejected_units = produced_units)
);

-- Import data/production_quality.csv using MySQL Workbench Table Data Import Wizard.
