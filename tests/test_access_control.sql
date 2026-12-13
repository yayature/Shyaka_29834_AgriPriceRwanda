/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Access Control Testing

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('ACCESS CONTROL TESTING');

    DBMS_OUTPUT.PUT_LINE(
        'Current database user: ' || USER
    );

    DBMS_OUTPUT.PUT_LINE(
        'Database privileges:'
    );

    FOR R IN (
        SELECT PRIVILEGE
        FROM USER_SYS_PRIVS
        ORDER BY PRIVILEGE
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(R.PRIVILEGE);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Assigned roles:');

    FOR R IN (
        SELECT GRANTED_ROLE
        FROM USER_ROLE_PRIVS
        ORDER BY GRANTED_ROLE
    )
    LOOP
        DBMS_OUTPUT.PUT_LINE(R.GRANTED_ROLE);
    END LOOP;
END;
/