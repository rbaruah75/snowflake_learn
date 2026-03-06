-- create development databases if not already existing
CREATE DATABASE dev_lnd;
CREATE DATABASE dev_src_img;
CREATE DATABASE dev_int;
CREATE DATABASE dev_accs;

USE DATABASE dev_lnd;
create schema sf_learn

USE SCHEMA sf_learn;

CREATE TABLE Flight_Details
(
Flight_Date Date,
Airline_Code String ,
Airline_DOT_ID Number,
Airline_IATA_Code String,
Airline_Tail_Number String,
Airline_Flight_Number String,
Origin_Airport_ID Number,
Origin_Airport_SEQ_ID Number,
Origin_City_Market_ID Number,
Origin_Airport_Code String,
Origin_State_Code String,
Origin_State_FIPS Number,
Origin_Airport_WAC Number,
Destintation_Airport_ID Number,
Destintation_Airport_SEQ_ID Number,
Destintation_City_Market_ID Number,
Destination_Airport_Code String,
Dest_State_Code String,
Dest_State_FIPS Number,
Dest_Airport_WAC Number,
Departure_Time Number,
Departure_Delay_Duration Number,
Departure_Taxi_Duration Number,
Departure_Wheels_Off_Time Number,
Arrival_Wheels_On_Time Number,
Arrival_Taxi_Duration Number,
Arrival_Time Number,
Arrival_Delay Number,
Flight_Cancelled_Indicator String,
Flight_Cancellation_Code String,
Flight_Diverted_Indicator String,
Flight_Total_Duration Number,
Flight_In_Air_Duration Number,
Number_Of_Flights Number,
Total_Distance Number,
Carrier_Delay_Duration Number,
Weather_Delay_Duration Number,
NAS_Delay_Duration Number,
Security_Delay_Duration Number,
Late_Aircraft_Delay_Duration Number
);

CREATE OR REPLACE 
    STAGE flights_stage 
    URL = 'azure://blobstoragerajib1.blob.core.windows.net/snowflake' 
        CREDENTIALS = (
        AZURE_SAS_TOKEN = 'sp=rl&st=2026-03-03T18:30:19Z&se=2026-05-04T01:45:19Z&spr=https&sv=2024-11-04&sr=c&sig=u2cL%2FOtJ1OiGCFbxRY2JqxLNwozO%2B2bheRj%2BVQ5erQA%3D'
    )
    FILE_FORMAT = (
        type = 'CSV' 
        field_delimiter = ',' 
        field_optionally_enclosed_by = '"' 
        skip_header = 1
    );
    

-- CREATE OR REPLACE STAGE flights_stage
--   url='s3://ca-flight-data-daily/2020/06/01/'
--   file_format = (type = 'CSV' field_delimiter = ',' field_optionally_enclosed_by = '"' skip_header = 1);


LIST @flights_stage;

select $1, $2, $3 from @flights_stage LIMIT 10;


USE DATABASE dev_lnd;

COPY INTO Flight_Details
  FROM @flights_stage/flights_data_20200601.csv
 -- PATTERN = '.*[.]csv';
 
 
 SELECT * FROM Flight_Details;