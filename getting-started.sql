CREATE DATABASE sf_hello_world;
create schema sf_learn

CREATE TABLE customer
(
  Customer_ID NUMBER,
  Name STRING,
  Address STRING,
  City STRING,
  Zip STRING,
  Country STRING

);

--sample data for the table above is present in AWS S3 at
-- https://snowpro-core-getting-started.s3.amazonaws.com/customers.csv

https://blobstoragerajib1.blob.core.windows.net/snowflake/customers.csv

COPY INTO SF_HELLO_WORLD.SF_LEARN.CUSTOMER
  FROM https://blobstoragerajib1.blob.core.windows.net/snowflake/customers.csv
  FILE_FORMAT = (TYPE = csv FIELD_DELIMITER = ',' FIELD_OPTIONALLY_ENCLOSED_BY = '"' SKIP_HEADER = 1);

SELECT * FROM sf_learn.customer;
SELECT COUNT(*) FROM sf_learn.customer;

CREATE OR REPLACE STAGE my_azure_stage
  URL = 'azure://blobstoragerajib1.blob.core.windows.net/snowflake'
  CREDENTIALS = (AZURE_SAS_TOKEN = 'sp=rl&st=2026-03-03T18:30:19Z&se=2026-05-04T01:45:19Z&spr=https&sv=2024-11-04&sr=c&sig=u2cL%2FOtJ1OiGCFbxRY2JqxLNwozO%2B2bheRj%2BVQ5erQA%3D');

COPY INTO sf_learn.customer
FROM @my_azure_stage/customers.csv
FILE_FORMAT = (
    TYPE = 'CSV'
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    SKIP_HEADER = 1
    NULL_IF = ('NULL', 'null', '')
    EMPTY_FIELD_AS_NULL = TRUE
);  

LIST @my_azure_stage;

SELECT * FROM TABLE(INFORMATION_SCHEMA.COPY_HISTORY(
    TABLE_NAME => 'CUSTOMER',
    START_TIME => DATEADD(HOURS, -2, CURRENT_TIMESTAMP())
));

SELECT * FROM sf_learn.customer;

LIST @my_azure_stage/snowflake/;

MERGE INTO customer t
USING (
    SELECT $1 AS customer_id, $2 AS first_name, $3 AS last_name, $4 AS email
    FROM @my_azure_stage/customers.csv
    (FILE_FORMAT => (TYPE='CSV' SKIP_HEADER=1))
) s
ON t.customer_id = s.customer_id
WHEN MATCHED THEN
    UPDATE SET
        t.first_name  = s.first_name,
        t.last_name   = s.last_name,
        t.email       = s.email
WHEN NOT MATCHED THEN
    INSERT (customer_id, first_name, last_name, email)
    VALUES (s.customer_id, s.first_name, s.last_name, s.email);


