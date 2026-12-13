
-- =====================================================
-- File: 01_create_tables.sql
-- Student ID: 29834
-- Group: D
-- Project: AgriPrice Rwanda
-- Description: Create all seven database tables
-- =====================================================

-- 1. PROVINCE
CREATE TABLE province (
    province_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    province_name VARCHAR2(50) NOT NULL
)
TABLESPACE AGRI_DATA;


-- 2. DISTRICT
CREATE TABLE district (
    district_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    district_name VARCHAR2(50) NOT NULL,
    province_id NUMBER(10) NOT NULL
)
TABLESPACE AGRI_DATA;


-- 3. MARKET
CREATE TABLE market (
    market_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    geo_id VARCHAR2(50) NOT NULL,
    market_name VARCHAR2(150) NOT NULL,
    district_id NUMBER(10),
    latitude NUMBER(10, 7),
    longitude NUMBER(10, 7),
    location_type VARCHAR2(20) NOT NULL
)
TABLESPACE AGRI_DATA;


-- 4. MARKET_PRICE_RECORD
CREATE TABLE market_price_record (
    record_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    market_id NUMBER(10) NOT NULL,
    price_date DATE NOT NULL,
    currency VARCHAR2(10),
    start_dense_data VARCHAR2(50),
    last_survey_point VARCHAR2(50),
    data_coverage NUMBER(10, 4),
    data_coverage_recent NUMBER(10, 4),
    index_confidence_score NUMBER(10, 4),
    spatially_interpolated VARCHAR2(10)
)
TABLESPACE AGRI_DATA;


-- 5. PRODUCT
CREATE TABLE product (
    product_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    product_name VARCHAR2(100) NOT NULL,
    unit VARCHAR2(50),
    index_weight NUMBER(12, 6)
)
TABLESPACE AGRI_DATA;


-- 6. PRODUCT_PRICE
CREATE TABLE product_price (
    product_price_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    record_id NUMBER(10) NOT NULL,
    product_id NUMBER(10) NOT NULL,
    observed_price NUMBER(14, 4),
    open_value NUMBER(14, 4),
    high_value NUMBER(14, 4),
    low_value NUMBER(14, 4),
    close_value NUMBER(14, 4),
    inflation NUMBER(14, 6),
    trust NUMBER(14, 6)
)
TABLESPACE AGRI_DATA;


-- 7. FOOD_PRICE_INDEX
CREATE TABLE food_price_index (
    food_index_id NUMBER(10)
        GENERATED ALWAYS AS IDENTITY,
    record_id NUMBER(10) NOT NULL,
    open_value NUMBER(14, 4),
    high_value NUMBER(14, 4),
    low_value NUMBER(14, 4),
    close_value NUMBER(14, 4),
    inflation NUMBER(14, 6),
    trust NUMBER(14, 6)
)
TABLESPACE AGRI_DATA;
