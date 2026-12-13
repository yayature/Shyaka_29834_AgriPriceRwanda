
/*
  Project: AgriPrice Rwanda
  Student: Shyaka Ntaganda Yannick
  Student ID: 29834
  Group: D
  Task: Phase III - Create Pluggable Database

  Execute as SYSDBA from CDB$ROOT.
*/

-- Create the project Pluggable Database
CREATE PLUGGABLE DATABASE GROUPD_29834_YANNICK_AGRI_DB
    ADMIN USER YANNICK_ADMIN
    IDENTIFIED BY yannick
    ROLES = (DBA)
    FILE_NAME_CONVERT = (
        'C:\APP\ORADATA\ORCL\PDBSEED\',
        'C:\APP\ORADATA\ORCL\GROUPD_29834_YANNICK_AGRI_DB\'
    );

-- Open the project PDB
ALTER PLUGGABLE DATABASE GROUPD_29834_YANNICK_AGRI_DB OPEN;

-- Save its open state so it opens after database restart
ALTER PLUGGABLE DATABASE GROUPD_29834_YANNICK_AGRI_DB SAVE STATE;
