📊 Sales Trend Analysis Using Aggregations
✅ Overview

This project analyzes online sales data for the year 2023 using SQL aggregation techniques in PostgreSQL. The goal is to identify monthly revenue trends and order volumes to better understand customer buying patterns and highlight peak sales periods.

📂 Dataset

Dataset Name: online_sales
Columns:

Column Name	Data Type	Description
order_id	integer	Unique identifier for orders
order_date	date	Date when the order was placed
amount	numeric	Sales amount for the order
product_id	text	Identifier for the product ordered

Sample Data:

INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES
(1001, '2023-01-15', 150.50, 'P001'),
(1002, '2023-01-20', 200.00, 'P002'),
(1003, '2023-02-05', 300.00, 'P003'),
(1004, '2023-02-18', 450.00, 'P001'),
(1005, '2023-03-10', 500.00, 'P004'),
(1006, '2023-03-22', 250.00, 'P002'),
(1007, '2023-04-08', 700.00, 'P005'),
(1008, '2023-04-15', 600.00, 'P003'),
(1009, '2023-11-25', 1000.00, 'P006'),
(1010, '2023-12-05', 1200.00, 'P001');

🎯 Objective

Analyze monthly sales by aggregating revenue and counting orders.

Discover which months had the highest activity.

Provide insights that can help in planning promotions, inventory, and marketing strategies.

⚙ Approach

Used EXTRACT(YEAR FROM order_date) to filter data for 2023.

Used TO_CHAR(order_date, 'YYYY-MM') to format dates as Year-Month.

Aggregated revenue with SUM(amount) and counted orders with COUNT(DISTINCT order_id).

Grouped results by month.

Sorted data chronologically and by revenue.

Highlighted top-performing months with ORDER BY total_revenue DESC and LIMIT.

📊 Results

Monthly Sales Trend for 2023

month_year	total_revenue	total_orders
2023-01	350.50	2
2023-02	750.00	2
2023-03	750.00	2
2023-04	1300.00	2
2023-11	1000.00	1
2023-12	1200.00	1

Top 3 Revenue Months

month_year	total_revenue	total_orders
2023-04	1300.00	2
2023-12	1200.00	1
2023-11	1000.00	1
📈 Insights

April 2023 had the highest revenue with ₹1300 from 2 orders.

December 2023 and November 2023 also saw significant sales, possibly linked to holiday season shopping.

The first half of the year showed steady but lower activity, indicating opportunities to boost sales through marketing and engagement strategies.

With these insights, businesses can plan better for promotions, advertising, and stock management during high-demand periods.

📌 How to Run

Load the sample dataset into your PostgreSQL database.

Run the provided SQL queries to generate monthly and top-performing month reports.

Analyze the results to understand customer behavior and optimize operations.

📂 Tools Used

Database: PostgreSQL

SQL Functions: EXTRACT, TO_CHAR, SUM, COUNT, GROUP BY, ORDER BY, LIMIT

Data Source: Provided sample records in online_sales table
