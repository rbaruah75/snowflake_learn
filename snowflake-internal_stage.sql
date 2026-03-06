USE DATABASE dev_lnd;
USE SCHEMA sf_learn;

CREATE TABLE LU_Airport
(
Airline_ID Number,
Airline_Description String
);

CREATE OR REPLACE STAGE LU_Airport_CSV_Stage
  FILE_FORMAT = (TYPE = csv FIELD_DELIMITER = ',' FIELD_OPTIONALLY_ENCLOSED_BY = '"' SKIP_HEADER = 1);

--This next step must be run through SnowSQL. 

list @LU_Airport_CSV_Stage

-- run the following in snoqsql to create the internal stage

USE DATABASE dev_lnd;
-- PUT 'file:///<PATH>/L_AIRPORT_ID.csv' @LU_Airport_CSV_Stage;
PUT 'file:///C:/all info/Projects/snowflake_learning/L_AIRPORT_ID.csv' @LU_Airport_CSV_Stage;


--Please remember that the previous step’s <PATH> placeholder needs to be updated with the path to the L_AIRPORT_ID.csv file you just uploaded. Also, remember to use forwards slashes instead of backslashes when creating the route. It follows then that if you’re operating on a PC running Windows, and the file is located in the C:\Users\smith\ L_AIRPORT_ID.csv, then you’ll need to specify the C:/Users/smith/ L_AIRPORT_ID.csv in the PUT statement.


LIST @LU_Airport_CSV_Stage;

COPY INTO sf_learn.lu_airport
from @LU_Airport_CSV_Stage;

select * from sf_learn.lu_airport;

list @lu_airport

CREATE TABLE LU_City_Market
(
City_Market_ID Number,
City_Market_Description String
);

list @LU_CITY_MARKET

select * from DEV_LND.SF_LEARN.LU_CITY_MARKET

CREATE TABLE flight_data_json
(
json_data VARIANT
);

