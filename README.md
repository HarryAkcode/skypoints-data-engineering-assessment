# SkyPoints Data Engineering Assessment

## Project Overview

This project implements an end-to-end data engineering pipeline for a global airline loyalty program using Snowflake SQL.

The pipeline processes member profile data received through CSV files and airline redemption transactions received through JSON feeds.

## Technologies Used

- Snowflake
- SQL
- CSV
- JSON
- ETL
- Data Quality Validation

## Project Architecture

Source Files → RAW Landing → STAGING → MEMBER MASTER → Country-Specific Tables

JSON Redemption Feed → RAW Landing → JSON Flattening → FACT REDEMPTION TABLE

## Key Features

1. Raw and landing table creation.
2. Data cleaning and standardization.
3. Age calculation using Date of Birth.
4. Stale Member calculation based on the 90-day flight rule.
5. Latest-record-wins transformation.
6. Country-wise member distribution.
7. JSON redemption flattening.
8. Member and redemption transaction joining.
9. Data quality validations.
10. Country movement testing.

## Database Structure

- RAW: Original source data.
- CORE: Staging and member master.
- MART: Country-specific tables and redemption transactions.
- DQ: Data quality issues.

## Sample Data

The project includes sample member profile CSV data and a partner airline redemption JSON feed.

## Execution Order

1. 00_setup.sql
2. 01_load_member_sample.sql
3. 02_transform_profiles.sql
4. 03_sync_country_targets.sql
5. 04_load_and_flatten_redemptions.sql
6. 05_data_quality.sql
7. 06_country_move_test.sql

Run the scripts in Snowflake after configuring the required database, warehouse, schemas, stages and sample files.

## Expected Results

- 10 sample member records in RAW.
- 10 records in staging.
- 9 valid records in the member master.
- Country-specific member distribution.
- 2 flattened redemption transactions.
- Data quality identification of invalid enrollment dates.

## Author

Data Engineering Assessment Project
