
-- ============================================================
-- PROJECT: AGRIPRICE RWANDA
-- FILE: 10_validation.sql
-- PURPOSE: Final Database Validation
-- SCHEMA: YANNICK_ADMIN
-- ============================================================


-- ============================================================
-- STEP 1: CONFIRM DATABASE, PDB AND CURRENT SCHEMA
-- ============================================================

SELECT
    SYS_CONTEXT('USERENV', 'DB_NAME') AS DATABASE_NAME,
    SYS_CONTEXT('USERENV', 'CON_NAME') AS PDB_NAME,
    USER AS CURRENT_SCHEMA
FROM DUAL;


-- ============================================================
-- STEP 2: VERIFY RECORD COUNTS IN ALL SEVEN TABLES
-- ============================================================

SELECT 'PROVINCE' AS TABLE_NAME, COUNT(*) AS TOTAL_RECORDS
FROM PROVINCE
UNION ALL
SELECT 'DISTRICT', COUNT(*) FROM DISTRICT
UNION ALL
SELECT 'MARKET', COUNT(*) FROM MARKET
UNION ALL
SELECT 'PRODUCT', COUNT(*) FROM PRODUCT
UNION ALL
SELECT 'MARKET_PRICE_RECORD', COUNT(*) FROM MARKET_PRICE_RECORD
UNION ALL
SELECT 'PRODUCT_PRICE', COUNT(*) FROM PRODUCT_PRICE
UNION ALL
SELECT 'FOOD_PRICE_INDEX', COUNT(*) FROM FOOD_PRICE_INDEX
ORDER BY 1;


-- ============================================================
-- STEP 3: TEST JOINS ACROSS RELATED TABLES
-- ============================================================

SELECT
    mpr.RECORD_ID,
    m.MARKET_NAME,
    d.DISTRICT_NAME,
    pv.PROVINCE_NAME,
    mpr.PRICE_DATE,
    p.PRODUCT_NAME,
    pp.OBSERVED_PRICE
FROM MARKET_PRICE_RECORD mpr
JOIN MARKET m
    ON mpr.MARKET_ID = m.MARKET_ID
LEFT JOIN DISTRICT d
    ON m.DISTRICT_ID = d.DISTRICT_ID
LEFT JOIN PROVINCE pv
    ON d.PROVINCE_ID = pv.PROVINCE_ID
JOIN PRODUCT_PRICE pp
    ON mpr.RECORD_ID = pp.RECORD_ID
JOIN PRODUCT p
    ON pp.PRODUCT_ID = p.PRODUCT_ID
ORDER BY mpr.RECORD_ID, p.PRODUCT_NAME
FETCH FIRST 10 ROWS ONLY;


-- ============================================================
-- STEP 4: GROUP BY AND AGGREGATE FUNCTIONS
-- ============================================================

SELECT
    p.PRODUCT_NAME,
    COUNT(pp.PRODUCT_PRICE_ID) AS PRICE_OBSERVATIONS,
    ROUND(AVG(pp.OBSERVED_PRICE), 2) AS AVERAGE_PRICE,
    MIN(pp.OBSERVED_PRICE) AS MINIMUM_PRICE,
    MAX(pp.OBSERVED_PRICE) AS MAXIMUM_PRICE
FROM PRODUCT p
JOIN PRODUCT_PRICE pp
    ON p.PRODUCT_ID = pp.PRODUCT_ID
GROUP BY p.PRODUCT_NAME
ORDER BY p.PRODUCT_NAME;


-- ============================================================
-- STEP 5: TEST SUBQUERIES
-- Find products with average prices above the overall average
-- ============================================================

SELECT
    p.PRODUCT_NAME,
    ROUND(AVG(pp.OBSERVED_PRICE), 2) AS AVERAGE_PRICE
FROM PRODUCT p
JOIN PRODUCT_PRICE pp
    ON p.PRODUCT_ID = pp.PRODUCT_ID
GROUP BY p.PRODUCT_NAME
HAVING AVG(pp.OBSERVED_PRICE) > (
    SELECT AVG(OBSERVED_PRICE)
    FROM PRODUCT_PRICE
)
ORDER BY AVERAGE_PRICE DESC;


-- ============================================================
-- STEP 6: CREATE A VIEW
-- ============================================================

CREATE OR REPLACE VIEW VW_PRODUCT_PRICES AS
SELECT
    pp.PRODUCT_PRICE_ID,
    pp.RECORD_ID,
    p.PRODUCT_ID,
    p.PRODUCT_NAME,
    pp.OBSERVED_PRICE
FROM PRODUCT_PRICE pp
JOIN PRODUCT p
    ON pp.PRODUCT_ID = p.PRODUCT_ID;


-- ============================================================
-- STEP 7: TEST THE CREATED VIEW
-- ============================================================

SELECT *
FROM VW_PRODUCT_PRICES
ORDER BY RECORD_ID, PRODUCT_NAME
FETCH FIRST 10 ROWS ONLY;


-- ============================================================
-- END OF DATABASE VALIDATION
-- ============================================================
