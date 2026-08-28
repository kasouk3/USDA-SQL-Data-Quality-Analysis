-- ============================================================
-- USDA Agricultural Production SQL Project
-- 01_schema_setup.sql
--
-- Creating the intended SQLite table structure before importing
-- the USDA source CSV files.
-- ============================================================


-- Creating the state reference table.
CREATE TABLE IF NOT EXISTS state_lookup (
    State TEXT,
    State_ANSI INTEGER
);


-- Creating the cheese production table.
CREATE TABLE IF NOT EXISTS cheese_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);


-- Creating the coffee production table.
CREATE TABLE IF NOT EXISTS coffee_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Creating the egg production table.
CREATE TABLE IF NOT EXISTS egg_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Creating the honey production table.
CREATE TABLE IF NOT EXISTS honey_production (
    Year INTEGER,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Creating the milk production table.
CREATE TABLE IF NOT EXISTS milk_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);


-- Creating the yogurt production table.
CREATE TABLE IF NOT EXISTS yogurt_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);