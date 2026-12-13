
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Inspect existing trigger implementation

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET LINESIZE 200;
SET PAGESIZE 1000;

SELECT
    NAME,
    LINE,
    TEXT
FROM USER_SOURCE
WHERE TYPE = 'TRIGGER'
AND NAME IN (
    'TRG_DISTRICT_RESTRICTION',
    'TRG_FOOD_PRICE_INDEX_RESTRICTION',
    'TRG_MARKET_RESTRICTION',
    'TRG_MARKET_PRICE_COMPOUND',
    'TRG_PRODUCT_RESTRICTION',
    'TRG_PRODUCT_PRICE_RESTRICTION',
    'TRG_PROVINCE_RESTRICTION'
)
ORDER BY NAME, LINE;
