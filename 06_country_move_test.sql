-- Run this after the initial sample pipeline has run successfully.
-- It creates two versions of the same global member: first India, then USA.
-- The later source update must win and the member must be removed from MEMBER_IND.

USE DATABASE SKYPOINTS_DB;

INSERT INTO RAW.RAW_MEMBER_LANDING (
  RECORD_TYPE, SOURCE_COUNTRY, MEMBER_ID_RAW, SOURCE_LOCAL_ID, MEMBER_NAME_RAW,
  ENROLLMENT_DATE_RAW, LAST_FLIGHT_DATE_RAW, TIER_CODE_RAW, AGENT_NAME_RAW,
  STATE_RAW, COUNTRY_RAW, POST_CODE_RAW, DOB_RAW, ACTIVE_MEMBER_RAW,
  MEMBER_CATEGORY_RAW, SOURCE_UPDATED_AT_RAW, SOURCE_FILE, SOURCE_ROW_NUMBER, BATCH_ID
)
VALUES
(
  'D', 'IND', 'MOVE-001', NULL, 'Asha Demo',
  '20200101', '20260515', 'GLD', 'Agent A',
  'MH', 'IND', NULL, '19900520', 'A',
  NULL, '2026-01-10 12:00:00', 'country_move_test.csv', 1, 'BATCH_MOVE_TEST'
),
(
  'D', 'USA', 'MOVE-001', NULL, 'Asha Demo',
  '20200101', '20261115', 'GLD', 'Agent B',
  'CA', 'USA', NULL, '19900520', 'A',
  NULL, '2026-02-10 12:00:00', 'country_move_test.csv', 2, 'BATCH_MOVE_TEST'
);

-- Next, run sql/02_transform_profiles.sql after changing its SET BATCH_ID value to:
-- SET BATCH_ID = 'BATCH_MOVE_TEST';
-- Then run sql/03_sync_country_targets.sql.

-- Expected: MOVE-001 exists in MEMBER_USA and does not exist in MEMBER_IND.
SELECT 'IND' AS COUNTRY, COUNT(*) AS ROW_COUNT
FROM MART.MEMBER_IND WHERE MEMBER_ID = 'MOVE-001'
UNION ALL
SELECT 'USA', COUNT(*)
FROM MART.MEMBER_USA WHERE MEMBER_ID = 'MOVE-001';
