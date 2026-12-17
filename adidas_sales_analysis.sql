USE adidas_sales;
SET SESSION sql_mode = 'ANSI_QUOTES';
-- 1. CUMULATIVE RUNNING REVENUE TOTAL OVER TIME
WITH monthly_totals AS (
SELECT
YEAR("Invoice Date") AS sales_year,
DATE_FORMAT("Invoice Date", '%Y-%m') AS year_month_label,
ROUND(SUM("Total Sales"), 2) AS monthly_revenue
FROM adidas_sales
GROUP BY sales_year, year_month_label
)
SELECT
sales_year,
year_month_label,
monthly_revenue,
ROUND(SUM(monthly_revenue) OVER (
PARTITION BY sales_year
ORDER BY year_month_label
), 2) AS ytd_cumulative_revenue
FROM monthly_totals
ORDER BY year_month_label;
-- 2. REGIONAL REVENUE CONTRIBUTION & PROFITABILITY BREAKDOWN
WITH regional_totals AS (
SELECT
"Region",
COUNT(DISTINCT "State") AS states_covered,
SUM("Units Sold") AS total_units,
ROUND(SUM("Total Sales"), 2) AS regional_revenue,
ROUND(SUM("Operating Profit"), 2) AS regional_profit
FROM adidas_sales
GROUP BY "Region"
)
SELECT
"Region",
states_covered,
total_units,
regional_revenue,
regional_profit,
ROUND((regional_revenue / SUM(regional_revenue) OVER ()) * 100, 2) AS pct_of_total_revenue,
ROUND((regional_profit / regional_revenue) * 100, 2) AS profit_margin_pct
FROM regional_totals
ORDER BY regional_revenue DESC;
-- 3. ORDER SIZE SEGMENTATION
SELECT
CASE
WHEN "Units Sold" < 250 THEN 'Small Order (< 250 units)'
WHEN "Units Sold" BETWEEN 250 AND 600 THEN 'Standard Order (250-600 units)'
ELSE 'Bulk Order (> 600 units)'
END AS order_size_segment,
COUNT(*) AS order_count,
SUM("Units Sold") AS total_units,
ROUND(SUM("Total Sales"), 2) AS segment_revenue,
ROUND(AVG("Total Sales"), 2) AS avg_revenue_per_order,
ROUND((SUM("Operating Profit") / SUM("Total Sales")) * 100, 2) AS margin_pct
FROM adidas_sales
GROUP BY order_size_segment
ORDER BY segment_revenue DESC;
-- 4. DOMINANT SALES CHANNEL BY PRODUCT CATEGORY
SELECT
"Product",
"Sales Method",
SUM("Units Sold") AS total_units,
ROUND(SUM("Total Sales"), 2) AS channel_revenue,
ROUND(SUM("Operating Profit"), 2) AS channel_profit,
ROUND((SUM("Operating Profit") / SUM("Total Sales")) * 100, 2) AS profit_margin_pct
FROM adidas_sales
GROUP BY "Product", "Sales Method"
ORDER BY "Product", channel_revenue DESC;
-- 5. BOTTOM 10 STATES BY OPERATING PROFIT
SELECT
"State",
"Region",
COUNT(DISTINCT "Retailer") AS active_retailers,
SUM("Units Sold") AS total_units,
ROUND(SUM("Total Sales"), 2) AS state_revenue,
ROUND(SUM("Operating Profit"), 2) AS state_profit,
ROUND((SUM("Operating Profit") / SUM("Total Sales")) * 100, 2) AS profit_margin_pct
FROM adidas_sales
GROUP BY "State", "Region"
ORDER BY state_profit ASC
LIMIT 10;

