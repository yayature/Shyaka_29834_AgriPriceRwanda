
/*
    Function: FN_GET_LATEST_PRODUCT_PRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE FUNCTION FN_GET_LATEST_PRODUCT_PRICE
(
    P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
)
RETURN NUMBER
IS
    V_LATEST_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
    V_PRODUCT_COUNT NUMBER;

    EX_INVALID_PRODUCT EXCEPTION;

BEGIN
    -- Check whether the product exists.
    SELECT COUNT(*)
    INTO V_PRODUCT_COUNT
    FROM PRODUCT
    WHERE PRODUCT_ID = P_PRODUCT_ID;

    IF V_PRODUCT_COUNT = 0 THEN
        RAISE EX_INVALID_PRODUCT;
    END IF;

    -- Retrieve the price from the most recent price record.
    SELECT OBSERVED_PRICE
    INTO V_LATEST_PRICE
    FROM (
        SELECT PP.OBSERVED_PRICE
        FROM PRODUCT_PRICE PP
        JOIN MARKET_PRICE_RECORD MPR
            ON PP.RECORD_ID = MPR.RECORD_ID
        WHERE PP.PRODUCT_ID = P_PRODUCT_ID
        AND PP.OBSERVED_PRICE IS NOT NULL
        ORDER BY MPR.PRICE_DATE DESC, PP.PRODUCT_PRICE_ID DESC
    )
    WHERE ROWNUM = 1;

    RETURN V_LATEST_PRICE;

EXCEPTION
    WHEN EX_INVALID_PRODUCT THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Invalid product ID. The specified product does not exist.'
        );

    WHEN NO_DATA_FOUND THEN
        RETURN NULL;

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20052,
            'Invalid value supplied when retrieving the latest product price.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20053,
            'Unable to retrieve latest product price: ' || SQLERRM
        );
END FN_GET_LATEST_PRODUCT_PRICE;
/
