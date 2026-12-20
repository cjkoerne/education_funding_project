# Project Methodology

## 1. Data Collection

The project uses public school finance data from the U.S. Census Bureau.

The dataset contains school-system-level financial information, including total revenue, federal revenue, state revenue, local revenue, and student membership.

A supplementary state-level spending-per-student dataset is also being explored.

## 2. Database Setup

PostgreSQL was used to organize the project data.

Two schemas were created:

- 'raw_data': Preserves imported source datasets.
- 'analysis': Stores lookup tables and analytical tables.

## 3. Data Exploration

SQL queries were used to inspect:

- School-system classifications
- State identifiers
- Enrollment
- Revenue sources
- Educational levels

FIPS codes were used to connect school-finance records to state names.

## 4. Data Validation

Revenue totals were checked against the sum of federal, state, and local revenue:

Federal Revenue + State Revenue + Local Revenue = Total Revenue

Records were also examined for unusual revenue and enrollment values.

## 5. School-System Classification

School systems were separated by educational level and governance type.

Elementary, secondary, and unified systems were examined separately from vocational, special education, and nonoperating systems to avoid misleading comparisons.

## 6. Financial Calculations

Revenue-source percentages were calculated as:

Revenue Source / Total Revenue × 100

Revenue per student was calculated as:

Total Revenue in Dollars / Student Membership

Financial amounts reported in thousands of dollars were multiplied by 1,000 when converting to dollars.

## 7. Limitations

- School-system-level records are not automatically equivalent to state-level totals.
- Specialized education systems may not be directly comparable with regular K-12 districts.
- Revenue per student does not measure actual spending per student.
- Missing or zero enrollment requires special handling.
- Correlation between funding and education outcomes does not establish causation.

## 8. Future Work

The next phase will expand the analysis across all 50 states, investigate funding differences, and develop Tableau dashboards.