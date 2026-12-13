
-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 02_group_by.sql
-- PURPOSE: Summarize product price information
--Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
-- =====================================================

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
