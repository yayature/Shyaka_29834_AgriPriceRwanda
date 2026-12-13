
/*
    TEST: PRC_DELETE_PRICE_RECORD
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Create a temporary price record.
    2. Delete the temporary price record.
    3. Verify that the record was deleted.

    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_RECORD_ID MARKET_PRICE_RECORD.RECORD_ID%TYPE;
    V_COUNT NUMBER;

BEGIN

    -- TEST 1: Create a temporary record for deletion
    PKG_AGRIPRICE.PRC_CREATE_PRICE_RECORD(
        P_MARKET_ID => 1,
        P_PRICE_DATE => DATE '2026-12-14',
        P_CURRENCY => 'RWF',
        P_RECORD_ID => V_RECORD_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Temporary price record created.'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Temporary RECORD_ID: ' || V_RECORD_ID
    );

    -- TEST 2: Delete the temporary record
    PKG_AGRIPRICE.PRC_DELETE_PRICE_RECORD(
        P_RECORD_ID => V_RECORD_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 2: Delete procedure executed successfully.'
    );

    -- TEST 3: Verify that the record was deleted
    SELECT COUNT(*)
    INTO V_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = V_RECORD_ID;

    IF V_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: Record deletion verification PASSED.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3: Record deletion verification FAILED.'
        );
    END IF;

END;
/
