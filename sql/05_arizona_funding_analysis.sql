/*Project: Education Funding Analysis
  Purpose: Analyze Arizona school district revenue and enrollment
  Source: U.S. Census Bureau Public School Finance Data
  Reporting year: 2024 */

-- 1. Count school systems by educational level
SELECT
    "SCHLEV",
    COUNT(*) AS number_of_districts,
    SUM(NULLIF("V33", '')::NUMERIC) AS total_students,
    SUM(NULLIF("TOTALREV", '')::NUMERIC) AS total_revenue
FROM raw_data.census_school_finance
WHERE "FIPST" = '04'
  AND "UNIT_TYPE" = '5'
  AND "SCHLEV" IN ('01', '02', '03')
GROUP BY "SCHLEV"
ORDER BY "SCHLEV";

-- 2. Calculate revenue per student by educational level
SELECT
    "SCHLEV",
    COUNT(*) AS number_of_districts,
    SUM(NULLIF("V33", '')::NUMERIC) AS total_students,
    SUM(NULLIF("TOTALREV", '')::NUMERIC) AS total_revenue_thousands,
    ROUND(
        SUM(NULLIF("TOTALREV", '')::NUMERIC) * 1000 /
        NULLIF(SUM(NULLIF("V33", '')::NUMERIC), 0),
        2
    ) AS revenue_per_student
FROM raw_data.census_school_finance
WHERE "FIPST" = '04'
  AND "UNIT_TYPE" = '5'
  AND "SCHLEV" IN ('01', '02', '03')
GROUP BY "SCHLEV"
ORDER BY "SCHLEV";