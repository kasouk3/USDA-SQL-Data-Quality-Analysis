-- ============================================================
-- USDA Agricultural Production SQL Project
-- 02_schema_repairs.sql
--
-- Documenting schema repairs applied after CSV ingestion
-- introduced invalid column identifiers and mapping issues.
--
-- NOTE:
-- This script records the repair workflow used during the
-- original project build and contains destructive operations
-- such as DROP TABLE. It is not intended to be rerun against
-- the final cleaned database.
-- ============================================================


-- ============================================================
-- CHEESE PRODUCTION
-- ============================================================

-- Inspecting cheese production column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('cheese_production');


-- Creating a clean cheese production replacement table.
CREATE TABLE cheese_production_clean (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);


-- Copying existing cheese production records into the clean schema.
INSERT INTO cheese_production_clean
SELECT *
FROM cheese_production;


-- Confirming that all cheese production records are copied successfully.
SELECT COUNT(*) AS total_rows
FROM cheese_production_clean;


-- Removing the original cheese production table containing invalid identifiers.
DROP TABLE cheese_production;


-- Renaming the repaired cheese table to the intended production table name.
ALTER TABLE cheese_production_clean
RENAME TO cheese_production;


-- Verifying the repaired cheese production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('cheese_production');


-- Confirming that the cheese production row count is preserved.
SELECT COUNT(*) AS total_rows
FROM cheese_production;


-- ============================================================
-- COFFEE PRODUCTION
-- ============================================================

-- Inspecting coffee production column identifiers after the incorrect import.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('coffee_production');


-- Removing the incorrectly mapped coffee production table.
DROP TABLE coffee_production;


-- Recreating coffee production using the intended USDA schema.
CREATE TABLE coffee_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Reimporting coffee_production.csv through DBeaver using explicit target mappings.


-- Verifying the repaired coffee production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('coffee_production');


-- ============================================================
-- EGG PRODUCTION
-- ============================================================

-- Inspecting egg production column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('egg_production');


-- Creating a clean egg production replacement table.
CREATE TABLE egg_production_clean (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Copying existing egg production records into the clean schema.
INSERT INTO egg_production_clean
SELECT *
FROM egg_production;


-- Confirming that all egg production records are copied successfully.
SELECT COUNT(*) AS total_rows
FROM egg_production_clean;


-- Removing the original egg production table containing invalid identifiers.
DROP TABLE egg_production;


-- Renaming the repaired egg table to the intended production table name.
ALTER TABLE egg_production_clean
RENAME TO egg_production;


-- Verifying the repaired egg production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('egg_production');


-- Confirming that the egg production row count is preserved.
SELECT COUNT(*) AS total_rows
FROM egg_production;


-- ============================================================
-- HONEY PRODUCTION
-- ============================================================

-- Inspecting honey production column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('honey_production');


-- Removing the honey production table containing invalid identifiers.
DROP TABLE honey_production;


-- Recreating honey production using its intended five-column schema.
CREATE TABLE honey_production (
    Year INTEGER,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);


-- Reimporting honey_production.csv through DBeaver using explicit target mappings.


-- Verifying the repaired honey production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('honey_production');


-- ============================================================
-- MILK PRODUCTION
-- ============================================================

-- Inspecting milk production column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('milk_production');


-- Creating a clean milk production replacement table.
CREATE TABLE milk_production_clean (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);


-- Removing the empty milk production table containing invalid identifiers.
DROP TABLE milk_production;


-- Renaming the clean milk table to the intended production table name.
ALTER TABLE milk_production_clean
RENAME TO milk_production;


-- Reimporting milk_production.csv through DBeaver using explicit target mappings.


-- Verifying the repaired milk production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('milk_production');


-- ============================================================
-- STATE LOOKUP
-- ============================================================

-- Inspecting state lookup column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('state_lookup');


-- Removing the state lookup table containing invalid identifiers.
DROP TABLE state_lookup;


-- Recreating the state lookup table with clean column names.
CREATE TABLE state_lookup (
    State TEXT,
    State_ANSI INTEGER
);


-- Reimporting state_lookup.csv through DBeaver using explicit target mappings.


-- Verifying the repaired state lookup schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('state_lookup');


-- ============================================================
-- YOGURT PRODUCTION
-- ============================================================

-- Inspecting yogurt production column identifiers for hidden characters.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('yogurt_production');


-- Removing the yogurt production table containing invalid identifiers.
DROP TABLE yogurt_production;


-- Recreating yogurt production using the intended USDA schema.
CREATE TABLE yogurt_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);


-- Reimporting yogurt_production.csv through DBeaver using explicit target mappings.


-- Verifying the repaired yogurt production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('yogurt_production');