/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Audit Logging Testing

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('AUDIT LOG TESTING');

    FOR R IN (
        SELECT
            TABLE_NAME,
            OPERATION_TYPE,
            USER_NAME,
            ACTION_DATE
        FROM AUDIT_LOG
        ORDER BY ACTION_DATE DESC
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Table: ' || R.TABLE_NAME ||
            ' | Operation: ' || R.OPERATION_TYPE ||
            ' | User: ' || R.USER_NAME ||
            ' | Date: ' ||
            TO_CHAR(R.ACTION_DATE, 'DD-MON-YYYY HH24:MI:SS')
        );
    END LOOP;
END;
/