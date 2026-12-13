-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 08_constraint_tests.sql
-- PURPOSE: Test database constraints
-- COURSE: INSY 8311
-- =====================================================

SET SERVEROUTPUT ON;

-- =====================================================
-- PREPARATION: CORRECT DISTRICT NAME CONSTRAINT
-- =====================================================

-- Remove the old constraint if it exists.
BEGIN
    EXECUTE IMMEDIATE
        'ALTER TABLE DISTRICT DROP CONSTRAINT CK_DISTRICT_DISTRICT_NAME';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2443 THEN
            RAISE;
        END IF;
END;
/

-- Add the corrected constraint.
ALTER TABLE DISTRICT
ADD CONSTRAINT CK_DISTRICT_DISTRICT_NAME
CHECK (TRIM(DISTRICT_NAME) IS NOT NULL);


-- =====================================================
-- TEST 1: INVALID LOCATION TYPE
-- EXPECTED: CHECK CONSTRAINT VIOLATION
-- =====================================================

SAVEPOINT TEST1;

BEGIN
    INSERT INTO MARKET (
        GEO_ID,
        MARKET_NAME,
        LOCATION_TYPE
    )
    VALUES (
        'TEST_INVALID_TYPE',
        'Test Market',
        'INVALID'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1 FAILED: Invalid location type accepted.'
    );

    ROLLBACK TO TEST1;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO TEST1;

        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE(
                'TEST 1 PASSED: Invalid location type rejected.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'TEST 1 FAILED: ' || SQLERRM
            );
        END IF;
END;
/


-- =====================================================
-- TEST 2: INVALID LATITUDE
-- EXPECTED: CHECK CONSTRAINT VIOLATION
-- =====================================================

SAVEPOINT TEST2;

BEGIN
    INSERT INTO MARKET (
        GEO_ID,
        MARKET_NAME,
        LATITUDE,
        LOCATION_TYPE
    )
    VALUES (
        'TEST_INVALID_LAT',
        'Test Market',
        100,
        'PHYSICAL_MARKET'
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 2 FAILED: Invalid latitude accepted.'
    );

    ROLLBACK TO TEST2;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO TEST2;

        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE(
                'TEST 2 PASSED: Invalid latitude rejected.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'TEST 2 FAILED: ' || SQLERRM
            );
        END IF;
END;
/


-- =====================================================
-- TEST 3: NEGATIVE PRODUCT INDEX WEIGHT
-- EXPECTED: CHECK CONSTRAINT VIOLATION
-- =====================================================

SAVEPOINT TEST3;

BEGIN
    INSERT INTO PRODUCT (
        PRODUCT_NAME,
        INDEX_WEIGHT
    )
    VALUES (
        'TEST_NEGATIVE_WEIGHT',
        -5
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 3 FAILED: Negative index weight accepted.'
    );

    ROLLBACK TO TEST3;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO TEST3;

        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE(
                'TEST 3 PASSED: Negative index weight rejected.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'TEST 3 FAILED: ' || SQLERRM
            );
        END IF;
END;
/


-- =====================================================
-- TEST 4: EMPTY OR WHITESPACE DISTRICT NAME
-- EXPECTED: CHECK CONSTRAINT VIOLATION
-- =====================================================

SAVEPOINT TEST4;

DECLARE
    V_PROVINCE_ID NUMBER;
BEGIN
    SELECT MIN(PROVINCE_ID)
    INTO V_PROVINCE_ID
    FROM PROVINCE;

    INSERT INTO DISTRICT (
        DISTRICT_NAME,
        PROVINCE_ID
    )
    VALUES (
        '   ',
        V_PROVINCE_ID
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 4 FAILED: Empty district name accepted.'
    );

    ROLLBACK TO TEST4;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO TEST4;

        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE(
                'TEST 4 PASSED: Empty district name rejected.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'TEST 4 FAILED: ' || SQLERRM
            );
        END IF;
END;
/