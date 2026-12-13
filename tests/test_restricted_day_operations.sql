/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Restricted Day Testing

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('RESTRICTED DAY TESTING');

    FOR R IN (
        SELECT
            HOLIDAY_DATE,
            HOLIDAY_NAME
        FROM HOLIDAYS
        ORDER BY HOLIDAY_DATE
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            R.HOLIDAY_NAME || ' - ' ||
            TO_CHAR(R.HOLIDAY_DATE, 'DD-MON-YYYY')
        );
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Holiday records displayed successfully.');
END;
/