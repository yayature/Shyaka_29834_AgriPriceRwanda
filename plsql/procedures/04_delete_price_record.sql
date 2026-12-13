
/*
    Procedure: PRC_DELETE_PRICE_RECORD
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL
*/

CREATE OR REPLACE PROCEDURE PRC_DELETE_PRICE_RECORD
(
    P_RECORD_ID IN MARKET_PRICE_RECORD.RECORD_ID%TYPE
)
IS
    V_RECORD_COUNT NUMBER;

    EX_INVALID_RECORD EXCEPTION;

BEGIN
    -- Check whether the market price record exists.
    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = P_RECORD_ID;

    IF V_RECORD_COUNT = 0 THEN
        RAISE EX_INVALID_RECORD;
    END IF;

    -- Delete the record.
    -- Related PRODUCT_PRICE and FOOD_PRICE_INDEX rows
    -- are deleted automatically by the CASCADE constraints.
    DELETE FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = P_RECORD_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Price record deleted successfully. Record ID: ' || P_RECORD_ID
    );

EXCEPTION
    WHEN EX_INVALID_RECORD THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Invalid record ID. The market price record does not exist.'
        );

    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Invalid value supplied for the record ID.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20033,
            'Unable to delete price record: ' || SQLERRM
        );
END PRC_DELETE_PRICE_RECORD;
/
