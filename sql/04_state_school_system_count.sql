/*  Project: Education Funding Analysis
    Purpose: Count school systems by state and display 
            the state's name, FIPST code and how many school 
            systems there are
    Source: U.S. Census Bureau school finance data*/

SELECT
    s.state_name,
    f."FIPST",
    COUNT(*) AS number_of_school_systems
FROM raw_data.census_school_finance f
INNER JOIN analysis.state_lookup s
    ON f."FIPST" = s.fipst
WHERE f."UNIT_TYPE" IN ('0', '1', '2', '3', '5')
GROUP BY s.state_name, f."FIPST"
ORDER BY s.state_name;