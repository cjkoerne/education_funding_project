# Data Sources and Files

This folder contains the datasets used in the U.S. K-12 Education Funding Analysis project.

## 1. U.S. Census Bureau School Finance Data (2024)

**Source:** U.S. Census Bureau, Public Elementary-Secondary School System Finances.

Contains school-system-level information, including:

- Total revenue
- Federal revenue
- State revenue
- Local revenue
- Student membership
- School-system classifications

Financial values are reported in thousands of dollars.

## 2. Official State-Level Census Summary (2024)

The official Census summary workbook was used to create a 50-state benchmark table for comparing total, federal, state, and local public school revenue.

This benchmark supports the national Tableau dashboard.

## 3. Supplementary Spending Per Student Dataset

A supplementary dataset containing state-level spending per student and expenditure categories.

The original source and reporting methodology are still being verified. It is not treated as directly comparable to Census revenue data until those definitions are confirmed.

## Data Preparation

- Raw Census data was imported into PostgreSQL as text to preserve the original values.
- State FIPS codes were used to connect school-system records to the state lookup table.
- Financial values were converted to numeric values for calculations.
- The official state summary was imported separately for state-level comparisons.

## Important Limitations

School-system-level records are not automatically additive to official state-level totals. Different reporting entities and Census aggregation methods must be considered.

The supplementary spending dataset also requires source and methodology verification before direct comparisons are made.
