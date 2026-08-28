-- Question 1) Find the total milk production for the year 2023.

SELECT Year, SUM(Value) AS Total_Milk_Production
FROM milk_production 
WHERE Year = 2023;

-- Question 2)Show coffee production data for the year 2015. 
-- What is the total value?

SELECT Year, SUM(Value) AS coffee_Total_Production
FROM coffee_production 
WHERE Year = 2015;

--Question 3) Find the average honey production for the year 2022.


SELECT Year, AVG(Value) AS Honey_Mean_Production
FROM honey_production 
WHERE Year = 2022;

--Question 4) Get the state names with their corresponding ANSI codes from the state_lookup table. What number is Iowa?

SELECT 
	State, State_ANSI
FROM state_lookup
GROUP BY State;

-- Question 5) Find the highest yogurt production value for the year 2022.

SELECT DISTINCT milk_production.State_ANSI 
FROM honey_production
JOIN milk_production
    ON honey_production.State_ANSI = milk_production.State_ANSI
WHERE milk_production."Year" = 2022 AND honey_production."Year" = 2022

-- Find the total yogurt production for states that also produced cheese in 2022.

-- Summing yogurt production for states that are producing cheese in 2022.
SELECT SUM(Value) AS total_yogurt_production
FROM yogurt_production
WHERE Year = 2022
  AND State_ANSI IN (
      SELECT State_ANSI
      FROM cheese_production
      WHERE Year = 2022
  );

---------------------------------------------------------------
-- 1) Can you find out the total milk production for 2023? Your manager wants this information for the yearly report. What is the total milk production for 2023?

SELECT Year, SUM(Value) AS Total_Milk_Production
FROM milk_production 
WHERE Year = 2023;

-- 2) Which states had cheese production greater than 100 million in April 2023? The Cheese Department wants to focus their marketing efforts there. How many states are there?
SELECT State_ANSI AS State_ANSI, SUM(Value) AS Total_Cheese_Production
FROM cheese_production 
WHERE Year = 2023 AND Period = 'APR'
GROUP BY State_ANSI 
HAVING Total_Cheese_Production > 100000000;

-- Inspecting qualifying April 2023 cheese records with their stored State_ANSI values.
SELECT
    rowid,
    State_ANSI,
    quote(State_ANSI) AS stored_state_ansi,
    typeof(State_ANSI) AS state_ansi_type,
    Value
FROM cheese_production
WHERE Year = 2023
  AND Period = 'APR'
  AND Value > 100000000;

-- Checking for missing or blank State_ANSI values.
SELECT *
FROM cheese_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = '';

-- Inspecting blank State_ANSI records by reporting period.
SELECT
    Year,
    Period,
    Geo_Level,
    Commodity_ID,
    Domain,
    Value
FROM cheese_production
WHERE State_ANSI IS NULL
   OR TRIM(CAST(State_ANSI AS TEXT)) = ''
ORDER BY Year, Period;

-- 🔎 Counting blank State_ANSI records within each reporting period.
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

-- 🔎 Identifying candidate State_ANSI codes for the blank April 2023 cheese record.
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

-- Applying the validated April 2023 State_ANSI inference before counting qualifying states.
SELECT
    CASE
        WHEN TRIM(CAST(State_ANSI AS TEXT)) = '' THEN 6
        ELSE State_ANSI
    END AS State_ANSI,
    SUM(Value) AS Total_Cheese_Production
FROM cheese_production
WHERE Year = 2023
  AND Period = 'APR'
GROUP BY
    CASE
        WHEN TRIM(CAST(State_ANSI AS TEXT)) = '' THEN 6
        ELSE State_ANSI
    END
HAVING SUM(Value) > 100000000;

-------------------------------

-- 3) Your manager wants to know how coffee production has changed over the years. What is the total value of coffee production for 2011?


SELECT Year, SUM(Value) AS coffee_Total_Production
FROM coffee_production 
WHERE Year = 2011;

--- 4) Question 4) There's a meeting with the Honey Council next week. Find the average honey production for 2022 so you're prepared.

SELECT Year, AVG(Value) AS Honey_Mean_Production
FROM honey_production 
WHERE Year = 2022;

-- 5) The State Relations team wants a list of all states names with their corresponding ANSI codes. Can you generate that list? What is the State_ANSI code for Florida?
SELECT 
	State, State_ANSI
FROM state_lookup
GROUP BY State;

-- Question 6) For a cross-commodity report, can you list all states with their cheese production values, even if they didn't produce any cheese in April of 2023? What is the total for NEW JERSEY?
SELECT sl.State,
	COALESCE(cp.value,0) AS cheese_production
FROM state_lookup sl
LEFT JOIN cheese_production cp
	ON sl.State_ANSI = cp.State_ANSI 
	AND cp.Year = 2023
	AND cp.Period = 'APR'
-- 7) Can you find the total yogurt production for states in the year 2022 which also have cheese production data from 2023? This will help the Dairy Division in their planning.
	SELECT SUM(Value)
	FROM yogurt_production
	WHERE Year = 2022
		AND yogurt_production.State_ANSI IN (
		SELECT cheese_production.State_ANSI
		FROM cheese_production
		WHERE Year = 2023
		);
-- 8) List all states from state_lookup that are missing from milk_production in 2023. How many states are there?
SELECT COUNT(state_lookup.State_ANSI)
FROM state_lookup
WHERE state_lookup.State_ANSI NOT IN(
	SELECT milk_production.State_ANSI
		FROM milk_production
		WHERE Year = 2023
		);

-- 9) List all states with their cheese production values, including states that didn't produce any cheese in April 2023. Did Delaware produce any cheese in April 2023?
SELECT
    sl.State,
    COALESCE(cp.Value, 0) AS cheese_production
FROM state_lookup AS sl
LEFT JOIN cheese_production AS cp
    ON sl.State_ANSI = cp.State_ANSI
    AND cp.Year = 2023
    AND cp.Period = 'APR';

-- 10)Find the average coffee production for all years where the honey production exceeded 1 million.
SELECT AVG(Value) AS coffee_Mean_Production
FROM coffee_production 
WHERE coffee_Production."Year"  IN (
	SELECT honey_production.Year
	FROM honey_production
	GROUP BY Year 
	HAVING SUM(Value)>1000000);