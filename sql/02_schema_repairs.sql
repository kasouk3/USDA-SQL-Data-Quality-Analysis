-- Inspecting cheese production schema for invalid column identifiers.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('cheese_production');


-- Creating a clean cheese production table with correctly named columns.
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


-- Removing the original cheese production table containing invalid column identifiers.
DROP TABLE cheese_production;


-- Renaming the clean cheese production table to the original table name.
ALTER TABLE cheese_production_clean
RENAME TO cheese_production;

-- Inspecting how cheese production values are currently stored.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM cheese_production
LIMIT 10;

-- Removing embedded commas from cheese production values.
UPDATE cheese_production
SET Value = REPLACE(Value, ',', '');

-- Verifying that cheese production values are stored numerically after cleaning.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM cheese_production
LIMIT 10;

-- Verifying the repaired cheese production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('cheese_production');


-- Confirming that the cheese production row count is preserved after schema repair.
SELECT COUNT(*) AS total_rows
FROM cheese_production;


-- Removing the incorrectly imported coffee production table
-- Resetting the coffee production table after incorrect CSV column mapping:
DROP TABLE coffee_production;


--Recreating the table using the intended USDA production schema:
CREATE TABLE coffee_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
);

-- Displaying table:
SELECT *
FROM coffee_production
LIMIT 10;

-- Recreating a clean egg replacement table with correctly named columns.
CREATE TABLE egg_production_clean (
	Year INTEGER,
	Period TEXT,
	Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Value INTEGER
    );

-- Copying all existing egg production records into the clean schema.
INSERT INTO egg_production_clean
SELECT *
FROM egg_production;

-- Confirming that all records were copied successfully.
SELECT COUNT(*) AS total_rows
FROM egg_production_clean;

-- Removing the original table containing invalid column identifiers.
DROP TABLE egg_production;

-- Renaming the repaired table to the original production table name.
ALTER TABLE egg_production_clean
RENAME TO egg_production;

-- Verifying the repaired egg production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('egg_production');

-- Confirming row count was preserved after schema repair.
SELECT COUNT(*) AS total_rows
FROM egg_production;

-- Removing embedded commas from egg production values.
UPDATE egg_production
SET Value = REPLACE(Value, ',', '');

-- Verifying that Value now resolves correctly and is stored numerically.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM egg_production
LIMIT 10;

-- TODO: Refactor the egg production repair steps into a clearly labelled
-- schema repair pipeline and move final QA checks into the validation script.

-- Inspecting the honey production schema before continuing QA.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('honey_production');

-- Removing the honey production table with invalid column identifiers.
DROP TABLE honey_production;

-- Recreating the honey production table with clean column names.
CREATE TABLE honey_production (
    Year INTEGER,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
 	Value INTEGER
);

-- Verifying the repaired honey production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('honey_production');


-- Removing embedded commas from honey production values.
UPDATE honey_production
SET Value = REPLACE(Value, ',', '');

-- Verifying that Value resolves correctly and inspect its stored datatype.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM honey_production _production
LIMIT 10;





-- Inspecting milk production schema before importing data.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('milk_production');

-- Creating a clean milk production table with correctly named columns.
CREATE TABLE milk_production_clean (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);

-- Removing the empty milk table with invalid column identifiers.
DROP TABLE milk_production;

-- Renaming the clean table to the intended production table name.
ALTER TABLE milk_production_clean
RENAME TO milk_production;

-- Confirming the total number of imported milk production records.
SELECT COUNT(*) AS total_rows
FROM milk_production;

-- Removing embedded commas from milk production values.
UPDATE milk_production
SET Value = REPLACE(Value, ',', '');

-- Verifying that Value resolves correctly and inspect its stored datatype.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM milk_production
LIMIT 10;

-- TODO: Refactor the milk production workflow into a clearly labelled
-- schema repair, cleaning, and validation pipeline.
-- Add explicit pre-cleaning and post-cleaning Value datatype checks.

-- Inspecting state lookup schema before importing data.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('state_lookup');

-- Removing the state lookup table with invalid column identifiers.
DROP TABLE state_lookup;

-- Recreating the state lookup table with clean column names.
CREATE TABLE state_lookup (
    State TEXT,
    State_ANSI INTEGER
);

-- Verifying the repaired state lookup schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('state_lookup');

-- Confirming State_ANSI contains no missing values.
SELECT COUNT(*) AS missing_ansi
FROM state_lookup
WHERE State_ANSI IS NULL;

-- Confirming each State_ANSI code appears only once.
SELECT
    State_ANSI,
    COUNT(*) AS occurrences
FROM state_lookup
GROUP BY State_ANSI
HAVING COUNT(*) > 1;

-- All clear with this table 

-- Inspecting yogurt production schema before importing data.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('yogurt_production');

-- Removing the state lookup table with invalid column identifiers.
DROP TABLE yogurt_production;

-- Recreating the yogurt production table with clean column names.
CREATE TABLE yogurt_production (
    Year INTEGER,
    Period TEXT,
    Geo_Level TEXT,
    State_ANSI INTEGER,
    Commodity_ID INTEGER,
    Domain TEXT,
    Value INTEGER
);

-- Verifying the repaired yogurt production schema.
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('yogurt_production');

-- Removing embedded commas from yogurt production values.
UPDATE yogurt_production
SET Value = REPLACE(Value, ',', '');


-- Verifying that Value resolves correctly and inspect its stored datatype.
SELECT
    Value,
    typeof(Value) AS value_type,
    quote(Value) AS stored_value
FROM yogurt_production
LIMIT 10;

-- TODO: Begin dataset profiling and QA:
-- 1. Profile NULLs and suppressed values such as (D).
-- 2. Validate State_ANSI coverage against state_lookup.
-- 3. Review Period categories (monthly vs MARKETING YEAR).
-- 4. Check duplicates and row counts.
-- 5. Start analysis only after QA checks pass.