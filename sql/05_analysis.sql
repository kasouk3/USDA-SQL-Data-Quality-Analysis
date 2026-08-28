-- ============================================================
-- USDA Agricultural Production SQL Project
-- 05_analysis.sql
--
-- Answering analytical questions across USDA agricultural
-- production datasets after schema repair, cleaning, and QA.
-- ============================================================
SELECT COUNT(*)
FROM cheese_production;

-- ============================================================
-- QUESTION 1: MILK PRODUCTION
-- ============================================================

-- Calculating total milk production for 2023.
SELECT
    Year,
    SUM(Value) AS total_milk_production
FROM milk_production
WHERE Year = 2023
GROUP BY Year;


-- ============================================================
-- QUESTION 2: CHEESE PRODUCTION
-- ============================================================

-- Identifying states with more than 100 million in cheese
-- production during April 2023.
--
-- QA identified one blank State_ANSI within every affected
-- Year/Period reporting slice, including April 2023.

-- Identifying candidate State_ANSI codes for the blank
-- April 2023 cheese production record.
SELECT
    cp.State_ANSI,
    sl.State,
    COUNT(DISTINCT cp.Period) AS other_periods_present
FROM cheese_production AS cp
JOIN state_lookup AS sl
    ON cp.State_ANSI = sl.State_ANSI
WHERE cp.Year = 2023
  AND cp.Period <> 'APR'
  AND TRIM(CAST(cp.State_ANSI AS TEXT)) <> ''
  AND cp.State_ANSI NOT IN (
      SELECT State_ANSI
      FROM cheese_production
      WHERE Year = 2023
        AND Period = 'APR'
        AND TRIM(CAST(State_ANSI AS TEXT)) <> ''
  )
GROUP BY
    cp.State_ANSI,
    sl.State
ORDER BY other_periods_present DESC;


/*
Finding:
State_ANSI 6 (California) is the only state absent from the
April 2023 reporting slice while appearing in the other
2023 reporting periods.

The missing April State_ANSI is therefore inferred as 6 for
this specific analytical query rather than permanently
overwriting the source data.
*/


-- Applying the validated State_ANSI inference before
-- aggregating April 2023 cheese production.
SELECT
    CASE
        WHEN TRIM(CAST(State_ANSI AS TEXT)) = '' THEN 6
        ELSE State_ANSI
    END AS state_ansi,
    SUM(Value) AS total_cheese_production
FROM cheese_production
WHERE Year = 2023
  AND Period = 'APR'
GROUP BY
    CASE
        WHEN TRIM(CAST(State_ANSI AS TEXT)) = '' THEN 6
        ELSE State_ANSI
    END
HAVING SUM(Value) > 100000000
ORDER BY total_cheese_production DESC;


-- ============================================================
-- QUESTION 3: COFFEE PRODUCTION
-- ============================================================

-- Calculating total coffee production for 2011.
SELECT
    Year,
    SUM(Value) AS total_coffee_production
FROM coffee_production
WHERE Year = 2011
GROUP BY Year;


-- ============================================================
-- QUESTION 4: HONEY PRODUCTION
-- ============================================================

-- Calculating average honey production for 2022.
SELECT
    Year,
    AVG(Value) AS average_honey_production
FROM honey_production
WHERE Year = 2022
GROUP BY Year;


-- ============================================================
-- QUESTION 5: STATE LOOKUP
-- ============================================================

-- Listing state names with their corresponding ANSI codes.
SELECT
    State,
    State_ANSI
FROM state_lookup
ORDER BY State;


-- ============================================================
-- QUESTION 6: APRIL 2023 CHEESE BY STATE
-- ============================================================

-- Returning every state with its total April 2023 cheese
-- production while retaining states with no reported production.
SELECT
    sl.State,
    COALESCE(SUM(cp.Value), 0) AS cheese_production
FROM state_lookup AS sl
LEFT JOIN cheese_production AS cp
    ON sl.State_ANSI = cp.State_ANSI
    AND cp.Year = 2023
    AND cp.Period = 'APR'
GROUP BY
    sl.State,
    sl.State_ANSI
ORDER BY sl.State;


-- ============================================================
-- QUESTION 7: YOGURT AND CHEESE PRODUCTION
-- ============================================================

-- Calculating 2022 yogurt production for states that also
-- contain cheese production data in 2023.
SELECT
    SUM(yp.Value) AS total_yogurt_production
FROM yogurt_production AS yp
WHERE yp.Year = 2022
  AND yp.State_ANSI IN (
      SELECT DISTINCT cp.State_ANSI
      FROM cheese_production AS cp
      WHERE cp.Year = 2023
        AND TRIM(CAST(cp.State_ANSI AS TEXT)) <> ''
  );


-- ============================================================
-- QUESTION 8: STATES MISSING FROM MILK PRODUCTION
-- ============================================================

-- Listing states that do not appear in 2023 milk production
-- and displaying the total number of missing states.
SELECT
    sl.State,
    sl.State_ANSI,
    COUNT(*) OVER () AS total_missing_states
FROM state_lookup AS sl
WHERE NOT EXISTS (
    SELECT 1
    FROM milk_production AS mp
    WHERE mp.State_ANSI = sl.State_ANSI
      AND mp.Year = 2023
)
ORDER BY sl.State;


-- ============================================================
-- QUESTION 9: DELAWARE CHEESE PRODUCTION
-- ============================================================

-- Returning every state with April 2023 cheese production,
-- including states with no matching production record.
SELECT
    sl.State,
    COALESCE(SUM(cp.Value), 0) AS cheese_production
FROM state_lookup AS sl
LEFT JOIN cheese_production AS cp
    ON sl.State_ANSI = cp.State_ANSI
    AND cp.Year = 2023
    AND cp.Period = 'APR'
GROUP BY
    sl.State,
    sl.State_ANSI
ORDER BY sl.State;


-- ============================================================
-- QUESTION 10: COFFEE PRODUCTION BY HONEY-PRODUCING YEARS
-- ============================================================

-- Calculating average coffee production for years where total
-- annual honey production exceeds one million.
SELECT
    AVG(cp.Value) AS average_coffee_production
FROM coffee_production AS cp
WHERE cp.Year IN (
    SELECT hp.Year
    FROM honey_production AS hp
    GROUP BY hp.Year
    HAVING SUM(hp.Value) > 1000000
);