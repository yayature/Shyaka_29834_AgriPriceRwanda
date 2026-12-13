/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Employee Audit Logging

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

CREATE OR REPLACE TRIGGER TRG_AUDIT_EMPLOYEES
AFTER INSERT OR UPDATE OR DELETE
ON EMPLOYEES
FOR EACH ROW
DECLARE
    V_OPERATION VARCHAR2(20);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    INSERT INTO AUDIT_LOG (
        TABLE_NAME,
        OPERATION_TYPE,
        USER_NAME,
        ACTION_DATE
    )
    VALUES (
        'EMPLOYEES',
        V_OPERATION,
        USER,
        SYSDATE
    );
END;
/