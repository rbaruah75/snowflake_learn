use schema sf_learn;

CREATE OR REPLACE STAGE flights_json_stage
URL = 'azure://blobstoragerajib1.blob.core.windows.net/snowflake' 
        CREDENTIALS = (
        AZURE_SAS_TOKEN = 'sp=rl&st=2026-03-03T18:30:19Z&se=2026-05-04T01:45:19Z&spr=https&sv=2024-11-04&sr=c&sig=u2cL%2FOtJ1OiGCFbxRY2JqxLNwozO%2B2bheRj%2BVQ5erQA%3D'
    )
file_format = (type = 'JSON');

list @flights_json_stage

SELECT PARSE_JSON($1)
FROM @flights_json_stage (PATTERN => '.*\.json');

COPY INTO flight_data_json
FROM @flights_json_stage
PATTERN = '.*\.json';

SELECT json_data:flights FROM flight_data_json;

SELECT json_data:flights[0].FL_DATE,
json_data:flights[0].OP_CARRIER_FL_NUM,
json_data:flights[0].ORIGIN,
json_data:flights[0].DESTINATION
FROM flight_data_json;

SELECT
*
FROM
flight_data_json
, LATERAL FLATTEN( input => flight_data_json.json_data:flights );

SELECT
value:FL_DATE,
value:OP_CARRIER_FL_NUM,
value:ORIGIN.ORIGIN_STATE_ABR,
value:ORIGIN.DEP_TIME,
value:DESTINATION.DEST_STATE_ABR,
value:DESTINATION.ARR_TIME
FROM
flight_data_json
, LATERAL FLATTEN( input => flight_data_json.json_data:flights );

SELECT
value:FL_DATE::Date AS Flight_Date,
value:OP_CARRIER_FL_NUM::String AS Airline_Flight_Number,
value:ORIGIN.ORIGIN_STATE_ABR::String AS Origin_State_Code,
value:ORIGIN.DEP_TIME::Number AS Departure_Time,
value:DESTINATION.DEST_STATE_ABR::String AS Dest_State_Code,
value:DESTINATION.ARR_TIME::Number AS Arrival_Time
FROM
flight_data_json
, LATERAL FLATTEN( input => flight_data_json.json_data:flights );