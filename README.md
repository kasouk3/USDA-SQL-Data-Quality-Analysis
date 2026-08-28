# USDA Agricultural Production SQL Project

## Project Overview

This project analyses USDA agricultural production data using SQLite and SQL.

It began as a SQL course project but developed into a broader data engineering and data quality exercise after several issues appeared during CSV ingestion, including malformed column identifiers, inconsistent table schemas, numeric values stored as text, USDA suppression codes, and missing state identifiers.

The final workflow covers database setup, schema repair, data cleaning, data quality validation, reference-data checks, and analytical querying.

The project was completed using SQLite and DBeaver, with the final SQL workflow organised into reproducible scripts.

---

## Objectives

The main objectives were to:

- Build a relational SQLite database from multiple USDA production datasets.
- Identify and repair schema and CSV import issues.
- Standardise production values for numerical analysis.
- Validate row counts, missing values, duplicates, and reference-data integrity.
- Investigate USDA suppression codes without incorrectly treating them as zero.
- Identify missing State ANSI values that were not captured by standard NULL checks.
- Use joins, subqueries, aggregation, filtering, and conditional logic to answer analytical questions.
- Document the workflow in a reproducible GitHub project.

---

## Dataset

The project uses seven USDA CSV datasets:

- `cheese_production.csv`
- `coffee_production.csv`
- `egg_production.csv`
- `honey_production.csv`
- `milk_production.csv`
- `state_lookup.csv`
- `yogurt_production.csv`

The production datasets contain combinations of:

- Year
- Reporting period
- Geographic level
- State ANSI code
- Commodity ID
- Domain
- Production value

The exact schema varies by commodity. For example, the honey dataset contains five columns and does not contain `Period` or `Domain`.

The `state_lookup` table acts as the reference table connecting State ANSI codes to state names.

---

## Tools

- SQL
- SQLite
- DBeaver
- Git
- GitHub
- macOS Terminal

---

## Project Workflow

The project is organised into five SQL stages:

1. `01_schema_setup.sql`  
   Defines the intended SQLite table structures.

2. `02_schema_repairs.sql`  
   Documents schema repair work performed after CSV ingestion introduced malformed identifiers and mapping problems.

3. `03_data_cleaning.sql`  
   Standardises production values by removing embedded commas from numeric values while preserving valid non-numeric USDA codes.

4. `04_data_quality_validation.sql`  
   Validates row counts, NULLs, blank values, duplicates, suppression codes, lookup-table uniqueness, and State ANSI integrity.

5. `05_analysis.sql`  
   Uses the validated datasets to answer cross-table and commodity-level analytical questions.

---

## Data Model

The database contains one state reference table and six production tables.

`state_lookup` acts as the central reference table, while each production table contains `State_ANSI` as a logical reference key.

The intended logical structure is:

```text
                       state_lookup
                       State_ANSI
                           |
        ---------------------------------------------
        |        |        |        |        |       |
      cheese   coffee    egg     honey     milk   yogurt
        |        |        |        |        |       |
   State_ANSI State_ANSI State_ANSI State_ANSI State_ANSI State_ANSI
```

Each production table has a logical many-to-one relationship with `state_lookup`.

Direct relationships were not created between the production tables because they operate at different reporting grains. Depending on the dataset, grain may vary by:

- Year
- Period
- State
- Commodity
- Domain

Joining production tables directly on `State_ANSI` alone could therefore create duplicated or misleading results.

Foreign-key constraints were not physically enforced in SQLite during the project. Instead, referential integrity was validated through SQL quality checks against the `state_lookup` table.

A DBeaver schema view was also used to inspect the physical structure of the seven tables.

![USDA data model](assets/data_model.png)

---

## Data Issues Identified

### Hidden Characters in Column Names

Several imported tables contained leading non-breaking spaces within column identifiers.

Schema inspection using:

```sql
SELECT
    cid,
    quote(name) AS exact_name,
    length(name) AS name_length,
    hex(name) AS raw_name
FROM pragma_table_info('cheese_production');
```

showed that column names contained unexpected hexadecimal values.

Affected tables were either rebuilt or migrated into clean replacement tables with correctly defined column names.

---

### Incorrect CSV Mapping

Some CSV imports did not align correctly with the target SQLite schema.

The affected tables were recreated and reimported through DBeaver using explicit source-to-target column mappings.

Different repair strategies were used depending on whether a table already contained valid imported data.

For populated tables, records were migrated into a clean replacement schema before the original table was removed.

For empty or incorrectly mapped tables, the table was recreated and the CSV was reimported.

---

### Production Values Stored as Text

Production values containing commas, such as:

```text
208,807,000
```

were initially stored as text.

Numeric values were standardised using logic such as:

```sql
UPDATE cheese_production
SET Value = REPLACE(Value, ',', '')
WHERE typeof(Value) = 'text'
  AND Value LIKE '%,%';
```

The same approach was applied to the relevant production tables.

SQLite then applied the column's integer affinity where appropriate.

---

## Data Quality Validation

### Row-Count Reconciliation

The final imported row counts were:

| Table | Rows |
|---|---:|
| cheese_production | 7,488 |
| coffee_production | 71 |
| egg_production | 6,327 |
| honey_production | 1,559 |
| milk_production | 37,638 |
| state_lookup | 50 |
| yogurt_production | 149 |

