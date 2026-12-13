
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Inspect audit logging procedure

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET LINESIZE 200;
SET PAGESIZE 200;

SELECT LINE, TEXT
FROM USER_SOURCE
WHERE NAME = 'PRC_LOG_AUDIT'
AND TYPE = 'PROCEDURE'
ORDER BY LINE;
