-- ============================================================
-- USDA Agricultural Production SQL Project
-- 03_data_cleaning.sql
--
-- Standardising production Value fields after CSV ingestion
-- while preserving legitimate USDA non-numeric codes.
-- ============================================================


-- Removing embedded commas from numeric cheese production values.
UPDATE cheese_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Removing embedded commas from numeric coffee production values.
UPDATE coffee_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Removing embedded commas from numeric egg production values.
UPDATE egg_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Removing embedded commas from numeric honey production values.
UPDATE honey_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Removing embedded commas from numeric milk production values.
UPDATE milk_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Removing embedded commas from numeric yogurt production values.
UPDATE yogurt_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';


-- Verifying Value storage types after cleaning.
SELECT
    'cheese_production' AS table_name,
    typeof(Value) AS value_type,
    COUNT(*) AS type_count
FROM cheese_production
GROUP BY typeof(Value)

UNION ALL

SELECT
    'coffee_production',
    typeof(Value),
    COUNT(*)
FROM coffee_production
GROUP BY typeof(Value)

UNION ALL

SELECT
    'egg_production',
    typeof(Value),
    COUNT(*)
FROM egg_production
GROUP BY typeof(Value)

UNION ALL

SELECT
    'honey_production',
    typeof(Value),
    COUNT(*)
FROM honey_production
GROUP BY typeof(Value)

UNION ALL

SELECT
    'milk_production',
    typeof(Value),
    COUNT(*)
FROM milk_production
GROUP BY typeof(Value)

UNION ALL

SELECT
    'yogurt_production',
    typeof(Value),
    COUNT(*)
FROM yogurt_production
GROUP BY typeof(Value);