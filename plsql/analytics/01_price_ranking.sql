
/*
    Project: AgriPrice Rwanda
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Query 1: Rank product prices from highest to lowest.
*/

SELECT
    P.PRODUCT_NAME,
    PP.OBSERVED_PRICE,
    MPR.PRICE_DATE,
    RANK() OVER (
        PARTITION BY PP.PRODUCT_ID
        ORDER BY PP.OBSERVED_PRICE DESC
    ) AS PRICE_RANK
FROM PRODUCT_PRICE PP
JOIN PRODUCT P
    ON PP.PRODUCT_ID = P.PRODUCT_ID
JOIN MARKET_PRICE_RECORD MPR
    ON PP.RECORD_ID = MPR.RECORD_ID
ORDER BY P.PRODUCT_NAME, PRICE_RANK;
