
/*
    Function: FN_GET_AVG_PRODUCT_PRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE FUNCTION FN_GET_AVG_PRODUCT_PRICE
(
    P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
)
RETURN NUMBER
IS
    V_AVG_PRICE NUMBER;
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

    -- Calculate the average observed price.
    SELECT AVG(OBSERVED_PRICE)
    INTO V_AVG_PRICE
    FROM PRODUCT_PRICE
    WHERE PRODUCT_ID = P_PRODUCT_ID;

    RETURN V_AVG_PRICE;

EXCEPTION
    WHEN EX_INVALID_PRODUCT THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Invalid product ID. The specified product does not exist.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Invalid value supplied when calculating average price.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20043,
            'Unable to calculate average product price: ' || SQLERRM
        );
END FN_GET_AVG_PRODUCT_PRICE;
/
