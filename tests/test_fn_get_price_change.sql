/*
    TEST: FN_GET_PRICE_CHANGE
    Project: AgriPrice Rwanda
    Phase: V - PL/SQL Development

    Tests:
    1. Execute the price change function.
    2. Independently calculate the price difference.
    3. Compare both results.
    --Project: AgriPrice Rwanda
--Student: Shyaka Ntaganda Yannick
--Student ID: 29834
--Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_PRODUCT_ID       NUMBER := 1;
    V_EARLIER_DATE     DATE := DATE '2026-07-01';
    V_LATER_DATE       DATE := DATE '2026-12-13';

    V_FUNCTION_CHANGE NUMBER;
    V_EARLIER_PRICE   NUMBER;
    V_LATER_PRICE     NUMBER;
    V_EXPECTED_CHANGE NUMBER;

BEGIN
    -- Test 1: Execute the function.
    V_FUNCTION_CHANGE :=
        PKG_AGRIPRICE.FN_GET_PRICE_CHANGE(
            P_PRODUCT_ID   => V_PRODUCT_ID,
            P_EARLIER_DATE => V_EARLIER_DATE,
            P_LATER_DATE   => V_LATER_DATE
        );

    DBMS_OUTPUT.PUT_LINE(
        'TEST 1: Price change function executed successfully.'
    );

    -- Test 2: Independently calculate average prices.
    SELECT AVG(PP.OBSERVED_PRICE)
    INTO V_EARLIER_PRICE
    FROM PRODUCT_PRICE PP
    JOIN MARKET_PRICE_RECORD MPR
        ON PP.RECORD_ID = MPR.RECORD_ID
    WHERE PP.PRODUCT_ID = V_PRODUCT_ID
      AND MPR.PRICE_DATE = V_EARLIER_DATE;

    SELECT AVG(PP.OBSERVED_PRICE)
    INTO V_LATER_PRICE
    FROM PRODUCT_PRICE PP
    JOIN MARKET_PRICE_RECORD MPR
        ON PP.RECORD_ID = MPR.RECORD_ID
    WHERE PP.PRODUCT_ID = V_PRODUCT_ID
      AND MPR.PRICE_DATE = V_LATER_DATE;

    V_EXPECTED_CHANGE :=
        V_LATER_PRICE - V_EARLIER_PRICE;

    -- Test 3: Compare results.
    IF ABS(V_FUNCTION_CHANGE - V_EXPECTED_CHANGE) < 0.0001 THEN
        DBMS_OUTPUT.PUT_LINE(
            'TEST 2: Price change verification PASSED.'
        );
    ELSE
        RAISE_APPLICATION_ERROR(
            -20070,
            'Price change verification FAILED.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Product ID: ' || V_PRODUCT_ID);

    DBMS_OUTPUT.PUT_LINE(
        'Earlier average price: ' ||
        TO_CHAR(V_EARLIER_PRICE, 'FM999999990.000000')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Later average price: ' ||
        TO_CHAR(V_LATER_PRICE, 'FM999999990.000000')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Function price change: ' ||
        TO_CHAR(V_FUNCTION_CHANGE, 'FM999999990.000000')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected price change: ' ||
        TO_CHAR(V_EXPECTED_CHANGE, 'FM999999990.000000')
    );

END;
/