
-- =====================================================
-- File: 03_indexes.sql
-- Student ID: 29834
-- Group: D
-- Project: AgriPrice Rwanda
-- Description: Create additional performance indexes
-- =====================================================

-- Index for the MARKET to DISTRICT foreign key
CREATE INDEX idx_market_district_id
ON market (district_id)
TABLESPACE AGRI_IDX;


-- Index for the PRODUCT_PRICE to PRODUCT foreign key
CREATE INDEX idx_product_price_product_id
ON product_price (product_id)
TABLESPACE AGRI_IDX;
