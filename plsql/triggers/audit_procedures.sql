
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Create audit logging procedure

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: A
*/

CREATE OR REPLACE PROCEDURE PRC_LOG_AUDIT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION  IN VARCHAR2,
    P_RESULT     IN VARCHAR2
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        DB_USER,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT)
    );

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
