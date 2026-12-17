Adidas US Retail Sales & Profitability Analysis (2020–2021) — SQL & Power BI


📌 Project Overview

An end-to-end commercial retail analytics project analyzing Adidas US Sales (2020–2021) across 9,600+ transactions using MySQL and Microsoft Power BI. Designed for executive stakeholders and regional sales managers, this dashboard tracks revenue growth, operating profit margins, sales channel efficiency, retailer rankings, and product category performance.

🛠️ Tech Stack & Tools

• Data Cleaning & Prep: Microsoft Excel (UTF-8 CSV standardization, snake_case schema normalization)
• Database & SQL Analysis: MySQL, MySQL Workbench (CTEs, Window Functions SUM() OVER, Conditional Aggregation CASE WHEN)
• BI & Data Visualization: Microsoft Power BI Desktop, Power Query, DAX (Data Analysis Expressions)

🔍 SQL Business & Analytical Highlights (adidas_sales_analysis.sql)

• Cumulative Year-to-Date Revenue (SUM() OVER): Tracked month-over-month sales acceleration alongside running YTD revenue totals across 2020 and 2021.
• Regional Market Share: Calculated each U.S. region's percentage contribution to total company sales and operating profit margins.
• Order Size Segmentation (CASE WHEN): Categorized transactions into Small (<250 units), Standard (250–600 units), and Bulk (>600 units) orders to evaluate volume-driven profitability.
• Channel & Product Optimization: Audited revenue and profit margin performance across every Product + Sales Method combination and identified the bottom 10 states by operating profit for targeted growth opportunities.

📊 Power BI Dashboard Features & DAX Measures

• Executive KPI Header: Tracks Total Revenue ($90.0M), Total Operating Profit ($33.2M), Profit Margin % (36.91%), and Total Units Sold (2.48M), paired with interactive Region and Year dropdown slicers.
• Monthly Revenue Trend (2020–2021): Continuous 24-month time-series trend line highlighting seasonal peaks and strong 2021 year-over-year expansion.
• Sales Channel Breakdown: Donut chart comparing revenue distribution across In-Store, Online, and Outlet sales channels.
• Retailer & Product Category Benchmarking: Side-by-side horizontal bar charts ranking top retail partners (West Gear, Foot Locker, Sports Direct, Kohl's, Amazon, Walmart) and comparing Total Revenue vs. Operating Profit across all 6 footwear and apparel lines.

💡 Key Analytical Takeaways

• Strong Post-2020 Recovery: Revenue surged significantly in 2021 compared to 2020, driven by strong spring and summer seasonal demand.
• Channel Balance: In-Store ($35.7M) and Outlet ($29.6M) remain the highest-revenue channels, while Online ($24.8M) captures substantial digital market share.
• Top Revenue Drivers: Men's Street Footwear ($20.9M) and Women's Apparel ($17.9M) lead all product categories in both top-line revenue and operating profit.

📂 Repository Structure

• Adidas_US_Sales_Analysis.pbix — Interactive Power BI report file.
• adidas_sales_analysis.sql — MySQL script containing 5 analytical queries (CTEs, window functions, and segmentation).
• Screenshot 2026-12-17 093610.png — High-resolution screenshot of the final Power BI dashboard layout.
