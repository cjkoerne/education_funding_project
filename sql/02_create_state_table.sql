/*  Project: Education Funding Analysis
    Purpose: Create a lookup table for U.S. states, so it
    does not need to be written in each query*/

CREATE TABLE IF NOT EXISTS analysis.state_lookup (
    fipst CHAR(2) PRIMARY KEY, --two digit state FIPS code and prevents duplicate
    state_name VARCHAR(50) NOT NULL, --stores the state's full name
    abbreviation CHAR(2) NOT NULL --stores the two letter abbreviation for the state
);