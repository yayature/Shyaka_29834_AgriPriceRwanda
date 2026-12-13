/*
 Project: AgriPrice Rwanda
 Phase: VI - Advanced Programming and Auditing
 Task: Statement Level Employee Restrictions

 Name: Shyaka Ntaganda Yannick
 Student ID: 29834
 Group: D
*/

CREATE OR REPLACE TRIGGER TRG_EMPLOYEE_STMT_RESTRICTION
BEFORE INSERT OR UPDATE OR DELETE
ON EMPLOYEES
BEGIN
    PRC_ENFORCE_EMPLOYEE_RULE(
        'EMPLOYEES',
        CASE
            WHEN INSERTING THEN 'INSERT'
            WHEN UPDATING THEN 'UPDATE'
            WHEN DELETING THEN 'DELETE'
        END
    );
END;
/