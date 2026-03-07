--The following step must be run while logged into the consumer account.--
--While logged in the consumer account run the following SQL. This should result in 120,248 being returned, which indicates that any changes in the table on the provider are automatically reflected on the consumer.
SELECT COUNT(*) FROM Marketing_RO.public.PROSPECTS;
