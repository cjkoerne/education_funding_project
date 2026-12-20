## U.S. K-12 Education Funding Analysis

**Project Overview:**

This project analyzes public K-12 education funding across the United States in 2024 using publicly available school finance data.

The goal is to examine how education revenue varies across states, how funding is distributed between federal, state, and local sources, and how enrollment and school-system characteristics relate to funding patterns.

**Research Questions:**

1. How does public school revenue vary across U.S. states?
2. What percentage of school revenue comes from federal, state, and local sources?
3. How does revenue per student vary across school systems?
4. Do funding patterns differ between elementary, secondary, and unified school systems?

**Tools and Technologies**

- PostgreSQL — data storage, cleaning, joins, and analysis
- SQL — data exploration and financial calculations
- Tableau — planned data visualization
- GitHub — project documentation and version control
  
## Data Sources:

U.S. Census Bureau Public School Finance Data

**School-system-level financial data, including:**
- Total revenue
- Federal revenue
- State revenue
- Local revenue
- Student membership
- School-system classifications

**State-Level Spending Per Student Dataset:**

A supplementary dataset containing state-level spending per student and expenditure categories. Its original source and reporting methodology will be documented before making direct comparisons.

## Database Structure:

**The PostgreSQL database is organized into two schemas:**

- 'raw_data' — original imported datasets
- 'analysis' — lookup tables, cleaned data, and analytical views

## Methodology:

The analysis uses SQL queries to explore school-system characteristics, enrollment, and revenue sources.

Financial values from the Census dataset are reported in thousands of dollars and are converted to dollars when calculating revenue per student.

School-system types and educational levels are examined separately to avoid treating different types of reporting agencies as directly comparable.

Revenue per student is distinguished from expenditure per student.

**Repository Structure:**

education_funding_project/
├── data/
├── sql/
├── tableau/
├── documentation/
└── README.md

## Project Status:

In progress. The next phase will expand the analysis across all 50 states and develop interactive Tableau visualizations.
