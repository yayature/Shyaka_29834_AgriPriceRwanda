/*
    TEST: FN_GET_LATEST_PRODUCT_PRICE
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Execute the latest product price function.
    2. Independently retrieve the latest price.
    3. Compare both results.
*/

SET SERVEROUTPUT ON;

DECLARE
    V_PRODUCT_ID       NUMBER := 1;
    V_FUNCTION_PRICE   NUMBER;
    V_EXPECTED_PRICE   NUMBER;
BEGIN
    -- Test 1: Execute the function.
    V_FUNCTION_PRICE :=
        PKG_AGRIPRICE.FN_GET_LATEST_PRODUCT_PRICE(
            P_PRODUCT_ID => V_PRODUCT_ID
        );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Latest product price function executed successfully.'
    );

    -- Test 2: Independently retrieve the latest price.
    BEGIN
        SELECT OBSERVED_PRICE
        INTO V_EXPECTED_PRICE
        FROM (
            SELECT PP.OBSERVED_PRICE
            FROM PRODUCT_PRICE PP
            JOIN MARKET_PRICE_RECORD MPR
                ON PP.RECORD_ID = MPR.RECORD_ID
            WHERE PP.PRODUCT_ID = V_PRODUCT_ID
              AND PP.OBSERVED_PRICE IS NOT NULL
            ORDER BY MPR.PRICE_DATE DESC,
                     PP.PRODUCT_PRICE_ID DESC
        )
        WHERE ROWNUM = 1;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            V_EXPECTED_PRICE := NULL;
    END;

    -- Test 3: Compare the results.
    IF V_FUNCTION_PRICE = V_EXPECTED_PRICE
       OR (V_FUNCTION_PRICE IS NULL AND V_EXPECTED_PRICE IS NULL)
    THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Latest price verification PASSED.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20060,
            'Latest price verification FAILED.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Product ID: ' || V_PRODUCT_ID);
    DBMS_OUTPUT.PUT_LINE(
        'Function price: ' || NVL(TO_CHAR(V_FUNCTION_PRICE), 'NULL')
    );
    DBMS_OUTPUT.PUT_LINE(
        'Expected price: ' || NVL(TO_CHAR(V_EXPECTED_PRICE), 'NULL')
    );

END;
/