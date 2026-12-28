-- 3a. Top 3 peak months per year by distinct order count (BigQuery QUALIFY)
WITH monthly_orders AS (
  SELECT
    EXTRACT(YEAR FROM `Order Date`) AS order_year,
    EXTRACT(MONTH FROM `Order Date`) AS order_month,
    COUNT(DISTINCT `Order Number`) AS orders_count
  FROM `project-e4a75184-51fa-4c86-bd3.111.Sales`
  WHERE `Order Date` IS NOT NULL
  GROUP BY
    order_year,
    order_month
)
SELECT
  order_year,
  order_month,
  orders_count
FROM monthly_orders
QUALIFY ROW_NUMBER() OVER (
  PARTITION BY order_year
  ORDER BY orders_count DESC
) <= 3
ORDER BY
  order_year ASC,
  orders_count DESC;

-- 3b. Average Order Value (AOV): Online (StoreKey = 0) vs. In-Store
WITH order_sales AS (
  SELECT
    s.`Order Number`,
    s.StoreKey,
    SUM(s.Quantity * p.`Unit Price USD`) AS order_value_usd
  FROM `project-e4a75184-51fa-4c86-bd3.111.Sales` AS s
  INNER JOIN `project-e4a75184-51fa-4c86-bd3.111.Products` AS p
    ON s.ProductKey = p.ProductKey
  GROUP BY
    s.`Order Number`,
    s.StoreKey
)
SELECT
  CASE
    WHEN StoreKey = 0 THEN 'Online'
    ELSE 'In-Store'
  END AS sales_channel,
  COUNT(DISTINCT `Order Number`) AS total_orders,
  ROUND(AVG(order_value_usd), 2) AS avg_order_value_usd
FROM order_sales
GROUP BY sales_channel
ORDER BY avg_order_value_usd DESC;