# 🛍️ Retail Data Engineering Pipeline (AWS End-to-End Project)

## 📌 Overview
This project demonstrates a complete cloud-based data engineering pipeline built using AWS services to process retail sales data, transform it using ETL processes, and generate analytics-ready datasets for business insights.

---

## 🏗️ Architecture

S3 (Raw Data)  
→ AWS Glue (ETL Processing with PySpark)  
→ S3 (Gold Layer - Parquet Format)  
→ Amazon Redshift (Data Warehouse)  
→ SQL Analytics Layer  
→ S3 Export (UNLOAD Results)

---

## ⚙️ Tech Stack

- AWS S3 (Data Lake)
- AWS Glue (ETL using PySpark)
- Amazon Redshift (Data Warehouse)
- SQL (Analytics & Reporting)
- Parquet Format (Optimized Storage)

---

## 🔄 Data Pipeline Flow

1. Raw CSV data is uploaded to S3 (Raw layer)
2. AWS Glue processes and cleans the data
3. Transformed data is stored in S3 Gold layer (Parquet)
4. Data is loaded into Amazon Redshift using COPY command
5. SQL queries are used to generate business insights
6. Final output is exported back to S3 using UNLOAD

---

## 📊 Key Features

- End-to-end ETL pipeline
- Data lake + data warehouse architecture
- Fact-based analytics model
- SQL-driven business insights
- Export automation using UNLOAD command

---

## 📈 Business Insights Generated

- Top performing products by revenue
- Total revenue and sales trends
- Quantity sold per product
- Average pricing analysis

---

## 🧠 Key Learning Outcomes

- AWS cloud data engineering workflow
- ETL pipeline design using PySpark
- Data warehousing concepts (Redshift)
- Fact table design
- SQL analytics for business intelligence

---

## 📸 Screenshots

(Add screenshots of S3, Glue job, Redshift queries, and export folder)

---

## 🎥 Project Demo

5–10 min walkthrough explaining:
- Data ingestion
- ETL process
- Redshift loading
- SQL analytics
- Export process

---

## 🚀 Author

Purna Chandra Raju Pallapati  
Data Engineer / Data Analyst