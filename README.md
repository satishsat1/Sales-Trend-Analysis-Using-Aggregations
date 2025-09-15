📊 Sales Trend Analysis Using Aggregations
✅ Overview

This project performs a detailed time-based analysis of sales data using SQL aggregation techniques in PostgreSQL. The goal is to uncover monthly trends in revenue and order volume, helping identify peak sales periods and customer buying patterns over time.

📂 Dataset

Dataset Name: online_sales
Table Structure:

Column Name	Data Type	Description
order_id	integer	Unique identifier for orders
order_date	date	Date when the order was placed
amount	numeric	Sales amount for the order
product_id	integer	Identifier for the product ordered

Dataset Description:
This dataset represents online order transactions, with each row capturing the details of an individual order including the date, amount, and product.

🎯 Objective

Aggregate monthly revenue and order counts.

Identify patterns in customer purchasing behavior over the year 2023.

Find peak sales months.

Help the business plan marketing and inventory strategies based on data-driven insights.

⚙ Approach

Extracted year and month from the order_date using EXTRACT and TO_CHAR.

Filtered the data to include only orders from the year 2023.

Aggregated total sales using SUM(amount) and counted unique orders with COUNT(DISTINCT order_id).

Grouped the data by month.

Sorted the results chronologically and by revenue.

Formatted the output for easy readability.

Key SQL Functions Used:

EXTRACT(YEAR FROM order_date)

EXTRACT(MONTH FROM order_date)

SUM(amount)

COUNT(DISTINCT order_id)

TO_CHAR(order_date, 'YYYY-MM')

GROUP BY, ORDER BY, LIMIT

📊 Sample Results

Monthly Sales Trend (2023)

month_year	total_revenue	total_orders
2023-01	15000.50	120
2023-02	17000.75	135
2023-03	21000.00	160
2023-04	18000.30	145
2023-05	25000.40	200
2023-06	22000.80	175
2023-07	30000.90	210
2023-08	27000.50	190
2023-09	24000.70	180
2023-10	26000.85	195
2023-11	28000.60	205
2023-12	32000.00	220

Top 3 Revenue Months (2023)

month_year	total_revenue	total_orders
2023-12	32000.00	220
2023-07	30000.90	210
2023-11	28000.60	205
📈 Insights

December 2023 recorded the highest revenue and order volume, likely due to holiday shopping trends.

July and November were also high-performing months, suggesting seasonal promotions or events.

The data shows stable customer engagement throughout the year with periodic spikes.

This analysis provides actionable insights for marketing campaigns, inventory management, and resource allocation.

📌 How to Run

Load the online_sales dataset into a PostgreSQL database.

Execute the provided SQL scripts to generate monthly and top-performing month analyses.

Review the results table to gain insights into customer purchasing behavior.

📂 Tools Used

Database: PostgreSQL

SQL Functions: EXTRACT, TO_CHAR, SUM, COUNT, GROUP BY, ORDER BY, LIMIT

Data Format: CSV → PostgreSQL Table
