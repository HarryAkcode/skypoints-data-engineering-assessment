# Live demo guide (5-8 minutes)

## 1. Show the landing tables

Explain that the raw layer preserves source values, file names, row numbers, batch IDs and load times. It does not silently correct malformed source values.

## 2. Show staging

Run:

```sql
SELECT MEMBER_ID, MEMBER_NAME, DOB, AGE, ENROLLMENT_DATE,
       LAST_FLIGHT_DATE, STALE_MEMBER_FLAG, COUNTRY_CODE
FROM SKYPOINTS_DB.CORE.STG_MEMBER_PROFILE
ORDER BY COUNTRY_CODE, MEMBER_ID;
```

Explain how the parser handles Excel serial, YYYYMMDD and MMDDYYYY values, and how Age/Stale_Member are derived.

## 3. Show the current master and country tables

Run:

```sql
SELECT 'MASTER' AS TABLE_NAME, COUNT(*) AS ROWS
FROM SKYPOINTS_DB.CORE.MEMBER_MASTER_CURRENT
UNION ALL
SELECT 'IND', COUNT(*) FROM SKYPOINTS_DB.MART.MEMBER_IND
UNION ALL
SELECT 'USA', COUNT(*) FROM SKYPOINTS_DB.MART.MEMBER_USA
UNION ALL
SELECT 'AUS', COUNT(*) FROM SKYPOINTS_DB.MART.MEMBER_AUS;
```

Explain that the global master is the source of truth and physical country tables are synchronized from it.

## 4. Demonstrate a country move

Run `sql/06_country_move_test.sql`, process `BATCH_MOVE_TEST` using the transformation and target-sync scripts, and show that `MOVE-001` is present only in the USA table.

## 5. Show the flattened JSON output

Run:

```sql
SELECT MEMBER_ID, TXN_ID, TXN_DATE, PARTNER, MILES_REDEEMED, STATUS
FROM SKYPOINTS_DB.MART.FACT_REDEMPTION_TXN
ORDER BY TXN_ID;
```

Explain that one JSON object becomes two transaction rows through `LATERAL FLATTEN`, and the relationship back to the profile is `MEMBER_ID`.

## 6. Show quality issues

Run:

```sql
SELECT RULE_CODE, COUNT(*) AS ISSUE_COUNT
FROM SKYPOINTS_DB.DQ.DQ_ISSUES
GROUP BY RULE_CODE
ORDER BY RULE_CODE;
```

Point out Jonnathan's invalid `2021-13-13` enrollment date and explain that it is reported instead of being silently changed.

## Interview closing statement

"I separated immutable raw ingestion from standardized staging and the current member master. I use a global member key and source update version for latest-record-wins, synchronize country targets from the master so country moves remove old rows, flatten the redemption array into a transaction fact table, and quarantine invalid records with explicit quality rules. For production volume, I would process only new batches using Snowpipe, Streams and Tasks, monitor batch metrics, and tune warehouses and clustering from measured workload." 
