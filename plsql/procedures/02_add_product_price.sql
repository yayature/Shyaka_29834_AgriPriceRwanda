
/*
    Procedure: PRC_ADD_PRODUCT_PRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE PROCEDURE PRC_ADD_PRODUCT_PRICE
(
    P_RECORD_ID IN PRODUCT_PRICE.RECORD_ID%TYPE,
    P_PRODUCT_ID IN PRODUCT_PRICE.PRODUCT_ID%TYPE,
    P_OBSERVED_PRICE IN PRODUCT_PRICE.OBSERVED_PRICE%TYPE
)
IS
    V_RECORD_COUNT NUMBER;
    V_PRODUCT_COUNT NUMBER;

    EX_INVALID_RECORD EXCEPTION;
    EX_INVALID_PRODUCT EXCEPTION;
    EX_INVALID_PRICE EXCEPTION;

BEGIN
    -- Check whether the market price record exists
    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = P_RECORD_ID;

    IF V_RECORD_COUNT = 0 THEN
        RAISE EX_INVALID_RECORD;
    END IF;

    -- Check whether the product exists
    SELECT COUNT(*)
    INTO V_PRODUCT_COUNT
    FROM PRODUCT
    WHERE PRODUCT_ID = P_PRODUCT_ID;

    IF V_PRODUCT_COUNT = 0 THEN
        RAISE EX_INVALID_PRODUCT;
    END IF;

    -- Check whether the observed price is valid
    IF P_OBSERVED_PRICE IS NULL OR P_OBSERVED_PRICE < 0 THEN
        RAISE EX_INVALID_PRICE;
    END IF;

    -- Insert the product price
    INSERT INTO PRODUCT_PRICE
    (
        RECORD_ID,
        PRODUCT_ID,
        OBSERVED_PRICE
    )
    VALUES
    (
        P_RECORD_ID,
        P_PRODUCT_ID,
        P_OBSERVED_PRICE
    );

    DBMS_OUTPUT.PUT_LINE(
        'Product price added successfully.'
    );

EXCEPTION
    WHEN EX_INVALID_RECORD THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Invalid record ID. The market price record does not exist.'
        );

    WHEN EX_INVALID_PRODUCT THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Invalid product ID. The specified product does not exist.'
        );

    WHEN EX_INVALID_PRICE THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Invalid observed price. Price must be zero or greater.'
        );

    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(
            -20014,
            'This product already has a price in the specified record.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'Invalid value supplied for the product price.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'Unable to add product price: ' || SQLERRM
        );
END PRC_ADD_PRODUCT_PRICE;
/
