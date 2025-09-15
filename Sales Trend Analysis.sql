CREATE TABLE online_sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount NUMERIC(10,2),
    product_id VARCHAR(10)
);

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

SELECT * FROM online_sales

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM 
    online_sales;

SELECT 
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    online_sales;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    online_sales
GROUP BY 
    order_year, order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    online_sales
GROUP BY 
    order_year, order_month
ORDER BY 
    order_year ASC, order_month ASC;



SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    online_sales
WHERE 
    EXTRACT(YEAR FROM order_date) = 2023
GROUP BY 
    order_year, order_month
ORDER BY 
    total_revenue DESC
LIMIT 3;


SELECT 
    TO_CHAR(order_date, 'YYYY-MM') AS month_year,  
    SUM(amount) AS total_revenue,                  
    COUNT(DISTINCT order_id) AS total_orders       
FROM 
    online_sales                                  
WHERE 
    EXTRACT(YEAR FROM order_date) = 2023          
GROUP BY 
    month_year                                    
ORDER BY 
    month_year;

SELECT TO_CHAR(order_date,'YYYY-MM') AS month_year,
	SUM(amount) AS  total_revenue,
	COUNT(DISTINCT order_id) AS total_orders
FROM
	online_sales
WHERE
	EXTRACT(YEAR FROM order_date)=2023
GROUP BY
	month_year
ORDER BY
	total_revenue DESC
LIMIT 3;


	