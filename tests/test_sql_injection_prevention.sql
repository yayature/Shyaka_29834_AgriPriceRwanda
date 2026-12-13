/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: SQL Injection Prevention

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_TABLE_NAME VARCHAR2(200);
    V_SAFE_NAME  VARCHAR2(200);
BEGIN
    DBMS_OUTPUT.PUT_LINE('SQL INJECTION PREVENTION TEST');

    -- Test 1: Valid table name
    V_TABLE_NAME := 'PRODUCTS';

    BEGIN
        V_SAFE_NAME := DBMS_ASSERT.SIMPLE_SQL_NAME(
            V_TABLE_NAME
        );

        DBMS_OUTPUT.PUT_LINE(
            'Valid identifier accepted: ' || V_SAFE_NAME
        );
    END;

    -- Test 2: Malicious input
    V_TABLE_NAME := 'PRODUCTS; DROP TABLE PRODUCTS';

    BEGIN
        V_SAFE_NAME := DBMS_ASSERT.SIMPLE_SQL_NAME(
            V_TABLE_NAME
        );

        DBMS_OUTPUT.PUT_LINE(
            'Input accepted: ' || V_SAFE_NAME
        );

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE(
                'Malicious identifier rejected successfully.'
            );
    END;
END;
/