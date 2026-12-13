
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Enforce employee modification rules

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

CREATE OR REPLACE PROCEDURE PRC_ENFORCE_EMPLOYEE_RULE (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION  IN VARCHAR2
)
IS
    V_DAY_STATUS VARCHAR2(10);
BEGIN
    V_DAY_STATUS := FN_CHECK_RESTRICTED_DAY(TRUNC(SYSDATE));

    IF V_DAY_STATUS IN ('WEEKDAY', 'HOLIDAY') THEN

        PRC_LOG_AUDIT(
            P_TABLE_NAME,
            P_OPERATION,
            'DENIED'
        );

        RAISE_APPLICATION_ERROR(
            -20020,
            'Operation denied: Employees cannot '
            || P_OPERATION || ' records on '
            || V_DAY_STATUS || ' dates.'
        );

    ELSE

        PRC_LOG_AUDIT(
            P_TABLE_NAME,
            P_OPERATION,
            'ALLOWED'
        );

    END IF;
END;
/
