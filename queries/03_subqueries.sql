
-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 03_subqueries.sql
-- PURPOSE: Identify products above the overall
--          average observed price
--Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
-- =====================================================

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
