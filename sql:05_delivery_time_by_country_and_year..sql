-- 5. Average delivery lead time (in days) by customer country and order year
-- Ordered chronologically within each country for clean trend inspection.
SELECT
  COALESCE(c.Country, 'Unknown / Missing') AS country,
  EXTRACT(YEAR FROM s.`Order Date`) AS order_year,
  COUNT(DISTINCT s.`Order Number`) AS orders_count,
  ROUND(AVG(DATE_DIFF(s.`Delivery Date`, s.`Order Date`, DAY)), 1) AS avg_delivery_days
FROM `project-e4a75184-51fa-4c86-bd3.111.Sales` AS s
LEFT JOIN `project-e4a75184-51fa-4c86-bd3.111.Customers` AS c
  ON s.CustomerKey = c.CustomerKey
WHERE s.`Order Date` IS NOT NULL
  AND s.`Delivery Date` IS NOT NULL
  AND s.`Delivery Date` >= s.`Order Date`
GROUP BY
  country,
  order_year
ORDER BY
  country ASC,
  order_year ASC;