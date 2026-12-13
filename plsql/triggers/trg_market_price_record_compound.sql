
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Compound trigger for MARKET_PRICE_RECORD

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

CREATE OR REPLACE TRIGGER TRG_MARKET_PRICE_COMPOUND
FOR INSERT OR UPDATE OR DELETE
ON MARKET_PRICE_RECORD
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
        V_DAY_STATUS VARCHAR2(10);
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        V_DAY_STATUS := FN_CHECK_RESTRICTED_DAY(TRUNC(SYSDATE));

        IF V_DAY_STATUS IN ('WEEKDAY', 'HOLIDAY') THEN

            PRC_LOG_AUDIT(
                'MARKET_PRICE_RECORD',
                V_OPERATION,
                'DENIED'
            );

            RAISE_APPLICATION_ERROR(
                -20020,
                'Operation denied: Employees cannot '
                || V_OPERATION || ' records on '
                || V_DAY_STATUS || ' dates.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PRC_LOG_AUDIT(
            'MARKET_PRICE_RECORD',
            V_OPERATION,
            'ALLOWED'
        );
    END AFTER STATEMENT;

END TRG_MARKET_PRICE_COMPOUND;
/