These counts were used as control totals during schema repair and validation.

---

### NULL and Blank-Value Validation

Initial SQL NULL profiling found no NULL values in the validated columns.

However, later analysis identified missing `State_ANSI` values in `cheese_production`.

These records were stored as blank strings:

```text
''
```

rather than SQL `NULL`.

The validation process was therefore expanded to check both:

```sql
State_ANSI IS NULL
OR TRIM(CAST(State_ANSI AS TEXT)) = ''
```

This identified **453 cheese production records with blank State ANSI values**.

Each affected Year/Period reporting slice contained exactly one blank State ANSI record.

This demonstrated an important distinction between SQL NULL validation and broader missing-value validation.

---

### Exact Duplicates

Exact duplicate checks were performed at the full row grain of each table.

No exact duplicate records were identified.

---

### USDA Suppression Codes

Yogurt production contained:

- 147 integer production values
- 2 text values containing `(D)`

`(D)` represents a USDA/NASS suppressed value that has been withheld to prevent disclosure of information relating to individual operations.

These values were retained rather than being converted to zero.

---

### State ANSI Reference Integrity

Production State ANSI codes were checked against the `state_lookup` reference table using LEFT JOIN anti-join logic.

All populated State ANSI codes matched valid reference-table entries.

The `state_lookup` table also contained no duplicate State ANSI codes.

---

## Evidence-Based State ANSI Inference

During the April 2023 cheese analysis, one qualifying production record contained a blank `State_ANSI`.

Rather than manually assigning a value, the reporting structure was investigated.

The analysis compared states present in other 2023 reporting periods against the April 2023 reporting slice.

California (`State_ANSI = 6`) was the only state missing from April while appearing in the other 2023 reporting periods.

This provided strong evidence that the blank April record corresponded to California.

The inference was applied only within the relevant analytical query:

```sql
CASE
    WHEN TRIM(CAST(State_ANSI AS TEXT)) = '' THEN 6
    ELSE State_ANSI
END
```

The original source record was not permanently overwritten.

This preserved the source data while allowing the analytical question to be answered using a documented and reproducible rule.

---

## Analysis

The final analysis uses:

- `SUM`
- `AVG`
- `COUNT`
- `GROUP BY`
- `HAVING`
- `CASE`
- `COALESCE`
- `LEFT JOIN`
- `INNER JOIN`
- subqueries
- `IN`
- `NOT EXISTS`
- window functions
- reference-table validation

Example analytical questions include:

- What was total milk production in 2023?
- Which states exceeded 100 million in cheese production during April 2023?
- What was total coffee production in 2011?
- What was average honey production in 2022?
- How do state names map to ANSI codes?
- What was April 2023 cheese production for all states, including those with no reported production?
- What was yogurt production for states also represented in cheese data?
- Which states were absent from milk production in 2023?
- What was average coffee production during years with high honey production?

---

## Key Findings

Selected analytical results include:

- **2023 total milk production:** 91,812,000,000
- **2011 total coffee production:** 7,600,000
- **2022 average honey production:** 3,133,275
- **States exceeding 100 million in April 2023 cheese production:** 2
- **New Jersey April 2023 cheese production:** 4,889,000
- **2022 yogurt production for states represented in 2023 cheese data:** 1,171,095,000
- **States absent from 2023 milk production:** 26
- **Average coffee production for years where annual honey production exceeded one million:** approximately 6,426,667

---

## Limitations

- CSV ingestion was completed through DBeaver rather than through a fully automated ingestion pipeline.
- Some source records contain USDA-suppressed values and therefore cannot be treated as observed numerical production.
- Blank State ANSI values remain in the source cheese dataset.
- The California inference was validated specifically for the April 2023 analytical case and was not applied as a global imputation rule.
- Foreign-key constraints were not physically enforced in SQLite.
- Relationships between the production tables and `state_lookup` are logical and were validated through SQL.
- Production datasets have different reporting grains, so production tables should not be joined directly without considering Year, Period, State, Commodity, and Domain granularity.

---

## Future Improvements

Possible extensions include:

- Automating CSV ingestion using Python or a command-line workflow.
- Adding formal foreign-key constraints where appropriate.
- Building automated data-quality tests.
- Creating a reusable rule for investigating missing State ANSI values across reporting periods.
- Developing a dimensional analytical model around the `state_lookup` reference table.
- Connecting the cleaned SQLite database to a BI tool for visual reporting.
- Extending the analysis to production trends across states and commodities.

---

## Repository Structure

```text
USDA-SQL-Data-Quality-Analysis/
├── README.md
├── .gitignore
├── data/
│   ├── cheese_production.csv
│   ├── coffee_production.csv
│   ├── egg_production.csv
│   ├── honey_production.csv
│   ├── milk_production.csv
│   ├── state_lookup.csv
│   └── yogurt_production.csv
├── sql/
│   ├── 01_schema_setup.sql
│   ├── 02_schema_repairs.sql
│   ├── 03_data_cleaning.sql
│   ├── 04_data_quality_validation.sql
│   └── 05_analysis.sql
├── docs/
└── assets/
    └── data_model.png
```
