# Data profile of the supplied assessment files

## Excel workbooks

### IND.xlsx
Columns: `ID`, `Name`, `DOB`, `TierCode`, `EnrollmentDate`, `Individual or Corporate`, `Flight Date`.

| ID | Name | DOB | Enrollment | Last flight | Tier | Category |
|---:|---|---|---|---|---|---|
| 1 | Vikas | 1998-12-01 | 2022-01-01 | 2022-06-15 | SLV | I |
| 2 | Rahul | 1982-08-13 | 2022-03-05 | 2022-03-10 | GLD | C |
| 3 | Sameer | 1952-08-13 | 2022-02-20 | 2022-02-25 | GLD | I |

### USA.xlsx
Columns: `ID`, `Name`, `TierCode`, `EnrollmentDate`, `FlightDate`.

| ID | Name | DOB | Enrollment | Last flight | Tier |
|---:|---|---|---|---|---|
| 1 | Sam | NULL | 2022-06-15 | 2022-08-20 | PLT |
| 2 | John | NULL | 2022-01-05 | 2022-01-15 | SLV |
| 3 | Mike | NULL | 2021-12-28 | 2021-12-30 | GLD |

The numeric date values are treated as variable-width MMDDYYYY, for example 6152022 = 06/15/2022.

### AUS.xlsx
Columns: `Unique ID`, `Member Name`, `Tier Type`, `Date of Birth`, `Date of Enrollment`, `Date of Flight`.

| ID | Name | DOB | Enrollment | Last flight | Tier | Issue |
|---:|---|---|---|---|---|---|
| 1 | Mike | NULL | 2022-05-11 | 2022-08-01 | PLT | DOB text is NULL |
| 2 | Jonnathan | 1997-12-13 | INVALID | 2022-01-04 | GLD | Enrollment `2021-13-13` is not a valid date |
| 3 | Cristina | 1998-03-12 | 2022-03-12 | 2022-03-20 | SLV | None |

## Assessment PDF sample

The PDF's profile sample includes `Elena`, Member_ID `223457`, Enrollment_Date `20101012`, Last_Flight_Date `20121013`, Tier `GLD`, Agent `Sam`, State `CA`, Country `USA`, DOB `03051985`, Active `A`. This row is included in the sample CSV so the supplied JSON redemption member `223457` can be joined to a profile record.

## Important assumptions

- The workbook IDs 1-3 are country-local identifiers. The sample CSV creates demonstration IDs `IND-1`, `USA-1`, etc. This prevents accidental cross-country collisions but cannot establish a real person moving countries.
- Production must use a stable, source-owned global `Member_ID` in every country file and the redemption JSON.
- The sample flat-file header omits Post Code even though the data dictionary lists it. The pipe loader leaves Post Code null pending source clarification.
- Country abbreviations are standardized: `AU` -> `AUS`, `PHIL` -> `PHL`, `US` -> `USA`.
- The sample `DOB` text `03051985` is parsed as MMDDYYYY (March 5, 1985); date-format rules should be agreed with the source owner.
- As of 2026-12-07, all provided last-flight dates are more than 90 days old. A member with an invalid mandatory enrollment date remains in raw/staging and is reported by DQ, but is not promoted to the current master.
