-- Top products by revenue
SELECT product, total_revenue
FROM retail_schema.sales_kpis
ORDER BY total_revenue DESC;

-- Top products by quantity
SELECT product, total_quantity
FROM retail_schema.sales_kpis
ORDER BY total_quantity DESC;

-- Total revenue
SELECT SUM(total_revenue) AS revenue
FROM retail_schema.sales_kpis;

-- Average price
SELECT AVG(avg_price) AS avg_price
FROM retail_schema.sales_kpis;