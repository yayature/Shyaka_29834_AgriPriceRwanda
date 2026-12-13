
-- =====================================================
-- File: 04_views.sql
-- Student ID: 29834
-- Group: D
-- Project: AgriPrice Rwanda
-- Description: Create database views
-- =====================================================

-- 1. Reporting view:
-- Shows monthly product prices with market and location details.

CREATE OR REPLACE VIEW vw_monthly_product_prices AS
SELECT
    pr.record_id,
    pr.price_date,
    p.province_name,
    d.district_name,
    m.market_name,
    m.location_type,
    prod.product_name,
    prod.unit,
    pp.observed_price,
    pp.open_value,
    pp.high_value,
    pp.low_value,
    pp.close_value,
    pr.currency
FROM market_price_record pr
JOIN market m
    ON pr.market_id = m.market_id
LEFT JOIN district d
    ON m.district_id = d.district_id
LEFT JOIN province p
    ON d.province_id = p.province_id
JOIN product_price pp
    ON pr.record_id = pp.record_id
JOIN product prod
    ON pp.product_id = prod.product_id;


-- 2. Summary view:
-- Shows the average observed price for each product.

CREATE OR REPLACE VIEW vw_product_price_summary AS
SELECT
    prod.product_id,
    prod.product_name,
    prod.unit,
    COUNT(pp.product_price_id) AS total_observations,
    ROUND(AVG(pp.observed_price), 2) AS average_price,
    MIN(pp.observed_price) AS minimum_price,
    MAX(pp.observed_price) AS maximum_price
FROM product prod
LEFT JOIN product_price pp
    ON prod.product_id = pp.product_id
GROUP BY
    prod.product_id,
    prod.product_name,
    prod.unit;


-- 3. Protected view:
-- Shows only physical markets with district information.
-- WITH READ ONLY prevents INSERT, UPDATE and DELETE through this view.

CREATE OR REPLACE VIEW vw_physical_markets AS
SELECT
    market_id,
    geo_id,
    market_name,
    district_id,
    latitude,
    longitude,
    location_type
FROM market
WHERE location_type = 'PHYSICAL_MARKET'
WITH READ ONLY;
