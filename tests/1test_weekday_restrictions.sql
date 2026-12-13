/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Prepare weekday restriction tests

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

-- Check current database date
SELECT SYSDATE AS DATABASE_DATE,
       TO_CHAR(SYSDATE, 'DAY') AS DAY_NAME
FROM DUAL;

-- Check MARKET_PRICE_RECORD columns
SELECT COLUMN_ID,
       COLUMN_NAME,
       DATA_TYPE,
       NULLABLE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'MARKET_PRICE_RECORD'
ORDER BY COLUMN_ID;

-- Check table constraints
SELECT CONSTRAINT_NAME,
       CONSTRAINT_TYPE,
       STATUS
FROM USER_CONSTRAINTS
WHERE TABLE_NAME = 'MARKET_PRICE_RECORD'
ORDER BY CONSTRAINT_TYPE;