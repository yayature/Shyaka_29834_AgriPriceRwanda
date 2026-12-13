-- =====================================================
-- AGRIPRICE RWANDA
-- FILE: 09_cascade_tests.sql
-- PURPOSE: Test CASCADE and SET NULL relationships
-- COURSE: INSY 8311
-- =====================================================

SET SERVEROUTPUT ON;

SAVEPOINT CASCADE_TESTS;

DECLARE
    V_PROVINCE_ID NUMBER;
    V_PRODUCT_ID NUMBER;

    V_DISTRICT_ID NUMBER;
    V_MARKET_ID NUMBER;
    V_RECORD_ID NUMBER;

    V_MARKET_COUNT NUMBER;
    V_RECORD_COUNT NUMBER;
    V_PRODUCT_PRICE_COUNT NUMBER;
    V_FOOD_INDEX_COUNT NUMBER;

    V_TEST_SUFFIX VARCHAR2(30);
BEGIN
    V_TEST_SUFFIX := TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISSFF3');

    -- Get an existing province and product for testing.
    SELECT MIN(PROVINCE_ID)
    INTO V_PROVINCE_ID
    FROM PROVINCE;

    SELECT MIN(PRODUCT_ID)
    INTO V_PRODUCT_ID
    FROM PRODUCT;

    IF V_PROVINCE_ID IS NULL OR V_PRODUCT_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'A province or product is missing. Tests cannot continue.'
        );
    END IF;


    -- =================================================
    -- TEST 1: DISTRICT DELETE SETS MARKET DISTRICT_ID NULL
    -- =================================================

    INSERT INTO DISTRICT (
        DISTRICT_NAME,
        PROVINCE_ID
    )
    VALUES (
        'CASCADE_TEST_' || V_TEST_SUFFIX,
        V_PROVINCE_ID
    )
    RETURNING DISTRICT_ID INTO V_DISTRICT_ID;

    INSERT INTO MARKET (
        GEO_ID,
        MARKET_NAME,
        DISTRICT_ID,
        LOCATION_TYPE
    )
    VALUES (
        'CT1_' || V_TEST_SUFFIX,
        'CASCADE TEST MARKET 1',
        V_DISTRICT_ID,
        'PHYSICAL_MARKET'
    )
    RETURNING MARKET_ID INTO V_MARKET_ID;

    DELETE FROM DISTRICT
    WHERE DISTRICT_ID = V_DISTRICT_ID;

    SELECT COUNT(*)
    INTO V_MARKET_COUNT
    FROM MARKET
    WHERE MARKET_ID = V_MARKET_ID
    AND DISTRICT_ID IS NULL;

    IF V_MARKET_COUNT = 1 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 1 PASSED: Deleting a district sets MARKET.DISTRICT_ID to NULL.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 1 FAILED: District deletion did not set MARKET.DISTRICT_ID to NULL.'
        );
    END IF;


    -- =================================================
    -- TEST 2: MARKET DELETE CASCADES TO PRICE RECORDS
    -- =================================================

    INSERT INTO MARKET (
        GEO_ID,
        MARKET_NAME,
        LOCATION_TYPE
    )
    VALUES (
        'CT2_' || V_TEST_SUFFIX,
        'CASCADE TEST MARKET 2',
        'PHYSICAL_MARKET'
    )
    RETURNING MARKET_ID INTO V_MARKET_ID;

    INSERT INTO MARKET_PRICE_RECORD (
        MARKET_ID,
        PRICE_DATE
    )
    VALUES (
        V_MARKET_ID,
        SYSDATE
    )
    RETURNING RECORD_ID INTO V_RECORD_ID;

    DELETE FROM MARKET
    WHERE MARKET_ID = V_MARKET_ID;

    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = V_RECORD_ID;

    IF V_RECORD_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2 PASSED: Deleting a market cascades to MARKET_PRICE_RECORD.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2 FAILED: Related price record still exists.'
        );
    END IF;


    -- =================================================
    -- TEST 3: PRICE RECORD DELETE CASCADES TO CHILD TABLES
    -- =================================================

    INSERT INTO MARKET (
        GEO_ID,
        MARKET_NAME,
        LOCATION_TYPE
    )
    VALUES (
        'CT3_' || V_TEST_SUFFIX,
        'CASCADE TEST MARKET 3',
        'PHYSICAL_MARKET'
    )
    RETURNING MARKET_ID INTO V_MARKET_ID;

    INSERT INTO MARKET_PRICE_RECORD (
        MARKET_ID,
        PRICE_DATE
    )
    VALUES (
        V_MARKET_ID,
        SYSDATE
    )
    RETURNING RECORD_ID INTO V_RECORD_ID;

    INSERT INTO PRODUCT_PRICE (
        RECORD_ID,
        PRODUCT_ID
    )
    VALUES (
        V_RECORD_ID,
        V_PRODUCT_ID
    );

    INSERT INTO FOOD_PRICE_INDEX (
        RECORD_ID
    )
    VALUES (
        V_RECORD_ID
    );

    DELETE FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = V_RECORD_ID;

    SELECT COUNT(*)
    INTO V_PRODUCT_PRICE_COUNT
    FROM PRODUCT_PRICE
    WHERE RECORD_ID = V_RECORD_ID;

    SELECT COUNT(*)
    INTO V_FOOD_INDEX_COUNT
    FROM FOOD_PRICE_INDEX
    WHERE RECORD_ID = V_RECORD_ID;

    IF V_PRODUCT_PRICE_COUNT = 0
       AND V_FOOD_INDEX_COUNT = 0 THEN

        DBMS_OUTPUT.PUT_LINE(
            'TEST 3 PASSED: Deleting a price record cascades to PRODUCT_PRICE and FOOD_PRICE_INDEX.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'TEST 3 FAILED: Related child records still exist.'
        );
    END IF;


    -- =================================================
    -- CLEANUP: ROLLBACK ALL TEMPORARY TEST RECORDS
    -- =================================================

    ROLLBACK TO CASCADE_TESTS;

    DBMS_OUTPUT.PUT_LINE(
        'CLEANUP COMPLETED: All temporary test records rolled back.'
    );

    DBMS_OUTPUT.PUT_LINE(
        'CASCADE TESTING COMPLETED.'
    );

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO CASCADE_TESTS;

        DBMS_OUTPUT.PUT_LINE(
            'CASCADE TESTING FAILED: ' || SQLERRM
        );

        DBMS_OUTPUT.PUT_LINE(
            'CLEANUP COMPLETED: All temporary test records rolled back.'
        );
END;
/

-- END OF FILE: 09_cascade_tests.sql