-- QA 1: Counting records across all tables:


-- Counting cheese production records and label the result for the QA summary.
SELECT
    'cheese_production' AS table_name,
    COUNT(*) AS total_rows
FROM cheese_production

UNION ALL

-- Counting coffee production records and labelling the result for the QA summary.
SELECT
    'coffee_production', 
    COUNT(*)
FROM coffee_production

UNION ALL

-- Counting egg production records and labelling the result for the QA summary.
SELECT
    'egg_production',
    COUNT(*)
FROM egg_production

UNION ALL

-- Counting honey production records and labelling the result for the QA summary.
SELECT
    'honey_production',
    COUNT(*)
FROM honey_production

UNION ALL

-- Counting milk production records and labelling the result for the QA summary.
SELECT
    'milk_production' ,
    COUNT(*)
FROM milk_production

UNION ALL
-- Counting state lookup records and labelling the result for the QA summary.
SELECT
    'state_lookup',
    COUNT(*)
FROM state_lookup

UNION ALL
-- Counting state lookup records and labelling the result for the QA summary.
SELECT
    'yogurt_production',
    COUNT(*)
FROM yogurt_production;


-------------------------------------------------------------------------------

-- QA 2: Counting missing values across cheese production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM cheese_production;

-- QA 2.1: Counting missing values across coffee production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM coffee_production;
-- QA 2.2: Counting missing values across egg production columns.

SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM egg_production;

-- QA 2.3: Counting missing values across honey production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM honey_production;

-- QA 2.4: Counting missing values across milk production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM milk_production;

-- QA 2.5: Counting missing values across state lookup columns.
SELECT 
	COUNT(*) - COUNT(State) AS state_nulls,
	COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls
FROM state_lookup;

-- QA 2.6: Counting missing values across yogurt production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM yogurt_production; 
 -- ✅ QA 2: Confirming that no NULL values are present across the validated tables.


-------------------------------------------------------------------------------
-- 🔁 QA 3: Checking for exact duplicate records across the validated tables.


-- Checking cheese production records for exact duplicates.
SELECT
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value,
    COUNT(*) AS duplicate_count
FROM cheese_production
GROUP BY
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value
HAVING COUNT(*) > 1;


-- Checking coffee production records for exact duplicates.
SELECT
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value,
    COUNT(*) AS duplicate_count
FROM coffee_production
GROUP BY
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value
HAVING COUNT(*) > 1;


-- Checking egg production records for exact duplicates.
SELECT
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value,
    COUNT(*) AS duplicate_count
FROM egg_production
GROUP BY
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value
HAVING COUNT(*) > 1;


-- Checking honey production records for exact duplicates.
SELECT
    Year,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value,
    COUNT(*) AS duplicate_count
FROM honey_production
GROUP BY
    Year,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Value
HAVING COUNT(*) > 1;


-- Checking milk production records for exact duplicates.
SELECT
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value,
    COUNT(*) AS duplicate_count
FROM milk_production
GROUP BY
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value
HAVING COUNT(*) > 1;


-- Checking state lookup records for exact duplicates.
SELECT
    State,
    State_ANSI,
    COUNT(*) AS duplicate_count
FROM state_lookup
GROUP BY
    State,
    State_ANSI
HAVING COUNT(*) > 1;


-- Checking yogurt production records for exact duplicates.
SELECT
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value,
    COUNT(*) AS duplicate_count
FROM yogurt_production
GROUP BY
    Year,
    Period,
    Geo_Level,
    State_ANSI,
    Commodity_ID,
    Domain,
    Value
HAVING COUNT(*) > 1;

-- ✅ QA 3: Confirming that no exact duplicate records are present across the validated tables.


-- 🧪 QA 4: Profiling yogurt production value types for non-numeric USDA codes.

-- Counting stored data types in yogurt production values.
SELECT
    typeof(Value) AS value_type,
    COUNT(*) AS type_count
FROM yogurt_production
GROUP BY typeof(Value);

-- Inspecting non-numeric yogurt production values.
SELECT
    Value,
    COUNT(*) AS value_count
FROM yogurt_production
WHERE typeof(Value) = 'text'
GROUP BY Value;
-- ✅ QA 4: Confirming that non-numeric yogurt production values are limited to valid USDA suppression codes.
-----------------------------------------------
-- 🔗 QA 5: Checking production State_ANSI codes against the state lookup reference table.

SELECT
    'cheese_production' AS table_name,
    cp.State_ANSI AS unmatched_state_ansi
FROM cheese_production AS cp
LEFT JOIN state_lookup AS sl
    ON cp.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL

UNION ALL

SELECT
    'coffee_production',
    cp.State_ANSI
FROM coffee_production AS cp
LEFT JOIN state_lookup AS sl
    ON cp.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL

UNION ALL

SELECT
    'egg_production',
    ep.State_ANSI
FROM egg_production AS ep
LEFT JOIN state_lookup AS sl
    ON ep.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL

UNION ALL

SELECT
    'honey_production',
    hp.State_ANSI
FROM honey_production AS hp
LEFT JOIN state_lookup AS sl
    ON hp.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL

UNION ALL

SELECT
    'milk_production',
    mp.State_ANSI
FROM milk_production AS mp
LEFT JOIN state_lookup AS sl
    ON mp.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL

UNION ALL

SELECT
    'yogurt_production',
    yp.State_ANSI
FROM yogurt_production AS yp
LEFT JOIN state_lookup AS sl
    ON yp.State_ANSI = sl.State_ANSI
WHERE sl.State_ANSI IS NULL;

-- ✅ QA 5: Confirming that all production State_ANSI codes match the state lookup reference table.
-- ✅ QA COMPLETE: Confirming that row counts, NULLs, exact duplicates,
-- USDA suppression codes, and State_ANSI reference integrity have been validated.