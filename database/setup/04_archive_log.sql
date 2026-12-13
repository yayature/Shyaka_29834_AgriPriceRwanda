
/*
  Project: AgriPrice Rwanda
  Student: Shyaka Ntaganda Yannick
  Student ID: 29834
  Group: D
  Task: Phase III - Enable ARCHIVELOG Mode

  IMPORTANT:
  ARCHIVELOG is a CDB-level setting, not a PDB-level setting.
  A PDB cannot independently enable ARCHIVELOG mode.
  All PDBs share the logging mode of their container database.
  Enabling this mode requires restarting the entire CDB.

  Execute the commands below as SYSDBA from SQL*Plus.
  These commands are for a local installation only.
*/

-- Configure the Fast Recovery Area
ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE = 5G SCOPE=BOTH;

ALTER SYSTEM SET DB_RECOVERY_FILE_DEST = 'C:\APP\FRA' SCOPE=BOTH;

-- Shut down the database
SHUTDOWN IMMEDIATE;

-- Start the database in MOUNT mode
STARTUP MOUNT;

-- Enable ARCHIVELOG mode
ALTER DATABASE ARCHIVELOG;

-- Open the database
ALTER DATABASE OPEN;

-- Verify archive logging mode
ARCHIVE LOG LIST;

SELECT LOG_MODE
FROM V$DATABASE;
