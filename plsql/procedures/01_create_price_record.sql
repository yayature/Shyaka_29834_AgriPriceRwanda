
/*
    Procedure: PRC_CREATE_PRICE_RECORD
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE PROCEDURE PRC_CREATE_PRICE_RECORD
(
    P_MARKET_ID IN MARKET_PRICE_RECORD.MARKET_ID%TYPE,
    P_PRICE_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE,
    P_CURRENCY IN MARKET_PRICE_RECORD.CURRENCY%TYPE,
    P_RECORD_ID OUT MARKET_PRICE_RECORD.RECORD_ID%TYPE
)
IS
    V_MARKET_COUNT NUMBER;
    EX_INVALID_MARKET EXCEPTION;
BEGIN
    -- Initialize the output parameter
    P_RECORD_ID := NULL;

    -- Check whether the market exists
    SELECT COUNT(*)
    INTO V_MARKET_COUNT
    FROM MARKET
    WHERE MARKET_ID = P_MARKET_ID;

    IF V_MARKET_COUNT = 0 THEN
        RAISE EX_INVALID_MARKET;
    END IF;

    -- Insert the new market price record
    INSERT INTO MARKET_PRICE_RECORD
    (
        MARKET_ID,
        PRICE_DATE,
        CURRENCY
    )
    VALUES
    (
        P_MARKET_ID,
        P_PRICE_DATE,
        P_CURRENCY
    )
    RETURNING RECORD_ID INTO P_RECORD_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Price record created successfully. Record ID: ' || P_RECORD_ID
    );

EXCEPTION
    WHEN EX_INVALID_MARKET THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Invalid market ID. The specified market does not exist.'
        );

    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'A price record already exists for this market and date.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Invalid value supplied for the price record.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Unable to create price record: ' || SQLERRM
        );
END PRC_CREATE_PRICE_RECORD;
/
