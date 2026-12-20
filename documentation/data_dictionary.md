Data Dictionary

Census School Finance Dataset

Source: U.S. Census Bureau Public School Finance Data

Column name and description

STATE   Source state identifier 
FIPST   State FIPS code 
NAME    School-system name 
UNIT_TYPE   School-system classification 
SCHLEV  School-system educational level 
V33     Fall student membership 
YRDATA  Reporting year 
TOTALREV    Total revenue 
TFEDREV   Total federal revenue 
TSTREV  Total state revenue 
TLOCREV Total local revenue

School-System Classification

UNIT_TYPE and its description 
0   State government 
1   County-dependent 
2   City-dependent 
3   Township-dependent 
5   Independent 

School-Level Classification

SCHLEV and its description 

01  Elementary only 
02  Secondary only 
03  Elementary and secondary 
05  Vocational or special education 
06  Nonoperating 

Financial Units

Census financial values are stored in thousands of dollars.

To convert to dollars:

'Financial value × 1,000'

## Calculated Metrics

**Federal Revenue Percentage**

Federal revenue divided by total revenue, multiplied by 100.

**State Revenue Percentage**

State revenue divided by total revenue, multiplied by 100.

**Local Revenue Percentage**

Local revenue divided by total revenue, multiplied by 100.

**Revenue Per Student**

Total revenue in dollars divided by student membership.

Revenue per student is not the same as expenditure per student.