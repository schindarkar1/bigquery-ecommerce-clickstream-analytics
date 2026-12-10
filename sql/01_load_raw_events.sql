-- Load the GA4 e-commerce sample events into the landing dataset.
-- Create the dataset in the US location first.

CREATE OR REPLACE TABLE `clickstream_landing.raw_events` AS
SELECT
  event_date,
  event_timestamp,
  event_name,
  user_pseudo_id,
  user_id,
  event_params,
  items,
  device,
  geo,
  traffic_source,
  ecommerce
FROM `bigquery-public-data.ga4_obfuscated_sample_ecommerce.events_*`
WHERE _TABLE_SUFFIX BETWEEN '20201101' AND '20210131';
