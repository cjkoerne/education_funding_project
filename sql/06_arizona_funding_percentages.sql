/*Project: K-12 Education Funding Analysis
    Purpose: Calculate funding-source percentages by Arizona districts
    FIPS: 04 = Arizona*/

SELECT
    "NAME",
    "FIPST",

    ROUND(
        NULLIF("TFEDREV", '')::NUMERIC /
        NULLIF("TOTALREV", '')::NUMERIC * 100, 2
    ) AS federal_percentage,

    ROUND(
        NULLIF("TSTREV", '')::NUMERIC /
        NULLIF("TOTALREV", '')::NUMERIC * 100, 2
    ) AS state_percentage,

    ROUND(
        NULLIF("TLOCREV", '')::NUMERIC /
        NULLIF("TOTALREV", '')::NUMERIC * 100, 2
    ) AS local_percentage

FROM raw_data.census_school_finance

WHERE "FIPST" = '04'
  AND "UNIT_TYPE" = '5'
  AND "SCHLEV" IN ('01', '02', '03')
  AND NULLIF("TOTALREV", '')::NUMERIC > 0

ORDER BY federal_percentage DESC;