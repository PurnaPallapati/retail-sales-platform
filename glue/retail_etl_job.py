import sys
from awsglue.transforms import *
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
from pyspark.sql.functions import col

args = getResolvedOptions(sys.argv, ['JOB_NAME'])

sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)
job.init(args['JOB_NAME'], args)

# S3 Paths
RAW_PATH = "s3://retail-data-platform-purna/raw/sales.csv"
GOLD_PATH = "s3://retail-data-platform-purna/gold/"

# Read data
df = spark.read.option("header", "true").csv(RAW_PATH)

# Clean column names
df = df.toDF(*[c.strip() for c in df.columns])

# Cast types
df = df.withColumn("quantity", col("quantity").cast("int")) \
       .withColumn("price", col("price").cast("double")) \
       .withColumn("revenue", col("revenue").cast("double"))

# Fact table in Star Schema
fact_df = df.select(
    "order_id",
    "order_date",
    "product",
    "category",
    "region",
    "quantity",
    "price",
    "revenue",
    "month"
)

# Write to S3 gold layer in Parquet format
fact_df.write.mode("overwrite").parquet(GOLD_PATH)

print("ETL Job Completed Successfully")

job.commit()