
/*
    Package: PKG_AGRIPRICE
    Student Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
    Project: AgriPrice Rwanda
    Course: Database Development with PL/SQL

    Purpose:
    Provides a centralized interface for market price
    record management, product price management,
    calculations, and validation.
*/

CREATE OR REPLACE PACKAGE PKG_AGRIPRICE
IS

    -- =========================================
    -- PUBLIC PROCEDURES
    -- =========================================

    PROCEDURE PRC_CREATE_PRICE_RECORD
    (
        P_MARKET_ID IN MARKET_PRICE_RECORD.MARKET_ID%TYPE,
        P_PRICE_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE,
        P_CURRENCY IN MARKET_PRICE_RECORD.CURRENCY%TYPE,
        P_RECORD_ID OUT MARKET_PRICE_RECORD.RECORD_ID%TYPE
    );

    PROCEDURE PRC_ADD_PRODUCT_PRICE
    (
        P_RECORD_ID IN PRODUCT_PRICE.RECORD_ID%TYPE,
        P_PRODUCT_ID IN PRODUCT_PRICE.PRODUCT_ID%TYPE,
        P_OBSERVED_PRICE IN PRODUCT_PRICE.OBSERVED_PRICE%TYPE
    );

    PROCEDURE PRC_UPDATE_PRODUCT_PRICE
    (
        P_PRODUCT_PRICE_ID IN PRODUCT_PRICE.PRODUCT_PRICE_ID%TYPE,
        P_OBSERVED_PRICE IN OUT PRODUCT_PRICE.OBSERVED_PRICE%TYPE
    );

    PROCEDURE PRC_DELETE_PRICE_RECORD
    (
        P_RECORD_ID IN MARKET_PRICE_RECORD.RECORD_ID%TYPE
    );

    -- Validates all price records belonging to one market.
    PROCEDURE PRC_VALIDATE_MARKET_RECORDS
    (
        P_MARKET_ID IN MARKET_PRICE_RECORD.MARKET_ID%TYPE
    );


    -- =========================================
    -- PUBLIC FUNCTIONS
    -- =========================================

    FUNCTION FN_GET_AVG_PRODUCT_PRICE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
    )
    RETURN NUMBER;

    FUNCTION FN_GET_LATEST_PRODUCT_PRICE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE
    )
    RETURN NUMBER;

    FUNCTION FN_GET_PRICE_CHANGE
    (
        P_PRODUCT_ID IN PRODUCT.PRODUCT_ID%TYPE,
        P_EARLIER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE,
        P_LATER_DATE IN MARKET_PRICE_RECORD.PRICE_DATE%TYPE
    )
    RETURN NUMBER;

    FUNCTION FN_VALIDATE_PRICE_RECORD
    (
        P_RECORD_ID IN NUMBER
    )
    RETURN NUMBER;

END PKG_AGRIPRICE;
/
