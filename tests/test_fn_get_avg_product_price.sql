
/*
    TEST: FN_GET_AVG_PRODUCT_PRICE
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Calculate the average price of an existing product.
    2. Verify the returned average against the database calculation.
    3. Display the calculated average price.

    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_PRODUCT_ID NUMBER := 1;
    V_AVG_PRICE NUMBER;
    V_EXPECTED_AVG NUMBER;
BEGIN

    -- TEST 1: Call the average price function
    V_AVG_PRICE :=
        PKG_AGRIPRICE.FN_GET_AVG_PRODUCT_PRICE(
            P_PRODUCT_ID => V_PRODUCT_ID
        );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Average price function executed successfully.'
    );

    -- TEST 2: Calculate the expected average directly
    SELECT AVG(OBSERVED_PRICE)
    INTO V_EXPECTED_AVG
    FROM PRODUCT_PRICE
    WHERE PRODUCT_ID = V_PRODUCT_ID;

    -- TEST 3: Compare function result with database calculation
    IF V_AVG_PRICE = V_EXPECTED_AVG
       OR (V_AVG_PRICE IS NULL AND V_EXPECTED_AVG IS NULL) THEN

        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Average price verification PASSED.'
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Average price verification FAILED.'
        );

    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'Product ID: ' || V_PRODUCT_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'Calculated average price: ' || V_AVG_PRICE || ' RWF'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected average price: ' || V_EXPECTED_AVG || ' RWF'
    );

END;
/

-- FINAL VERIFICATION
SELECT
    PRODUCT_ID,
    AVG(OBSERVED_PRICE) AS AVERAGE_PRICE,
    COUNT(*) AS NUMBER_OF_PRICE_RECORDS
FROM PRODUCT_PRICE
WHERE PRODUCT_ID = 1
GROUP BY PRODUCT_ID;
