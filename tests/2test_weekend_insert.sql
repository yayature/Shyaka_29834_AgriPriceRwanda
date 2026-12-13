/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Prepare weekend INSERT test

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

-- Find available market IDs
SELECT MARKET_ID
FROM MARKET
ORDER BY MARKET_ID;

-- Check recent price records
SELECT *
FROM MARKET_PRICE_RECORD
ORDER BY RECORD_ID DESC
FETCH FIRST 10 ROWS ONLY;

-- Check the next available record ID
SELECT NVL(MAX(RECORD_ID), 0) + 1 AS NEXT_RECORD_ID
FROM MARKET_PRICE_RECORD;