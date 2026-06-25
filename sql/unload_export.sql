UNLOAD ('SELECT * FROM retail_schema.sales_kpis')
TO 's3://retail-data-platform-purna/exports/sales_kpis_'
IAM_ROLE 'arn:aws:iam::963918154070:role/RedshiftS3AccessRole'
FORMAT AS CSV
HEADER
PARALLEL OFF
ALLOWOVERWRITE;