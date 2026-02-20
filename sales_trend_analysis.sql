create database sales_analysis;
use sales_analysis;

CREATE TABLE online_sales (
    ORDERNUMBER INT,
    ORDERDATE DATETIME,
    SALES DECIMAL(10,2)
);

SELECT ORDERNUMBER, ORDERDATE, SALES
FROM online_sales
LIMIT 10;

SELECT 
    YEAR(ORDERDATE) AS year,
    MONTH(ORDERDATE) AS month
FROM online_sales;

SELECT 
    YEAR(ORDERDATE) AS year,
    MONTH(ORDERDATE) AS month,
    SUM(SALES) AS monthly_revenue
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

SELECT 
    YEAR(ORDERDATE) AS year,
    MONTH(ORDERDATE) AS month,
    COUNT(DISTINCT ORDERNUMBER) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;

SELECT 
    YEAR(ORDERDATE) AS year,
    MONTH(ORDERDATE) AS month,
    SUM(SALES) AS total_revenue,
    COUNT(DISTINCT ORDERNUMBER) AS order_volume
FROM online_sales
GROUP BY year, month
ORDER BY year, month;
