
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Verify existing triggers

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET LINESIZE 200;
SET PAGESIZE 100;

SELECT
    TRIGGER_NAME,
    TABLE_NAME,
    TRIGGER_TYPE,
    TRIGGERING_EVENT,
    STATUS
FROM USER_TRIGGERS
ORDER BY TABLE_NAME, TRIGGER_NAME;
