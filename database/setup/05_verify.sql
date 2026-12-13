
/*
  Project: AgriPrice Rwanda
  Student: Shyaka Ntaganda Yannick
  Student ID: 29834
  Group: D
  Task: Phase III - Database Verification

  Execute as SYSDBA using SQL*Plus.
*/

-- ==========================================
-- 1. Verify CDB and ARCHIVELOG mode
-- ==========================================

SHOW CON_NAME;

SELECT NAME, DB_UNIQUE_NAME, LOG_MODE
FROM V$DATABASE;

ARCHIVE LOG LIST;

-- ==========================================
-- 2. Verify project PDB status
-- ==========================================

SHOW PDBS;

SELECT NAME, OPEN_MODE, RESTRICTED
FROM V$PDBS
WHERE NAME = 'GROUPD_29834_YANNICK_AGRI_DB';

-- ==========================================
-- 3. Switch to the project PDB
-- ==========================================

ALTER SESSION SET CONTAINER = GROUPD_29834_YANNICK_AGRI_DB;

SHOW CON_NAME;

-- ==========================================
-- 4. Verify administrator account
-- ==========================================

SELECT USERNAME, ACCOUNT_STATUS,
       DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'YANNICK_ADMIN';

-- Verify administrator role
SELECT GRANTEE, GRANTED_ROLE
FROM DBA_ROLE_PRIVS
WHERE GRANTEE = 'YANNICK_ADMIN';

-- Verify unlimited tablespace quotas
SELECT TABLESPACE_NAME, MAX_BYTES
FROM DBA_TS_QUOTAS
WHERE USERNAME = 'YANNICK_ADMIN';

-- ==========================================
-- 5. Verify permanent tablespaces
-- ==========================================

SELECT TABLESPACE_NAME, FILE_NAME,
       ROUND(BYTES / 1024 / 1024, 2) AS SIZE_MB,
       AUTOEXTENSIBLE,
       ROUND(MAXBYTES / 1024 / 1024, 2) AS MAX_SIZE_MB,
       ROUND(INCREMENT_BY * BLOCK_SIZE / 1024 / 1024, 2) AS NEXT_EXTENT_MB
FROM DBA_DATA_FILES
JOIN DBA_TABLESPACES USING (TABLESPACE_NAME)
WHERE TABLESPACE_NAME IN ('AGRI_DATA', 'AGRI_IDX');

-- ==========================================
-- 6. Verify temporary tablespace
-- ==========================================

SELECT TABLESPACE_NAME, FILE_NAME,
       ROUND(BYTES / 1024 / 1024, 2) AS SIZE_MB,
       AUTOEXTENSIBLE,
       ROUND(MAXBYTES / 1024 / 1024, 2) AS MAX_SIZE_MB,
       ROUND(INCREMENT_BY * BLOCK_SIZE / 1024 / 1024, 2) AS NEXT_EXTENT_MB
FROM DBA_TEMP_FILES
JOIN DBA_TABLESPACES USING (TABLESPACE_NAME)
WHERE TABLESPACE_NAME = 'AGRI_TEMP';
