/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Employee Modification Rule Testing

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

DECLARE
    V_EMPLOYEE_ID NUMBER;
BEGIN
    SAVEPOINT TEST_START;

    DBMS_OUTPUT.PUT_LINE('EMPLOYEE MODIFICATION TEST');

    SELECT MIN(EMPLOYEE_ID)
    INTO V_EMPLOYEE_ID
    FROM EMPLOYEES;

    IF V_EMPLOYEE_ID IS NOT NULL THEN
        BEGIN
            UPDATE EMPLOYEES
            SET EMPLOYEE_ID = EMPLOYEE_ID
            WHERE EMPLOYEE_ID = V_EMPLOYEE_ID;

            DBMS_OUTPUT.PUT_LINE(
                'UPDATE operation was accepted.'
            );

        EXCEPTION
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE(
                    'UPDATE operation restricted: ' || SQLERRM
                );
        END;
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'No employee records available for testing.'
        );
    END IF;

    ROLLBACK TO TEST_START;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO TEST_START;
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
END;
/