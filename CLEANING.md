# Data Cleaning Report

## 1. Dataset Overview

- Original dataset: orders_raw.csv
- Original records: 1,621
- Total columns: 9
- Cleaned records: 1,587

## 2. Data Quality Issues Identified

- Missing customer IDs
- Missing delivery dates
- Missing ratings
- Mixed date formats
- Inconsistent city names
- Inconsistent order status spelling
- Duplicate order IDs
- Blank and negative order values
- Unusually high order values

## 3. Cleaning Operations Performed

- Removed duplicate order IDs, keeping the first occurrence.
- Standardized date formats to YYYY-MM-DD.
- Standardized city names.
- Converted canceled to cancelled.
- Removed currency symbols and commas from order values.
- Quarantined blank, negative and above-threshold invalid order values.
- Standardized ratings and replaced invalid ratings with blank values.
- Preserved legitimate missing customer IDs and ratings.

## 4. Quarantine Summary

| Reason | Records |
|---|---:|
| Negative order value | 5 |
| Blank order value | 6 |
| Order value above 100000 | 2 |
| Total | 13 |

## 5. Duplicate Removal

- Duplicate records removed: 21

## 6. Unusual Order Investigation

Order ID 20932 contains an order value of ₹52,400. It was intentionally inserted by the synthetic data generator. The order was retained because its value is positive and its other recorded fields are valid. It was flagged for business review.

## 7. Final Dataset

- Original records: 1,621
- Duplicate records removed: 21
- Quarantined records: 13
- Final clean records: 1,587

Validation confirmed zero duplicate order IDs, zero invalid dates and zero invalid ratings.