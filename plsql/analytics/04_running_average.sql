/*
    Project: AgriPrice Rwanda
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Query 4: Calculate the running average price for each product.
*/

SELECT
    P.PRODUCT_NAME,
    MPR.PRICE_DATE,
    PP.OBSERVED_PRICE,
    ROUND(
        AVG(PP.OBSERVED_PRICE) OVER (
            PARTITION BY PP.PRODUCT_ID
            ORDER BY MPR.PRICE_DATE
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ), 2
    ) AS RUNNING_AVERAGE
FROM PRODUCT_PRICE PP
JOIN PRODUCT P
    ON PP.PRODUCT_ID = P.PRODUCT_ID
JOIN MARKET_PRICE_RECORD MPR
    ON PP.RECORD_ID = MPR.RECORD_ID
ORDER BY P.PRODUCT_NAME, MPR.PRICE_DATE;
 


 





