SELECT
  session_date,
  source,
  medium,
  SUM(sessions) AS sessions,
  SUM(product_view_sessions) AS product_view_sessions,
  SUM(add_to_cart_sessions) AS add_to_cart_sessions,
  SUM(checkout_sessions) AS checkout_sessions,
  SUM(purchase_sessions) AS purchase_sessions,
  ROUND(
    100 * SAFE_DIVIDE(
      SUM(add_to_cart_sessions),
      SUM(product_view_sessions)
    ),
    2
  ) AS view_to_cart_pct,
  ROUND(
    100 * SAFE_DIVIDE(
      SUM(purchase_sessions),
      SUM(checkout_sessions)
    ),
    2
  ) AS checkout_to_purchase_pct,
  ROUND(SUM(revenue), 2) AS revenue
FROM `clickstream_analytics.daily_funnel`
GROUP BY session_date, source, medium
ORDER BY session_date, revenue DESC;
