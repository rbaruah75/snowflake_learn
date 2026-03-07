--The following steps must be run while logged into the consumer account.
--Please note that we will use the ACCOUNTADMIN role to perform the following steps. It is possible to grant IMPORT SHARE privileges to another role, which can then consume a share instead of ACCOUNTADMIN.

--To consume shared data, you must create a database on the share. The step requires knowledge of the provider account name. Please follow step 7 to determine the producer account name.
USE ROLE ACCOUNTADMIN;
CREATE DATABASE Marketing_RO FROM SHARE <provider_account_name >.shr_prospects;

--After the database has been created, you can query the table just like any other table in your system.
SELECT * FROM Marketing_RO.public.PROSPECTS;
--Let us count the number of rows in the table because, in the following steps, we will delete some rows on the provider and validate if the change is reflected on the consumer.
SELECT COUNT(*) FROM Marketing_RO.public.PROSPECTS;