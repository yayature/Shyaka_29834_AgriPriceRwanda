
/*
    Package Body: PKG_AGRIPRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL

    Purpose:
    Implements the public procedures and functions
    declared in PKG_AGRIPRICE.

    Bulk Processing:
    Uses an explicit cursor and BULK COLLECT to
    validate price records belonging to one market.

    Transaction Control:
    COMMIT and ROLLBACK are controlled by the caller.
*/

CREATE OR REPLACE PACKAGE BODY PKG_AGRIPRICE
IS

    -- =========================================
    -- PRIVATE HELPER PROCEDURE
    -- Accessible only inside this package body.
    -- =========================================

    PROCEDURE PRC_CHECK_RECORD_VALIDITY
    (
        P_RECORD_ID IN MARKET_PRICE_RECORD.RECORD_ID%TYPE,
        P_IS_VALID OUT NUMBER
    )
    IS
        V_VALID_COUNT NUMBER;
    BEGIN
        -- Check for valid associated product-price data.
        SELECT COUNT(*)
        INTO V_VALID_COUNT
        FROM PRODUCT_PRICE
        WHERE RECORD_ID = P_RECORD_ID
          AND PRODUCT_ID IS NOT NULL
          AND OBSERVED_PRICE IS NOT NULL
          AND OBSERVED_PRICE > 0;

        IF V_VALID_COUNT > 0 THEN
            P_IS_VALID := 1;
        ELSE
            P_IS_VALID := 0;
        END IF;

    EXCEPTION
        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20071,
                'Invalid value during price record validation.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20072,
                'Unable to check price record validity: ' || SQLERRM
            );
    END PRC_CHECK_RECORD_VALIDITY;


    -- =========================================
    -- PUBLIC PROCEDURES
    -- =========================================

    PROCEDURE PRC_CREATE_PRICE_RECORD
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
        P_RECORD_ID := NULL;

        -- Check whether the market exists.
        SELECT COUNT(*)
        INTO V_MARKET_COUNT
        FROM MARKET
        WHERE MARKET_ID = P_MARKET_ID;

        IF V_MARKET_COUNT = 0 THEN
            RAISE EX_INVALID_MARKET;
        END IF;

        -- Create the market price record.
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
            'Price record created successfully. Record ID: '
            || P_RECORD_ID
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


    PROCEDURE PRC_ADD_PRODUCT_PRICE
    (
        P_RECORD_ID IN PRODUCT_PRICE.RECORD_ID%TYPE,
        P_PRODUCT_ID IN PRODUCT_PRICE.PRODUCT_ID%TYPE,
        P_OBSERVED_PRICE IN PRODUCT_PRICE.OBSERVED_PRICE%TYPE
    )
    IS
        V_RECORD_COUNT NUMBER;
        V_PRODUCT_COUNT NUMBER;

        EX_INVALID_RECORD EXCEPTION;
        EX_INVALID_PRODUCT EXCEPTION;
        EX_INVALID_PRICE EXCEPTION;
    BEGIN
        -- Check whether the market price record exists.
        SELECT COUNT(*)
        INTO V_RECORD_COUNT
        FROM MARKET_PRICE_RECORD
        WHERE RECORD_ID = P_RECORD_ID;

        IF V_RECORD_COUNT = 0 THEN
            RAISE EX_INVALID_RECORD;
        END IF;

        -- Check whether the product exists.
        SELECT COUNT(*)
        INTO V_PRODUCT_COUNT
        FROM PRODUCT
        WHERE PRODUCT_ID = P_PRODUCT_ID;

        IF V_PRODUCT_COUNT = 0 THEN
            RAISE EX_INVALID_PRODUCT;
        END IF;

        -- Validate the observed price.
        IF P_OBSERVED_PRICE IS NULL OR P_OBSERVED_PRICE < 0 THEN
            RAISE EX_INVALID_PRICE;
        END IF;

        -- Insert the product price.
        INSERT INTO PRODUCT_PRICE
        (
            RECORD_ID,
            PRODUCT_ID,
            OBSERVED_PRICE
        )
        VALUES
        (
            P_RECORD_ID,
            P_PRODUCT_ID,
            P_OBSERVED_PRICE
        );

        DBMS_OUTPUT.PUT_LINE(
            'Product price added successfully.'
        );

    EXCEPTION
        WHEN EX_INVALID_RECORD THEN
            RAISE_APPLICATION_ERROR(
                -20011,
                'Invalid record ID. The market price record does not exist.'
            );

        WHEN EX_INVALID_PRODUCT THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'Invalid product ID. The specified product does not exist.'
            );

        WHEN EX_INVALID_PRICE THEN
            RAISE_APPLICATION_ERROR(
                -20013,
                'Invalid observed price. Price must be zero or greater.'
            );

        WHEN DUP_VAL_ON_INDEX THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'This product already has a price in the specified record.'
            );

        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20015,
                'Invalid value supplied for the product price.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20016,
                'Unable to add product price: ' || SQLERRM
            );
    END PRC_ADD_PRODUCT_PRICE;


    PROCEDURE PRC_UPDATE_PRODUCT_PRICE
    (
        P_PRODUCT_PRICE_ID IN PRODUCT_PRICE.PRODUCT_PRICE_ID%TYPE,
        P_OBSERVED_PRICE IN OUT PRODUCT_PRICE.OBSERVED_PRICE%TYPE
    )
    IS
        V_PRICE_COUNT NUMBER;

        EX_INVALID_PRICE_ID EXCEPTION;
        EX_INVALID_PRICE EXCEPTION;
    BEGIN
        -- Validate the new price.
        IF P_OBSERVED_PRICE IS NULL OR P_OBSERVED_PRICE < 0 THEN
            RAISE EX_INVALID_PRICE;
        END IF;

        -- Check whether the product price exists.
        SELECT COUNT(*)
        INTO V_PRICE_COUNT
        FROM PRODUCT_PRICE
        WHERE PRODUCT_PRICE_ID = P_PRODUCT_PRICE_ID;

        IF V_PRICE_COUNT = 0 THEN
            RAISE EX_INVALID_PRICE_ID;
        END IF;

        -- Normalize the price to four decimal places.
        P_OBSERVED_PRICE := ROUND(P_OBSERVED_PRICE, 4);

        -- Update the existing product price.
        UPDATE PRODUCT_PRICE
        SET OBSERVED_PRICE = P_OBSERVED_PRICE
        WHERE PRODUCT_PRICE_ID = P_PRODUCT_PRICE_ID;

        DBMS_OUTPUT.PUT_LINE(
            'Product price updated successfully. New price: '
            || P_OBSERVED_PRICE
        );

    EXCEPTION
        WHEN EX_INVALID_PRICE_ID THEN
            RAISE_APPLICATION_ERROR(
                -20021,
                'Invalid product price ID. The price record does not exist.'
            );

        WHEN EX_INVALID_PRICE THEN
            RAISE_APPLICATION_ERROR(
                -20022,
                'Invalid observed price. Price must be zero or greater.'
            );

        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20023,
                'Invalid value supplied for the product price.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20024,
                'Unable to update product price: ' || SQLERRM
            );
    END PRC_UPDATE_PRODUCT_PRICE;


    PROCEDURE PRC_DELETE_PRICE_RECORD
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
        -- Dependent rows are handled by the existing
        -- foreign-key cascade rules.
        DELETE FROM MARKET_PRICE_RECORD
        WHERE RECORD_ID = P_RECORD_ID;

        DBMS_OUTPUT.PUT_LINE(
            'Price record deleted successfully. Record ID: '
            || P_RECORD_ID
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


    -- =========================================
    -- PUBLIC BULK VALIDATION PROCEDURE
    -- Explicit cursor + BULK COLLECT
    -- =========================================

    PROCEDURE PRC_VALIDATE_MARKET_RECORDS
    (
        P_MARKET_ID IN MARKET_PRICE_RECORD.MARKET_ID%TYPE
    )
    IS
        V_MARKET_COUNT NUMBER;
        V_VALID_RESULT NUMBER;
        V_TOTAL_RECORDS NUMBER := 0;

        EX_INVALID_MARKET EXCEPTION;

        -- Collection for holding multiple record IDs.
        TYPE T_RECORD_IDS IS TABLE OF
            MARKET_PRICE_RECORD.RECORD_ID%TYPE;

        V_RECORD_IDS T_RECORD_IDS;

        -- Explicit cursor for the selected market.
        CURSOR CUR_MARKET_RECORDS IS
            SELECT RECORD_ID
            FROM MARKET_PRICE_RECORD
            WHERE MARKET_ID = P_MARKET_ID
            ORDER BY RECORD_ID;

    BEGIN
        -- Check whether the market exists.
        SELECT COUNT(*)
        INTO V_MARKET_COUNT
        FROM MARKET
        WHERE MARKET_ID = P_MARKET_ID;

        IF V_MARKET_COUNT = 0 THEN
            RAISE EX_INVALID_MARKET;
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'Starting validation for Market ID: ' || P_MARKET_ID
        );

        -- Open the explicit cursor.
        OPEN CUR_MARKET_RECORDS;

        LOOP
            -- Fetch up to 50 records at a time.
            FETCH CUR_MARKET_RECORDS
            BULK COLLECT INTO V_RECORD_IDS
            LIMIT 50;

            -- Stop when no more records are available.
            EXIT WHEN V_RECORD_IDS.COUNT = 0;

            -- Validate each record in the current batch.
            FOR I IN 1 .. V_RECORD_IDS.COUNT
            LOOP
                PRC_CHECK_RECORD_VALIDITY(
                    V_RECORD_IDS(I),
                    V_VALID_RESULT
                );

                V_TOTAL_RECORDS := V_TOTAL_RECORDS + 1;

                IF V_VALID_RESULT = 1 THEN
                    DBMS_OUTPUT.PUT_LINE(
                        'Record ID ' || V_RECORD_IDS(I) || ': VALID'
                    );
                ELSE
                    DBMS_OUTPUT.PUT_LINE(
                        'Record ID ' || V_RECORD_IDS(I) || ': INVALID'
                    );
                END IF;
            END LOOP;
        END LOOP;

        CLOSE CUR_MARKET_RECORDS;

        DBMS_OUTPUT.PUT_LINE(
            'Total records checked: ' || V_TOTAL_RECORDS
        );

        DBMS_OUTPUT.PUT_LINE(
            'Market validation completed.'
        );

    EXCEPTION
        WHEN EX_INVALID_MARKET THEN
            IF CUR_MARKET_RECORDS%ISOPEN THEN
                CLOSE CUR_MARKET_RECORDS;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20073,
                'Invalid market ID. The specified market does not exist.'
            );

        WHEN OTHERS THEN
            IF CUR_MARKET_RECORDS%ISOPEN THEN
                CLOSE CUR_MARKET_RECORDS;
            END IF;

            RAISE_APPLICATION_ERROR(
                -20074,
                'Unable to validate market records: ' || SQLERRM
            );
    END PRC_VALIDATE_MARKET_RECORDS;


    -- =========================================
    -- PUBLIC FUNCTIONS
    -- =========================================

    FUNCTION FN_GET_AVG_PRODUCT_PRICE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
    )
    RETURN NUMBER
    IS
        V_AVG_PRICE NUMBER;
        V_PRODUCT_COUNT NUMBER;

        EX_INVALID_PRODUCT EXCEPTION;
    BEGIN
        -- Check whether the product exists.
        SELECT COUNT(*)
        INTO V_PRODUCT_COUNT
        FROM PRODUCT
        WHERE PRODUCT_ID = P_PRODUCT_ID;

        IF V_PRODUCT_COUNT = 0 THEN
            RAISE EX_INVALID_PRODUCT;
        END IF;

        -- Calculate the average observed price.
        SELECT AVG(OBSERVED_PRICE)
        INTO V_AVG_PRICE
        FROM PRODUCT_PRICE
        WHERE PRODUCT_ID = P_PRODUCT_ID;

        RETURN V_AVG_PRICE;

    EXCEPTION
        WHEN EX_INVALID_PRODUCT THEN
            RAISE_APPLICATION_ERROR(
                -20041,
                'Invalid product ID. The specified product does not exist.'
            );

        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20042,
                'Invalid value supplied when calculating average price.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20043,
                'Unable to calculate average product price: ' || SQLERRM
            );
    END FN_GET_AVG_PRODUCT_PRICE;


    FUNCTION FN_GET_LATEST_PRODUCT_PRICE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
    )
    RETURN NUMBER
    IS
        V_LATEST_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
        V_PRODUCT_COUNT NUMBER;

        EX_INVALID_PRODUCT EXCEPTION;
    BEGIN
        -- Check whether the product exists.
        SELECT COUNT(*)
        INTO V_PRODUCT_COUNT
        FROM PRODUCT
        WHERE PRODUCT_ID = P_PRODUCT_ID;

        IF V_PRODUCT_COUNT = 0 THEN
            RAISE EX_INVALID_PRODUCT;
        END IF;

        -- Retrieve the most recent observed price.
        SELECT OBSERVED_PRICE
        INTO V_LATEST_PRICE
        FROM (
            SELECT PP.OBSERVED_PRICE
            FROM PRODUCT_PRICE PP
            JOIN MARKET_PRICE_RECORD MPR
                ON PP.RECORD_ID = MPR.RECORD_ID
            WHERE PP.PRODUCT_ID = P_PRODUCT_ID
              AND PP.OBSERVED_PRICE IS NOT NULL
            ORDER BY MPR.PRICE_DATE DESC,
                     PP.PRODUCT_PRICE_ID DESC
        )
        WHERE ROWNUM = 1;

        RETURN V_LATEST_PRICE;

    EXCEPTION
        WHEN EX_INVALID_PRODUCT THEN
            RAISE_APPLICATION_ERROR(
                -20051,
                'Invalid product ID. The specified product does not exist.'
            );

        WHEN NO_DATA_FOUND THEN
            RETURN NULL;

        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20052,
                'Invalid value supplied when retrieving the latest product price.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20053,
                'Unable to retrieve latest product price: ' || SQLERRM
            );
    END FN_GET_LATEST_PRODUCT_PRICE;


    FUNCTION FN_GET_PRICE_CHANGE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE,
        P_EARLIER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE,
        P_LATER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE
    )
    RETURN NUMBER
    IS
        V_EARLIER_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
        V_LATER_PRICE PRODUCT_PRICE.OBSERVED_PRICE%TYPE;
        V_PRODUCT_COUNT NUMBER;

        EX_INVALID_PRODUCT EXCEPTION;
        EX_INVALID_DATES EXCEPTION;
        EX_MISSING_PRICE EXCEPTION;
    BEGIN
        -- Check whether the product exists.
        SELECT COUNT(*)
        INTO V_PRODUCT_COUNT
        FROM PRODUCT
        WHERE PRODUCT_ID = P_PRODUCT_ID;

        IF V_PRODUCT_COUNT = 0 THEN
            RAISE EX_INVALID_PRODUCT;
        END IF;

        -- Validate the dates.
        IF P_EARLIER_DATE IS NULL
           OR P_LATER_DATE IS NULL
           OR P_EARLIER_DATE >= P_LATER_DATE THEN
            RAISE EX_INVALID_DATES;
        END IF;

        -- Get the average observed price on the earlier date.
        SELECT AVG(PP.OBSERVED_PRICE)
        INTO V_EARLIER_PRICE
        FROM PRODUCT_PRICE PP
        JOIN MARKET_PRICE_RECORD MPR
            ON PP.RECORD_ID = MPR.RECORD_ID
        WHERE PP.PRODUCT_ID = P_PRODUCT_ID
          AND MPR.PRICE_DATE = P_EARLIER_DATE;

        -- Get the average observed price on the later date.
        SELECT AVG(PP.OBSERVED_PRICE)
        INTO V_LATER_PRICE
        FROM PRODUCT_PRICE PP
        JOIN MARKET_PRICE_RECORD MPR
            ON PP.RECORD_ID = MPR.RECORD_ID
        WHERE PP.PRODUCT_ID = P_PRODUCT_ID
          AND MPR.PRICE_DATE = P_LATER_DATE;

        -- Ensure prices are available for both dates.
        IF V_EARLIER_PRICE IS NULL OR V_LATER_PRICE IS NULL THEN
            RAISE EX_MISSING_PRICE;
        END IF;

        -- Calculate the absolute price difference.
        RETURN V_LATER_PRICE - V_EARLIER_PRICE;

    EXCEPTION
        WHEN EX_INVALID_PRODUCT THEN
            RAISE_APPLICATION_ERROR(
                -20061,
                'Invalid product ID. The specified product does not exist.'
            );

        WHEN EX_INVALID_DATES THEN
            RAISE_APPLICATION_ERROR(
                -20062,
                'Invalid dates. Both dates are required and the later date must be after the earlier date.'
            );

        WHEN EX_MISSING_PRICE THEN
            RAISE_APPLICATION_ERROR(
                -20063,
                'Price information is missing for the product on one or both selected dates.'
            );

        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20064,
                'Invalid value supplied when calculating price change.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20065,
                'Unable to calculate price change: ' || SQLERRM
            );
    END FN_GET_PRICE_CHANGE;


    FUNCTION FN_VALIDATE_PRICE_RECORD
    (
        P_RECORD_ID IN NUMBER
    )
    RETURN NUMBER
    IS
        V_RECORD_COUNT NUMBER;
        V_VALID_RESULT NUMBER;
    BEGIN
        -- Check whether the market price record exists.
        SELECT COUNT(*)
        INTO V_RECORD_COUNT
        FROM MARKET_PRICE_RECORD
        WHERE RECORD_ID = P_RECORD_ID;

        IF V_RECORD_COUNT = 0 THEN
            RETURN 0;
        END IF;

        -- Use the private helper to validate associated data.
        PRC_CHECK_RECORD_VALIDITY(
            P_RECORD_ID,
            V_VALID_RESULT
        );

        RETURN V_VALID_RESULT;

    EXCEPTION
        WHEN VALUE_ERROR THEN
            RAISE_APPLICATION_ERROR(
                -20081,
                'Invalid value supplied when validating price record.'
            );

        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20082,
                'Unable to validate price record: ' || SQLERRM
            );
    END FN_VALIDATE_PRICE_RECORD;


END PKG_AGRIPRICE;
/
