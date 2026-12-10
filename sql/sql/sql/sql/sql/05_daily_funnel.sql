CREATE OR REPLACE VIEW `clickstream_analytics.daily_funnel` AS
SELECT
  session_date,
  country,
  device_category,
  source,
  medium,
  COUNT(*) AS sessions,
  COUNTIF(viewed_product = 1) AS product_view_sessions,
  COUNTIF(added_to_cart = 1) AS add_to_cart_sessions,
  COUNTIF(started_checkout = 1) AS checkout_sessions,
  COUNTIF(purchased = 1) AS purchase_sessions,
  ROUND(
    100 * SAFE_DIVIDE(
      COUNTIF(added_to_cart = 1),
      COUNTIF(viewed_product = 1)
    ),
    2
  ) AS view_to_cart_pct,
  ROUND(
    100 * SAFE_DIVIDE(
      COUNTIF(purchased = 1),
      COUNTIF(started_checkout = 1)
    ),
    2
  ) AS checkout_to_purchase_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `clickstream_analytics.session_funnel`
GROUP BY session_date, country, device_category, source, medium;
