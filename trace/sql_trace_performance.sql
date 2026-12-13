/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: SQL Performance Monitoring

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('SQL PERFORMANCE MONITORING');

    DBMS_SESSION.SESSION_TRACE_ENABLE(
        WAITS => TRUE,
        BINDS => TRUE
    );

    DBMS_OUTPUT.PUT_LINE(
        'SQL tracing enabled successfully.'
    );
END;
/

-- Execute project queries and procedures here
-- while tracing is enabled.

BEGIN
    DBMS_SESSION.SESSION_TRACE_DISABLE;

    DBMS_OUTPUT.PUT_LINE(
        'SQL tracing disabled successfully.'
    );
END;
/