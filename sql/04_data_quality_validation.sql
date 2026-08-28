-- ============================================================
-- USDA Agricultural Production SQL Project
-- 04_data_quality_validation.sql
--
-- Validating row counts, missing values, exact duplicates,
-- USDA suppression codes, and State_ANSI reference integrity
-- before completing analytical queries.
-- ============================================================


-- ============================================================
-- QA 1: ROW COUNT BASELINE
-- ============================================================

-- Counting records across all imported tables.
SELECT
    'cheese_production' AS table_name,
    COUNT(*) AS total_rows
FROM cheese_production

UNION ALL

SELECT
    'coffee_production',
    COUNT(*)
FROM coffee_production

UNION ALL

SELECT
    'egg_production',
    COUNT(*)
FROM egg_production

UNION ALL

SELECT
    'honey_production',
    COUNT(*)
FROM honey_production

UNION ALL

SELECT
    'milk_production',
    COUNT(*)
FROM milk_production

UNION ALL

SELECT
    'state_lookup',
    COUNT(*)
FROM state_lookup

UNION ALL

SELECT
    'yogurt_production',
    COUNT(*)
FROM yogurt_production;


/*
Expected row-count baseline:

cheese_production   7488
coffee_production     71
egg_production      6327
honey_production    1559
milk_production    37638
state_lookup          50
yogurt_production    149
*/


-- ============================================================
-- QA 2: SQL NULL PROFILING
-- ============================================================

-- Counting SQL NULL values across cheese production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM cheese_production;


-- Counting SQL NULL values across coffee production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM coffee_production;


-- Counting SQL NULL values across egg production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM egg_production;


-- Counting SQL NULL values across honey production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM honey_production;


-- Counting SQL NULL values across milk production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM milk_production;


-- Counting SQL NULL values across state lookup columns.
SELECT
    COUNT(*) - COUNT(State) AS state_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls
FROM state_lookup;


-- Counting SQL NULL values across yogurt production columns.
SELECT
    COUNT(*) - COUNT(Year) AS year_nulls,
    COUNT(*) - COUNT(Period) AS period_nulls,
    COUNT(*) - COUNT(Geo_Level) AS geo_level_nulls,
    COUNT(*) - COUNT(State_ANSI) AS state_ansi_nulls,
    COUNT(*) - COUNT(Commodity_ID) AS commodity_id_nulls,
    COUNT(*) - COUNT(Domain) AS domain_nulls,
    COUNT(*) - COUNT(Value) AS value_nulls
FROM yogurt_production;


-- ============================================================
-- QA 2B: BLANK State_ANSI PROFILING
-- ============================================================

-- Checking for State_ANSI values stored as NULLs or blank strings.
SELECT
    'cheese_production' AS table_name,
    COUNT(*) AS missing_state_ansi
FROM cheese_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''

UNION ALL

SELECT
    'coffee_production',
    COUNT(*)
FROM coffee_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''

UNION ALL

SELECT
    'egg_production',
    COUNT(*)
FROM egg_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''

UNION ALL

SELECT
    'honey_production',
    COUNT(*)
FROM honey_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''

UNION ALL

SELECT
    'milk_production',
    COUNT(*)
FROM milk_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''

UNION ALL

SELECT
    'yogurt_production',
    COUNT(*)
FROM yogurt_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = '';


-- Inspecting the distribution of missing cheese State_ANSI records.
SELECT
    Year,
    Period,
    COUNT(*) AS blank_state_ansi_rows
FROM cheese_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''
GROUP BY
    Year,
    Period
ORDER BY
    Year,
    Period;


/*
Finding:
453 cheese production records contain a blank State_ANSI.

Each affected Year/Period reporting slice contains exactly one
blank State_ANSI record.

This issue was not detected by the original SQL NULL checks
because SQLite stores '' as text rather than NULL.
*/


-- ============================================================
-- QA 3: EXACT DUPLICATE CHECKS
-- ============================================================

-- Checking cheese production for exact duplicate records.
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


-- Checking coffee production for exact duplicate records.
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


-- Checking egg production for exact duplicate records.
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


-- Checking honey production for exact duplicate records.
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


-- Checking milk production for exact duplicate records.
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


-- Checking state lookup for exact duplicate records.
SELECT
    State,
    State_ANSI,
    COUNT(*) AS duplicate_count
FROM state_lookup
GROUP BY
    State,
    State_ANSI
HAVING COUNT(*) > 1;


-- Checking yogurt production for exact duplicate records.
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


-- ============================================================
-- QA 4: USDA SUPPRESSION CODES
-- ============================================================

-- Profiling yogurt production Value storage types.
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


/*
Finding:
147 yogurt production values are stored as integers.

2 values contain the USDA suppression code '(D)', indicating
that the values were withheld to avoid disclosure of data for
individual operations.

These values are retained rather than treated as zero.
*/


-- ============================================================
-- QA 5: STATE LOOKUP UNIQUENESS
-- ============================================================

-- Checking that each State_ANSI maps to only one state.
SELECT
    State_ANSI,
    COUNT(*) AS occurrences
FROM state_lookup
GROUP BY State_ANSI
HAVING COUNT(*) > 1;


-- Checking that each state appears only once.
SELECT
    State,
    COUNT(*) AS occurrences
FROM state_lookup
GROUP BY State
HAVING COUNT(*) > 1;


-- ============================================================
-- QA 6: State_ANSI REFERENCE INTEGRITY
-- ============================================================

-- Checking non-blank production State_ANSI codes against the reference table.
SELECT
    'cheese_production' AS table_name,
    cp.State_ANSI AS unmatched_state_ansi
FROM cheese_production AS cp
LEFT JOIN state_lookup AS sl
    ON cp.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(cp.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL

UNION ALL

SELECT
    'coffee_production',
    cp.State_ANSI
FROM coffee_production AS cp
LEFT JOIN state_lookup AS sl
    ON cp.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(cp.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL

UNION ALL

SELECT
    'egg_production',
    ep.State_ANSI
FROM egg_production AS ep
LEFT JOIN state_lookup AS sl
    ON ep.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(ep.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL

UNION ALL

SELECT
    'honey_production',
    hp.State_ANSI
FROM honey_production AS hp
LEFT JOIN state_lookup AS sl
    ON hp.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(hp.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL

UNION ALL

SELECT
    'milk_production',
    mp.State_ANSI
FROM milk_production AS mp
LEFT JOIN state_lookup AS sl
    ON mp.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(mp.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL

UNION ALL

SELECT
    'yogurt_production',
    yp.State_ANSI
FROM yogurt_production AS yp
LEFT JOIN state_lookup AS sl
    ON yp.State_ANSI = sl.State_ANSI
WHERE TRIM(CAST(yp.State_ANSI AS TEXT)) <> ''
  AND sl.State_ANSI IS NULL;


/*
QA summary:

- Row counts are reconciled against the post-import baseline.
- No SQL NULL values are present in the validated columns.
- Blank-string profiling identifies missing State_ANSI values
  that SQL NULL checks alone do not detect.
- No exact duplicate records are present.
- Yogurt suppression values are identified and retained.
- State lookup keys are unique.
- All populated production State_ANSI codes correspond to valid
  codes in the state lookup reference table.
*/