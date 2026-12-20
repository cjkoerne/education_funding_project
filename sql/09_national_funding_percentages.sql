/*Project: K-12 Education Funding Analysis
    Purpose: Compare funding sources across states*/

SELECT
    s.state_name,

    ROUND(
        SUM(NULLIF(f."TFEDREV", '')::NUMERIC) /
        NULLIF(SUM(NULLIF(f."TOTALREV", '')::NUMERIC), 0) * 100,
        2
    ) AS federal_percentage,

    ROUND(
        SUM(NULLIF(f."TSTREV", '')::NUMERIC) /
        NULLIF(SUM(NULLIF(f."TOTALREV", '')::NUMERIC), 0) * 100,
        2
    ) AS state_percentage,

    ROUND(
        SUM(NULLIF(f."TLOCREV", '')::NUMERIC) /
        NULLIF(SUM(NULLIF(f."TOTALREV", '')::NUMERIC), 0) * 100,
        2
    ) AS local_percentage

FROM raw_data.census_school_finance f

INNER JOIN analysis.state_lookup s
    ON f."FIPST" = s.fipst

WHERE f."UNIT_TYPE" = '5'
  AND f."SCHLEV" IN ('01', '02', '03')

GROUP BY s.state_name

ORDER BY s.state_name;