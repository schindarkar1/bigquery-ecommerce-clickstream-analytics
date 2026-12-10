CREATE OR REPLACE VIEW `clickstream_sessionized.session_events` AS
SELECT
  *,
  CONCAT(user_key, '-', CAST(ga_session_id AS STRING)) AS session_key,
  ROW_NUMBER() OVER (
    PARTITION BY user_key, ga_session_id
    ORDER BY event_ts, event_name
  ) AS event_sequence,
  MIN(event_ts) OVER (
    PARTITION BY user_key, ga_session_id
  ) AS session_start_ts,
  MAX(event_ts) OVER (
    PARTITION BY user_key, ga_session_id
  ) AS session_last_event_ts,
  COUNT(*) OVER (
    PARTITION BY user_key, ga_session_id
  ) AS session_event_count,
  COUNTIF(event_name = 'page_view') OVER (
    PARTITION BY user_key, ga_session_id
  ) AS session_page_views,
  COUNTIF(event_name = 'add_to_cart') OVER (
    PARTITION BY user_key, ga_session_id
  ) AS add_to_cart_events,
  COUNTIF(event_name = 'purchase') OVER (
    PARTITION BY user_key, ga_session_id
  ) AS purchase_events
FROM `clickstream_standardized.events_clean`
WHERE ga_session_id IS NOT NULL;
