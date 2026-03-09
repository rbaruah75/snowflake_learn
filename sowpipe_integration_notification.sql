drop integration if exists sowpipe_integration;
drop stage if exists sowpipe_stage;

create or replace database sowpipe_demo;
create or replace schema sowpipe_demo.sf_learn;

use database sowpipe_demo;
use schema sf_learn;

-- create integration
-- create or replace integration sowpipe_integration
--   type = external_stage
--   storage_provider = 'AZURE'
--   enabled = true
--   storage_azure_tenant_id = '72f988bf-86f1-4621-9131-123456789012'
--   storage_allowed_locations = ('azure://sowpipe.blob.core.windows.net/snowflake/');

create or replace integration sowpipe_integration
  url = ('azure://sowpipe.blob.core.windows.net/snowflake/')
  credential = (azure_sas_token = 'sv=2020-08-04&ss=b&srt=sco&sp=rwdlacupx&se=2026-03-01T00:00:00Z&st=2024-02-01T00:00:00Z&spr=https&sig=XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX');
  file_format = (type = csv field_delimiter = ',' skip_header = 1), field_optioally_enclosed_by = '"', null_if = ('NULL', 'null'), escape = '\\');

create or replace stage sowpipe_stage
  url = 'azure://sowpipe.blob.core.windows.net/snowflake/'
  storage_integration = sowpipe_integration
  file_format = (type = csv field_delimiter = ',' skip_header = 1), field_optioally_enclosed_by = '"', null_if = ('NULL', 'null'), escape = '\\');

create or replace notification integration sowpipe_notification_integration
    type = 'AZURE_QUEUE'
    enabled = true
    notifcation_provider = 'AZURE_STORAGE_QUEUE'
    azure_tenant_id = '72f988bf-86f1-4621-9131-123456789012'
    azure_storage_queue_primary_url = 'https://sowpipe.queue.core.windows.net/snowflake-notifications';

create or replace pipe sowpipe_demo.sf_learn.sowpipe
    auto_ingest = true
    notification_integration = sowpipe_notification_integration
    as copy into sf_learn.sowpipe_table
    from @sowpipe_stage
    file_format = (type = csv field_delimiter = ',' skip_header = 1), field_optioally_enclosed_by = '"', null_if = ('NULL', 'null'), escape = '\\');


