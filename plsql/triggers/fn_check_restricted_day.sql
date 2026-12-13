
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Create date-checking function

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

CREATE OR REPLACE FUNCTION FN_CHECK_RESTRICTED_DAY (
    P_CHECK_DATE IN DATE
)
RETURN VARCHAR2
IS
    V_HOLIDAY_COUNT NUMBER;
    V_DAY_NAME VARCHAR2(3);
BEGIN
    IF P_CHECK_DATE IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'A date must be provided.'
        );
    END IF;

    -- Check whether the date is a registered public holiday.
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE HOLIDAY_DATE >= TRUNC(P_CHECK_DATE)
      AND HOLIDAY_DATE < TRUNC(P_CHECK_DATE) + 1;

    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'HOLIDAY';
    END IF;

    -- Identify the day independently of database language settings.
    V_DAY_NAME := TO_CHAR(
        P_CHECK_DATE,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    IF V_DAY_NAME IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 'WEEKDAY';
    ELSE
        RETURN 'WEEKEND';
    END IF;
END;
/
