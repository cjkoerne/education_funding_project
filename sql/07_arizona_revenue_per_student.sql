/*Project: K-12 Education Funding Analysis
    Purpose: Calculate revenue per student by Arizona school district */

SELECT
    "NAME",
    "SCHLEV",
    NULLIF("V33", '')::NUMERIC AS student_membership,

    ROUND(
        NULLIF("TOTALREV", '')::NUMERIC * 1000 /
        NULLIF("V33", '')::NUMERIC,
        2
    ) AS revenue_per_student

FROM raw_data.census_school_finance

WHERE "FIPST" = '04'
  AND "UNIT_TYPE" = '5'
  AND "SCHLEV" IN ('01', '02', '03')
  AND NULLIF("V33", '')::NUMERIC > 0

ORDER BY revenue_per_student DESC;