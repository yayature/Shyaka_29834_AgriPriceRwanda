
/*
    Function: FN_VALIDATE_PRICE_RECORD

    Purpose:
    Checks whether a market price record has valid
    associated product-price data.

    Parameters:
    P_RECORD_ID - Market price record ID to validate.

    Returns:
    1 - Valid price record.
    0 - Invalid or incomplete price record.

    Validation:
    1. Checks whether RECORD_ID exists in MARKET_PRICE_RECORD.
    2. Checks whether associated PRODUCT_PRICE data exists.
    3. Checks whether PRODUCT_ID and OBSERVED_PRICE are valid.
*/

CREATE OR REPLACE FUNCTION FN_VALIDATE_PRICE_RECORD (
    P_RECORD_ID IN NUMBER
)
RETURN NUMBER
IS
    V_RECORD_COUNT NUMBER;
    V_VALID_COUNT  NUMBER;
BEGIN

    -- Step 1: Check whether the market price record exists.
    SELECT COUNT(*)
    INTO V_RECORD_COUNT
    FROM MARKET_PRICE_RECORD
    WHERE RECORD_ID = P_RECORD_ID;

    IF V_RECORD_COUNT = 0 THEN
        RETURN 0;
    END IF;

    -- Step 2: Check for valid associated product-price data.
    SELECT COUNT(*)
    INTO V_VALID_COUNT
    FROM PRODUCT_PRICE
    WHERE RECORD_ID = P_RECORD_ID
      AND PRODUCT_ID IS NOT NULL
      AND OBSERVED_PRICE IS NOT NULL
      AND OBSERVED_PRICE > 0;

    -- Step 3: Return the validation result.
    IF V_VALID_COUNT > 0 THEN
        RETURN 1;
    ELSE
        RETURN 0;
    END IF;

END FN_VALIDATE_PRICE_RECORD;
/
