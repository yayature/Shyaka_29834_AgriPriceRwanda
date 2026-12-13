/*
    TEST: FN_VALIDATE_PRICE_RECORD
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Existing record with a valid product price returns 1.
    2. Existing record without product prices returns 0.
    3. Nonexistent record returns 0.
    --Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_VALID_RECORD_ID   MARKET_PRICE_RECORD.RECORD_ID%TYPE;
    V_EMPTY_RECORD_ID   MARKET_PRICE_RECORD.RECORD_ID%TYPE;
    V_RESULT            NUMBER;
    V_INVALID_ID        NUMBER := -999999;

BEGIN
    -- TEST 1: Create a record and add a valid product price.
    PKG_AGRIPRICE.PRC_CREATE_PRICE_RECORD(
        P_MARKET_ID => 1,
        P_PRICE_DATE => DATE '2026-12-15',
        P_CURRENCY => 'RWF',
        P_RECORD_ID => V_VALID_RECORD_ID
    );

    PKG_AGRIPRICE.PRC_ADD_PRODUCT_PRICE(
        P_RECORD_ID => V_VALID_RECORD_ID,
        P_PRODUCT_ID => 1,
        P_OBSERVED_PRICE => 1500
    );

    V_RESULT := PKG_AGRIPRICE.FN_VALIDATE_PRICE_RECORD(
        P_RECORD_ID => V_VALID_RECORD_ID
    );

    IF V_RESULT = 1 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 1 PASSED: Record with valid product price returned 1.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20091,
            'TEST 1 FAILED: Expected 1, received ' || V_RESULT
        );
    END IF;


    -- TEST 2: Create a record without adding product prices.
    PKG_AGRIPRICE.PRC_CREATE_PRICE_RECORD(
        P_MARKET_ID => 1,
        P_PRICE_DATE => DATE '2026-12-16',
        P_CURRENCY => 'RWF',
        P_RECORD_ID => V_EMPTY_RECORD_ID
    );

    V_RESULT := PKG_AGRIPRICE.FN_VALIDATE_PRICE_RECORD(
        P_RECORD_ID => V_EMPTY_RECORD_ID
    );

    IF V_RESULT = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2 PASSED: Record without product prices returned 0.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20092,
            'TEST 2 FAILED: Expected 0, received ' || V_RESULT
        );
    END IF;


    -- TEST 3: Validate a nonexistent record.
    V_RESULT := PKG_AGRIPRICE.FN_VALIDATE_PRICE_RECORD(
        P_RECORD_ID => V_INVALID_ID
    );

    IF V_RESULT = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3 PASSED: Nonexistent record returned 0.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20093,
            'TEST 3 FAILED: Expected 0, received ' || V_RESULT
        );
    END IF;


    -- Clean up the two temporary records.
    PKG_AGRIPRICE.PRC_DELETE_PRICE_RECORD(
        P_RECORD_ID => V_VALID_RECORD_ID
    );

    PKG_AGRIPRICE.PRC_DELETE_PRICE_RECORD(
        P_RECORD_ID => V_EMPTY_RECORD_ID
    );

    DBMS_OUTPUT.PUT_LINE('Temporary test records cleaned up.');
    DBMS_OUTPUT.PUT_LINE('ALL THREE TESTS PASSED.');

EXCEPTION
    WHEN OTHERS THEN
        -- Attempt cleanup if the test fails.
        IF V_VALID_RECORD_ID IS NOT NULL THEN
            BEGIN
                PKG_AGRIPRICE.PRC_DELETE_PRICE_RECORD(V_VALID_RECORD_ID);
            EXCEPTION
                WHEN OTHERS THEN NULL;
            END;
        END IF;

        IF V_EMPTY_RECORD_ID IS NOT NULL THEN
            BEGIN
                PKG_AGRIPRICE.PRC_DELETE_PRICE_RECORD(V_EMPTY_RECORD_ID);
            EXCEPTION
                WHEN OTHERS THEN NULL;
            END;
        END IF;

        RAISE;
END;
/