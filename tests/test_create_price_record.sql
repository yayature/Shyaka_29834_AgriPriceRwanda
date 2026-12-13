
/*
    TEST: PRC_CREATE_PRICE_RECORD
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Successful price record creation.
    2. Verify generated RECORD_ID.
    3. Verify saved record in MARKET_PRICE_RECORD.

    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_RECORD_ID MARKET_PRICE_RECORD.RECORD_ID%TYPE;
    V_RECORD_COUNT NUMBER;

BEGIN
    -- TEST 1: Create a new market price record
    PKG_AGRIPRICE.PRC_CREATE_PRICE_RECORD(
        P_MARKET_ID => 1,
        P_PRICE_DATE => DATE '2026-12-13',
        P_CURRENCY => 'RWF',
        P_RECORD_ID => V_RECORD_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Price record created successfully.'
    );

    -- TEST 2: Verify the generated RECORD_ID
    DBMS_OUTPUT.PUT_LINE(
        'Generated RECORD_ID: ' || V_RECORD_ID
    );

    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = V_RECORD_ID
      AND MARKET_ID = 1;

    IF V_RECORD_COUNT = 1 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Record verification PASSED.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Record verification FAILED.'
        );
    END IF;

END;
/

-- FINAL VERIFICATION: Display the saved market price record
SELECT *
FROM MARKET_PRICE_RECORD
WHERE PRICE_DATE = DATE '2026-12-13'
  AND MARKET_ID = 1
ORDER BY RECORD_ID DESC;
