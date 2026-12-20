/* Project: U.S. K-12 Education Funding Analysis
    Purpose: Preliminary state-level funding summary
    Source: U.S. Census Bureau Public School Finance Data */

SELECT
    s.state_name,

    COUNT(*) AS number_of_school_systems,

    SUM(NULLIF(f."V33", '')::NUMERIC) AS total_students,

    SUM(NULLIF(f."TOTALREV", '')::NUMERIC) AS total_revenue_thousands,

    SUM(NULLIF(f."TFEDREV", '')::NUMERIC) AS federal_revenue_thousands,

    SUM(NULLIF(f."TSTREV", '')::NUMERIC) AS state_revenue_thousands,

    SUM(NULLIF(f."TLOCREV", '')::NUMERIC) AS local_revenue_thousands

FROM raw_data.census_school_finance f

INNER JOIN analysis.state_lookup s
    ON f."FIPST" = s.fipst

WHERE f."UNIT_TYPE" = '5'
  AND f."SCHLEV" IN ('01', '02', '03')

GROUP BY s.state_name

ORDER BY s.state_name;