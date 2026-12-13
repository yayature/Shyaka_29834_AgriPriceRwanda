
/*
    Function: FN_GET_PRICE_CHANGE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL

    Formula:
    Price Change = Later Price - Earlier Price

    Positive result: Price increased.
    Negative result: Price decreased.
    Zero result: No price change.
*/

CREATE OR REPLACE FUNCTION FN_GET_PRICE_CHANGE
(
    P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE,
    P_EARLIER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE,
    P_LATER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE
)
RETURN NUMBER
IS
    V_EARLIER_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
    V_LATER_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
    V_PRODUCT_COUNT NUMBER;

    EX_INVALID_PRODUCT EXCEPTION;
    EX_INVALID_DATES EXCEPTION;
    EX_MISSING_PRICE EXCEPTION;

BEGIN
    -- Check whether the product exists.
    SELECT COUNT(*)
    INTO V_PRODUCT_COUNT
    FROM PRODUCT
    WHERE PRODUCT_ID = P_PRODUCT_ID;

    IF V_PRODUCT_COUNT = 0 THEN
        RAISE EX_INVALID_PRODUCT;
    END IF;

    -- Validate the dates.
    IF P_EARLIER_DATE IS NULL
       OR P_LATER_DATE IS NULL
       OR P_EARLIER_DATE >= P_LATER_DATE THEN
        RAISE EX_INVALID_DATES;
    END IF;

    -- Get the average observed price on the earlier date.
    SELECT AVG(PP.OBSERVED_PRICE)
    INTO V_EARLIER_PRICE
    FROM PRODUCT_PRICE PP
    JOIN MARKET_PRICE_RECORD MPR
        ON PP.RECORD_ID = MPR.RECORD_ID
    WHERE PP.PRODUCT_ID = P_PRODUCT_ID
      AND MPR.PRICE_DATE = P_EARLIER_DATE;

    -- Get the average observed price on the later date.
    SELECT AVG(PP.OBSERVED_PRICE)
    INTO V_LATER_PRICE
    FROM PRODUCT_PRICE PP
    JOIN MARKET_PRICE_RECORD MPR
        ON PP.RECORD_ID = MPR.RECORD_ID
    WHERE PP.PRODUCT_ID = P_PRODUCT_ID
      AND MPR.PRICE_DATE = P_LATER_DATE;

    -- Ensure prices are available for both dates.
    IF V_EARLIER_PRICE IS NULL OR V_LATER_PRICE IS NULL THEN
        RAISE EX_MISSING_PRICE;
    END IF;

    -- Calculate the price change.
    RETURN V_LATER_PRICE - V_EARLIER_PRICE;

EXCEPTION
    WHEN EX_INVALID_PRODUCT THEN
        RAISE_APPLICATION_ERROR(
            -20061,
            'Invalid product ID. The specified product does not exist.'
        );

    WHEN EX_INVALID_DATES THEN
        RAISE_APPLICATION_ERROR(
            -20062,
            'Invalid dates. Both dates are required and the later date must be after the earlier date.'
        );

    WHEN EX_MISSING_PRICE THEN
        RAISE_APPLICATION_ERROR(
            -20063,
            'Price information is missing for the product on one or both selected dates.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20064,
            'Invalid value supplied when calculating price change.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20065,
            'Unable to calculate price change: ' || SQLERRM
        );
END FN_GET_PRICE_CHANGE;
/
