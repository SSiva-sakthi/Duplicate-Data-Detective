# Duplicate Data Detective

A MySQL-based data quality project that identifies duplicate customer records, missing information, inconsistent names, and invalid email formats.

## Project Overview

Duplicate Data Detective is designed to identify common data quality issues in a customer database. It uses SQL queries to detect duplicate email addresses and phone numbers, identify potentially duplicated customer names, validate customer information, and summarize the findings in a final report.

## Objectives

- Identify duplicate email addresses and phone numbers.
- Detect potentially duplicate customer names using text normalization.
- Find NULL, empty, and blank customer fields.
- Validate email address formats.
- Clean leading and trailing spaces from customer names.
- Generate a consolidated data quality report.

## Tools and Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Language:** SQL

## Database Structure

The project uses a `customers` table with the following fields:

| Column | Description |
|---|---|
| customer_id | Unique customer identifier |
| first_name | Customer's first name |
| last_name | Customer's last name |
| email | Customer email address |
| phone | Customer phone number |
| city | Customer city |
| created_at | Record creation timestamp |

## Project Workflow

1. **Database Creation:** Created the database and customer table and inserted sample customer records.
2. **Duplicate Detection:** Used `GROUP BY`, `COUNT()` and `HAVING` to identify repeated email addresses and phone numbers.
3. **Inconsistent Data Detection:** Used `TRIM()` and `LOWER()` to identify names that match after normalization.
4. **Data Validation:** Identified missing or blank customer fields and checked email formats using `REGEXP`.
5. **Data Cleanup:** Created a backup table and removed leading and trailing spaces from customer names using `UPDATE` and `TRIM()`.
6. **Final Reporting:** Combined the identified issue categories into one report showing affected record counts and descriptions.

## SQL Concepts Used

- CREATE DATABASE and CREATE TABLE
- INSERT and SELECT
- WHERE conditions
- GROUP BY and HAVING
- COUNT()
- Subqueries
- LOWER() and TRIM()
- IS NULL and REGEXP
- UPDATE
- UNION ALL
- CREATE TABLE AS SELECT

## Final Report Results

The final report produced the following results in the tested dataset:

| Issue Category | Affected Records |
|---|---:|
| Duplicate Email | 4 |
| Duplicate Phone | 5 |
| Potential Duplicate Names | 5 |
| Missing Customer Information | 4 |
| Invalid Email | 0 |

**Note:** The reported counts are based on the sample dataset and may vary if the data changes. Matching customer names indicate potential duplicates, not confirmed duplicate identities.

## Data Cleanup

A backup of the customer table was created before cleanup. The cleanup step removed leading and trailing spaces from first and last names. Duplicate records and missing values were identified but were not automatically deleted or repaired.

## Project Outcome

This project provided practical experience in SQL-based data quality analysis, duplicate detection, data validation, basic data cleaning, and report generation using MySQL.

## Author

**Siva Shakthi**
BCA Graduate - Aspiring SQL Developer.

