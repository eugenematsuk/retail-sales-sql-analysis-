-- 2. Active purchasing customers by country
-- Uses CustomerKey instead of Name to avoid collisions between distinct people
-- with identical names.
SELECT
  COALESCE(c.Country, 'Unknown / Missing') AS country,
  COUNT(DISTINCT s.CustomerKey) AS active_customers_count
FROM `project-e4a75184-51fa-4c86-bd3.111.Sales` AS s
LEFT JOIN `project-e4a75184-51fa-4c86-bd3.111.Customers` AS c
  ON s.CustomerKey = c.CustomerKey
GROUP BY country
ORDER BY active_customers_count DESC;