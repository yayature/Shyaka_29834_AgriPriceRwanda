
/*
    TEST: PRC_ADD_PRODUCT_PRICE
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Add a product price to an existing market price record.
    2. Verify the saved product price.
    3. Verify the RECORD_ID and PRODUCT_ID.

    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_RECORD_COUNT NUMBER;

BEGIN

    -- TEST 1: Add a product price
    PKG_AGRIPRICE.PRC_ADD_PRODUCT_PRICE(
        P_RECORD_ID => 26781,
        P_PRODUCT_ID => 1,
        P_OBSERVED_PRICE => 1500
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Product price added successfully.'
    );

    -- TEST 2: Verify the saved product price
    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM PRODUCT_PRICE
    WHERE RECORD_ID = 26781
      AND PRODUCT_ID = 1
      AND OBSERVED_PRICE = 1500;

    IF V_RECORD_COUNT = 1 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Product price verification PASSED.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Product price verification FAILED.'
        );
    END IF;

    -- TEST 3: Verify the associated record and product
    IF V_RECORD_COUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: RECORD_ID and PRODUCT_ID verification PASSED.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: RECORD_ID and PRODUCT_ID verification FAILED.'
        );
    END IF;

END;
/

-- FINAL VERIFICATION: Display the saved product price
SELECT *
FROM PRODUCT_PRICE
WHERE RECORD_ID = 26781
  AND PRODUCT_ID = 1
ORDER BY PRODUCT_PRICE_ID DESC;
