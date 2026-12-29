# U.S. K-12 Education Funding Analysis (2024)

## Project Overview

This project analyzes public K-12 education funding across the United States using 2024 public school finance data from the U.S. Census Bureau.

The goal is to examine how public education revenue varies across states, how funding is distributed between federal, state, and local sources, and how enrollment and school-system characteristics relate to funding patterns.

The project uses PostgreSQL for data storage and SQL analysis, with Tableau for interactive data visualization.

## Research Questions

1. How does public school revenue vary across U.S. states?
2. What percentage of school revenue comes from federal, state, and local sources?
3. How does revenue per student vary across school systems?
4. Do funding patterns differ between elementary, secondary, and unified school systems?

## Tools and Technologies

- **PostgreSQL** — database creation, data storage, joins, and analysis
- **SQL** — data exploration, cleaning, aggregation, and financial calculations
- **Tableau Desktop** — dashboard development and data visualization
- **GitHub** — project documentation and version control

## Data Sources

### U.S. Census Bureau Public School Finance Data (2024)

School-system-level financial data, including:

- Total revenue
- Federal revenue
- State revenue
- Local revenue
- Student membership
- School-system classifications

An official Census state-level summary dataset is also used as a benchmark for state revenue comparisons.

### Supplementary State-Level Spending Per Student Dataset

A supplementary dataset containing state-level spending per student and expenditure categories.

Its original source and reporting methodology must be verified before making direct comparisons with Census revenue figures.

## Database Structure

The PostgreSQL database is organized into two schemas:

- `raw_data` — original imported datasets
- `analysis` — lookup tables, benchmark data, and analytical tables

The database includes state lookup information, Census school finance records, and state-level benchmark revenue data.

## SQL Analysis and Arizona Case Study

In addition to the national analysis, Arizona was selected for a more detailed state-level SQL case study.

Arizona was chosen because I am from Arizona and have familiarity with the state's education system and funding environment. This provided an opportunity to explore the state's funding patterns in greater detail while connecting the national analysis to a state I know.

The Arizona analysis examines:

- Total public school revenue
- Federal, state, and local funding contributions
- Percentage distribution of funding sources
- Revenue per student

The SQL scripts are organized to separate the Arizona case study from the national funding analysis. This allows for a more focused examination of Arizona while also providing a broader comparison of funding patterns across the United States.

## Methodology

SQL queries are used to examine school-system characteristics, enrollment, and revenue sources.

Key methodological considerations include:

- Census financial values are reported in thousands of dollars and converted to dollars when calculating revenue per student.
- `FIPST` is used to match school-system records to state lookup information.
- School-system types and educational levels are examined separately to avoid treating different reporting agencies as directly comparable.
- Revenue per student is distinguished from expenditure per student.
- Official state-level Census summary figures are used as a benchmark rather than assuming that every school-system record can be added together without overlap.

A revenue reconciliation discrepancy was identified in the Nebraska state benchmark. The reported figures have not been artificially adjusted, and this limitation is documented for transparency.

## Tableau Dashboard

### U.S. Public School Funding Analysis (2024)

The completed Tableau dashboard visualizes public education funding across the 50 states.

Dashboard features include:

- Total U.S. public school revenue
- Federal, state, and local funding percentages
- National revenue by funding source
- State-level funding breakdowns

See the `tableau/` folder for the packaged workbook and dashboard screenshots.

## Repository Structure

```text
education_funding_project/
├── data/
│   ├── elsec24.csv
│   ├── census_state_benchmark_2024.csv
│   └── README.md
├── sql/
│   ├── 01_create_schemas.sql
│   ├── 02_create_state_table.sql
│   ├── 03_populate_state_table.sql
│   ├── 04_state_school_system_count.sql
│   ├── 05_arizona_funding_analysis.sql
│   ├── 06_arizona_funding_percentage.sql
│   ├── 07_arizona_revenue_per_student.sql
│   ├── 08_national_funding_summary.sql
│   ├── 09_national_funding_percentage.sql
│   └── 10_national_funding_exploration.sql
├── tableau/
│   ├── workbook/
│   ├── screenshots/
│   └── README.md
├── documentation/
│   ├── data_dictionary.md
│   ├── methodology.md
│   └── state_coverage_findings.md
└── README.md
```

## Project Status

**Completed:**

- PostgreSQL database setup
- Census dataset import
- State lookup table creation
- SQL exploration and funding calculations
- Arizona state-level funding case study
- National funding analysis
- Official state benchmark import
- Initial Tableau dashboard development
- Project documentation and GitHub organization

**Future Improvements:**

- Verify supplementary per-student dataset methodology
- Expand and validate school-system-level comparisons
- Add additional visualizations and analytical findings
