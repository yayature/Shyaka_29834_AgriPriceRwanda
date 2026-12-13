
/*
    TEST: PRC_UPDATE_PRODUCT_PRICE
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Verify an existing product price.
    2. Update the observed price.
    3. Verify the updated price in the database.

    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_PRODUCT_PRICE_ID NUMBER := 63730;
    V_OBSERVED_PRICE NUMBER := 1800;
    V_COUNT NUMBER;

BEGIN

    -- TEST 1: Verify the existing product price
    SELECT COUNT(*)
    INTO V_COUNT
    FROM PRODUCT_PRICE
    WHERE PRODUCT_PRICE_ID = V_PRODUCT_PRICE_ID
      AND OBSERVED_PRICE = 1500;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20061,
            'Existing product price not found. Run Test 2 first.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Existing product price verified.'
    );

    -- TEST 2: Update the observed price
    PKG_AGRIPRICE.PRC_UPDATE_PRODUCT_PRICE(
        P_PRODUCT_PRICE_ID => V_PRODUCT_PRICE_ID,
        P_OBSERVED_PRICE => V_OBSERVED_PRICE
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 2: Product price update procedure executed.'
    );

    -- TEST 3: Verify the updated price
    SELECT COUNT(*)
    INTO V_COUNT
    FROM PRODUCT_PRICE
    WHERE PRODUCT_PRICE_ID = V_PRODUCT_PRICE_ID
      AND OBSERVED_PRICE = 1800;

    IF V_COUNT = 1 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: Product price verification PASSED.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: Product price verification FAILED.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'PRODUCT_PRICE_ID: ' || V_PRODUCT_PRICE_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'New observed price: ' || V_OBSERVED_PRICE || ' RWF'
    );

END;
/

-- FINAL VERIFICATION
SELECT *
FROM PRODUCT_PRICE
WHERE PRODUCT_PRICE_ID = 63730;
