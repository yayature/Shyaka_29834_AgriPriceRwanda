
-- =====================================================
-- File: 02_constraints.sql
-- Student ID: 29834
-- Group: D
-- Project: AgriPrice Rwanda
-- Description: Add primary keys, foreign keys and unique constraints
-- =====================================================

-- 1. PROVINCE
ALTER TABLE province
ADD CONSTRAINT pk_province
PRIMARY KEY (province_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE province
ADD CONSTRAINT uq_province_province_name
UNIQUE (province_name)
USING INDEX TABLESPACE AGRI_IDX;


-- 2. DISTRICT
ALTER TABLE district
ADD CONSTRAINT pk_district
PRIMARY KEY (district_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE district
ADD CONSTRAINT uq_district_province_name
UNIQUE (province_id, district_name)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE district
ADD CONSTRAINT fk_district_province
FOREIGN KEY (province_id)
REFERENCES province (province_id);


-- 3. MARKET
ALTER TABLE market
ADD CONSTRAINT pk_market
PRIMARY KEY (market_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE market
ADD CONSTRAINT uq_market_geo_id
UNIQUE (geo_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE market
ADD CONSTRAINT fk_market_district
FOREIGN KEY (district_id)
REFERENCES district (district_id)
ON DELETE SET NULL;


-- 4. MARKET_PRICE_RECORD
ALTER TABLE market_price_record
ADD CONSTRAINT pk_market_price_record
PRIMARY KEY (record_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE market_price_record
ADD CONSTRAINT uq_record_market_date
UNIQUE (market_id, price_date)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE market_price_record
ADD CONSTRAINT fk_record_market
FOREIGN KEY (market_id)
REFERENCES market (market_id)
ON DELETE CASCADE;


-- 5. PRODUCT
ALTER TABLE product
ADD CONSTRAINT pk_product
PRIMARY KEY (product_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE product
ADD CONSTRAINT uq_product_product_name
UNIQUE (product_name)
USING INDEX TABLESPACE AGRI_IDX;


-- 6. PRODUCT_PRICE
ALTER TABLE product_price
ADD CONSTRAINT pk_product_price
PRIMARY KEY (product_price_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE product_price
ADD CONSTRAINT uq_product_price_record_product
UNIQUE (record_id, product_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE product_price
ADD CONSTRAINT fk_product_price_record
FOREIGN KEY (record_id)
REFERENCES market_price_record (record_id)
ON DELETE CASCADE;

ALTER TABLE product_price
ADD CONSTRAINT fk_product_price_product
FOREIGN KEY (product_id)
REFERENCES product (product_id);


-- 7. FOOD_PRICE_INDEX
ALTER TABLE food_price_index
ADD CONSTRAINT pk_food_price_index
PRIMARY KEY (food_index_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE food_price_index
ADD CONSTRAINT uq_food_index_record
UNIQUE (record_id)
USING INDEX TABLESPACE AGRI_IDX;

ALTER TABLE food_price_index
ADD CONSTRAINT fk_food_index_record
FOREIGN KEY (record_id)
REFERENCES market_price_record (record_id)
ON DELETE CASCADE;
