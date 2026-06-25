CREATE SCHEMA IF NOT EXISTS retail_schema;

CREATE TABLE retail_schema.sales_kpis (
    product VARCHAR(255),
    total_orders BIGINT,
    total_quantity BIGINT,
    total_revenue DOUBLE PRECISION,
    avg_price DOUBLE PRECISION
);