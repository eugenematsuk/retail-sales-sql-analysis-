-- 4. Average delivery lead time (in days) by order year
SELECT
  EXTRACT(YEAR FROM `Order Date`) AS order_year,
  COUNT(DISTINCT `Order Number`) AS orders_with_delivery_info,
  ROUND(AVG(DATE_DIFF(`Delivery Date`, `Order Date`, DAY)), 1) AS avg_delivery_days
FROM `project-e4a75184-51fa-4c86-bd3.111.Sales`
WHERE `Order Date` IS NOT NULL
  AND `Delivery Date` IS NOT NULL
  AND `Delivery Date` >= `Order Date`
GROUP BY order_year
ORDER BY order_year ASC;