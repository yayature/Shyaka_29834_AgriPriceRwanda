
-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 04_views.sql
-- PURPOSE: Create and test the product prices view
--Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
-- =====================================================

-- Create the view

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


-- Test the view

SELECT *
FROM VW_PRODUCT_PRICES
ORDER BY RECORD_ID, PRODUCT_NAME
FETCH FIRST 10 ROWS ONLY;
