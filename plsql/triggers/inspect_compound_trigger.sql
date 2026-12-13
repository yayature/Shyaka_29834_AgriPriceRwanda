
/*
    Project: AgriPrice Rwanda
    Phase: VI - Advanced Programming and Auditing
    Task: Inspect compound trigger

    Name: Shyaka Ntaganda Yannick
    Student ID: 29834
    Group: D
*/

SET LINESIZE 200;
SET PAGESIZE 200;

SELECT LINE, TEXT
FROM USER_SOURCE
WHERE NAME = 'TRG_MARKET_PRICE_COMPOUND'
AND TYPE = 'TRIGGER'
ORDER BY LINE;
