Retail Sales, Channels & Delivery Performance (BigQuery SQL)
Exploratory SQL analysis of a multi-channel retail dataset (Online vs. In-Store) built in Google BigQuery. The project examines product assortment, revenue concentration by category and channel, active customer geography, seasonal order peaks, Average Order Value (AOV), and delivery lead times across countries and years.
Business Questions Answered
Product Assortment (01_products_and_channels.sql): How many distinct SKUs exist in each product category?
Channel & Category Revenue (01_products_and_channels.sql): Which categories drive the highest order volume and revenue (USD) across Online (StoreKey = 0) vs. In-Store channels?
Customer Geography (02_customer_geography.sql): In which countries are active purchasing customers located?
Seasonality (03_seasonality_and_aov.sql): Which 3 months generate the highest distinct order volume each year?
Average Order Value (03_seasonality_and_aov.sql): How does order-level AOV compare between Online and In-Store sales?
Delivery Lead Time (04_delivery_time_by_year.sql, 05_delivery_time_by_country_and_year.sql): How long does delivery take on average, and how has it shifted over time and across countries?
Visual Report & Dashboard Preview
Export key pages of your PDF report as PNG images into the assets/ folder so reviewers can see them immediately on GitHub:
Tech Stack & SQL Techniques
Database / Engine: Google BigQuery Standard SQL
SQL Techniques: CTEs, window functions (QUALIFY ROW_NUMBER()), LEFT JOIN / INNER JOIN, CASE WHEN channel segmentation, DATE_DIFF, COALESCE, EXTRACT, deduplication via COUNT(DISTINCT)
Reporting: Structured analytical PDF report & visual summary
Repository Structure
retail-sales-sql-analysis/
├── README.md
├── sql/
│   ├── 01_products_and_channels.sql
│   ├── 02_customer_geography.sql
│   ├── 03_seasonality_and_aov.sql
│   ├── 04_delivery_time_by_year.sql
│   └── 05_delivery_time_by_country_and_year.sql
├── reports/
│   └── retail_sales_sql_report.pdf
└── assets/
    ├── page_1.png
    └── page_2.png

Highlighted SQL Query
-- Top 3 peak months per year by distinct order volume (BigQuery)
WITH monthly_orders AS (
  SELECT
    EXTRACT(YEAR FROM `Order Date`) AS order_year,
    EXTRACT(MONTH FROM `Order Date`) AS order_month,
    COUNT(DISTINCT `Order Number`) AS orders_count
  FROM `your_project.retail_dataset.Sales`
  WHERE `Order Date` IS NOT NULL
  GROUP BY order_year, order_month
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
ORDER BY order_year ASC, orders_count DESC;

