
-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 01_joins.sql
-- PURPOSE: Test joins between related tables
--Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
-- =====================================================

-- Join market records with markets, districts,
-- provinces, products and product prices.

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
