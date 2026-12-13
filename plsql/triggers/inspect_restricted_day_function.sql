
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Inspect restricted-day function

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET LINESIZE 200;
SET PAGESIZE 200;

SELECT LINE, TEXT
FROM USER_SOURCE
WHERE NAME = 'FN_CHECK_RESTRICTED_DAY'
AND TYPE = 'FUNCTION'
ORDER BY LINE;
