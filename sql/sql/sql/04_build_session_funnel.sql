CREATE OR REPLACE VIEW `clickstream_analytics.session_funnel` AS
SELECT
  session_key,
  user_key,
  DATE(MIN(event_ts)) AS session_date,
  ARRAY_AGG(device_category IGNORE NULLS ORDER BY event_ts LIMIT 1)[SAFE_OFFSET(0)] AS device_category,
  ARRAY_AGG(country IGNORE NULLS ORDER BY event_ts LIMIT 1)[SAFE_OFFSET(0)] AS country,
  ARRAY_AGG(source IGNORE NULLS ORDER BY event_ts LIMIT 1)[SAFE_OFFSET(0)] AS source,
  ARRAY_AGG(medium IGNORE NULLS ORDER BY event_ts LIMIT 1)[SAFE_OFFSET(0)] AS medium,
  COUNT(*) AS event_count,
  COUNTIF(event_name = 'page_view') AS page_views,
  MAX(IF(event_name = 'view_item', 1, 0)) AS viewed_product,
  MAX(IF(event_name = 'add_to_cart', 1, 0)) AS added_to_cart,
  MAX(IF(event_name = 'begin_checkout', 1, 0)) AS started_checkout,
  MAX(IF(event_name = 'purchase', 1, 0)) AS purchased,
  SUM(IF(event_name = 'purchase', COALESCE(purchase_revenue, 0), 0)) AS revenue,
  TIMESTAMP_DIFF(MAX(event_ts), MIN(event_ts), SECOND) AS session_duration_seconds
FROM `clickstream_sessionized.session_events`
GROUP BY session_key, user_key;
