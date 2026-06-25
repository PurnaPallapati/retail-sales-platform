-- Top Products by Revenue
SELECT product, total_revenue
FROM retail_schema.sales_kpis
ORDER BY total_revenue DESC;

-- Top Products by Quantity
SELECT product, total_quantity
FROM retail_schema.sales_kpis
ORDER BY total_quantity DESC;

-- Total Revenue
SELECT SUM(total_revenue) AS revenue
FROM retail_schema.sales_kpis;

-- Average Price
SELECT AVG(avg_price) AS avg_price
FROM retail_schema.sales_kpis;