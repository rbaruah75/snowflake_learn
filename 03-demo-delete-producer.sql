--The following step must be run while logged into the provider account.
--We delete some of the rows from the PROSPECTS table. The following DELETE command will affect 29,752 rows.
USE DATABASE demo_sharing;
DELETE FROM PROSPECTS WHERE C_MKTSEGMENT = 'AUTOMOBILE';

--Let us find out the new row count in the table. This should result in 120,248 being returned. 
SELECT COUNT(*) FROM PROSPECTS;