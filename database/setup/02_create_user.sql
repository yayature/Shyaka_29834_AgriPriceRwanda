
/*
  Project: AgriPrice Rwanda
  Student: Shyaka Ntaganda Yannick
  Student ID: 29834
  Group: D
  Task: Phase III - Configure PDB Administrator

  Note:
  YANNICK_ADMIN was created during PDB creation
  in 01_create_pdb.sql.
  
  Execute as SYSDBA after creating the tablespaces.
*/

-- Switch to the project PDB
ALTER SESSION SET CONTAINER = GROUPD_29834_YANNICK_AGRI_DB;

-- Configure administrator default tablespaces
ALTER USER YANNICK_ADMIN
    DEFAULT TABLESPACE AGRI_DATA
    TEMPORARY TABLESPACE AGRI_TEMP;

-- Grant unlimited quota on the data tablespace
ALTER USER YANNICK_ADMIN QUOTA UNLIMITED ON AGRI_DATA;

-- Grant unlimited quota on the index tablespace
ALTER USER YANNICK_ADMIN QUOTA UNLIMITED ON AGRI_IDX;
