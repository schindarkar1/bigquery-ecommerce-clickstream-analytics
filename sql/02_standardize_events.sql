CREATE OR REPLACE VIEW `clickstream_standardized.events_clean` AS
SELECT
  PARSE_DATE('%Y%m%d', event_date) AS event_date,
  TIMESTAMP_MICROS(event_timestamp) AS event_ts,
  event_name,
  COALESCE(user_pseudo_id, user_id) AS user_key,
  (
    SELECT value.int_value
    FROM UNNEST(event_params)
    WHERE key = 'ga_session_id'
    LIMIT 1
  ) AS ga_session_id,
  device.category AS device_category,
  device.operating_system AS operating_system,
  geo.country AS country,
  traffic_source.source AS source,
  traffic_source.medium AS medium,
  traffic_source.name AS campaign,
  ecommerce.transaction_id AS transaction_id,
  ecommerce.purchase_revenue AS purchase_revenue,
  ecommerce.total_item_quantity AS item_quantity,
  items
FROM `clickstream_landing.raw_events`
WHERE event_name IS NOT NULL
  AND COALESCE(user_pseudo_id, user_id) IS NOT NULL;
