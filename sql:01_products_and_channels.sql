-- 1. Product assortment by category (distinct SKUs)
SELECT
  Category,
  COUNT(DISTINCT ProductKey) AS product_count
FROM `project-e4a75184-51fa-4c86-bd3.111.Products`
GROUP BY Category
ORDER BY product_count DESC;

-- 1b. Sales volume and revenue (in millions USD) by category and channel
-- Note: StoreKey = 0 represents Online orders; non-zero keys represent In-Store sales.
SELECT
  p.Category,
  CASE
    WHEN s.StoreKey = 0 THEN 'Online'
    ELSE 'In-Store'
  END AS sales_channel,
  COUNT(s.ProductKey) AS line_items_count,
  ROUND(SUM(s.Quantity * p.`Unit Price USD`) / 1e6, 3) AS revenue_millions_usd
FROM `project-e4a75184-51fa-4c86-bd3.111.Products` AS p
LEFT JOIN `project-e4a75184-51fa-4c86-bd3.111.Sales` AS s
  ON p.ProductKey = s.ProductKey
GROUP BY
  p.Category,
  sales_channel
ORDER BY revenue_millions_usd DESC;