# Data Sources and Files

This folder contains the datasets used in the U.S. K-12 Education Funding Analysis project.

## 1. Raw Census Data

**File:** `elsec24.csv`

This file contains raw school-system-level financial data from the U.S. Census Bureau's Fiscal Year 2024 Public Elementary-Secondary Education Finance data collection.

The dataset includes information on:
- Total revenue
- Federal, state, and local revenue
- Total expenditures
- Student membership
- School-system classifications

Financial values are reported in thousands of dollars.

## 2. Processed State-Level Data

**File:** `census_state_benchmark_2024.csv`

This file contains state-level summary figures used for national comparisons and the Tableau dashboard. It includes total revenue and revenue by funding source for each state.

## Data Notes

The raw school-system dataset and the state-level benchmark serve different purposes. The raw data supports detailed school-system analysis, while the benchmark supports consistent state-level comparisons.


## Data Preparation

- Raw Census data was imported into PostgreSQL as text to preserve the original values.
- State FIPS codes were used to connect school-system records to the state lookup table.
- Financial values were converted to numeric values for calculations.
- The official state summary was imported separately for state-level comparisons.

## Important Limitations

School-system-level records are not automatically additive to official state-level totals. Different reporting entities and Census aggregation methods must be considered.

The supplementary spending dataset also requires source and methodology verification before direct comparisons are made.
