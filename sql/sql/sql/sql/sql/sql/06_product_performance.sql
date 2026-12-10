CREATE OR REPLACE VIEW `clickstream_analytics.product_performance` AS
SELECT
  item.item_id,
  item.item_name,
  item.item_category,
  COUNTIF(event_name = 'view_item') AS item_views,
  COUNTIF(event_name = 'add_to_cart') AS add_to_cart_events,
  COUNTIF(event_name = 'purchase') AS purchase_events,
  SUM(
    IF(event_name = 'purchase', COALESCE(item.quantity, 0), 0)
  ) AS units_purchased,
  ROUND(
    SUM(
      IF(
        event_name = 'purchase',
        COALESCE(item.price, 0) * COALESCE(item.quantity, 1),
        0
      )
    ),
    2
  ) AS estimated_item_revenue
FROM `clickstream_standardized.events_clean`,
UNNEST(items) AS item
WHERE event_name IN ('view_item', 'add_to_cart', 'purchase')
GROUP BY item.item_id, item.item_name, item.item_category;
