# State Coverage Findings

## Overview

During the nationwide education funding analysis, an initial query returned only 45 states.

The original query filtered for independent school systems (`UNIT_TYPE = '5'`) and regular educational levels (`SCHLEV` 01, 02, and 03).

## Missing States Identified

The following states did not have records matching the original filters:

- Alaska
- Hawaii
- Maryland
- North Carolina
- Virginia

## Findings

Further investigation showed that these states report school systems under different governance classifications.

Examples include:

- Alaska: State-government, county-dependent, and city-dependent systems.
- Hawaii: A state-government school system.
- Maryland: County-dependent and city-dependent systems.
- North Carolina: County-dependent systems.
- Virginia: County-dependent and city-dependent systems.

## Revised Exploration

An expanded exploratory query included school-system types 0, 1, 2, 3, and 5.

This query returned records for all 50 states.

## Methodological Caution

Including all governance types does not automatically produce valid state totals. Potential overlap between reporting units must be evaluated using Census documentation before final aggregation.

The expanded results are currently exploratory.
