
/*
    Procedure: PRC_UPDATE_PRODUCT_PRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE PROCEDURE PRC_UPDATE_PRODUCT_PRICE
(
    P_PRODUCT_PRICE_ID IN PRODUCT_PRICE.PRODUCT_PRICE_ID%TYPE,
    P_OBSERVED_PRICE IN OUT PRODUCT_PRICE.OBSERVED_PRICE%TYPE
)
IS
    V_PRICE_COUNT NUMBER;

    EX_INVALID_PRICE_ID EXCEPTION;
    EX_INVALID_PRICE EXCEPTION;

BEGIN
    -- Validate the new price.
    IF P_OBSERVED_PRICE IS NULL OR P_OBSERVED_PRICE < 0 THEN
        RAISE EX_INVALID_PRICE;
    END IF;

    -- Check whether the product price exists.
    SELECT COUNT(*)
    INTO V_PRICE_COUNT
    FROM PRODUCT_PRICE
    WHERE PRODUCT_PRICE_ID = P_PRODUCT_PRICE_ID;

    IF V_PRICE_COUNT = 0 THEN
        RAISE EX_INVALID_PRICE_ID;
    END IF;

    -- Normalize the price to four decimal places.
    P_OBSERVED_PRICE := ROUND(P_OBSERVED_PRICE, 4);

    -- Update the existing product price.
    UPDATE PRODUCT_PRICE
    SET OBSERVED_PRICE = P_OBSERVED_PRICE
    WHERE PRODUCT_PRICE_ID = P_PRODUCT_PRICE_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Product price updated successfully. New price: '
        || P_OBSERVED_PRICE
    );

EXCEPTION
    WHEN EX_INVALID_PRICE_ID THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'Invalid product price ID. The price record does not exist.'
        );

    WHEN EX_INVALID_PRICE THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'Invalid observed price. Price must be zero or greater.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20023,
            'Invalid value supplied for the product price.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20024,
            'Unable to update product price: ' || SQLERRM
        );
END PRC_UPDATE_PRODUCT_PRICE;
/
