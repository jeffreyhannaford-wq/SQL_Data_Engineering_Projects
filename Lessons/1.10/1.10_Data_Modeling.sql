SELECT 
    job_id,
    job_title_short,
    salary_year_avg,
    company_id 
FROM 
    job_postings_fact
LIMIT 10;

SELECT
    company_id,
    name
FROM    company_dim
LIMIT 10;

SELECT *
FROM
    company_dim
WHERE
    name IN ('Facebook','Meta')
LIMIT 10;

SELECT *
FROM
    Skills_job_dim
LIMIT 5;

SELECT *
FROM
    Skills_dim
LIMIT 5;

SELECT *
FROM information_schema.tables
WHERE table_catalog = 'data_jobs';

SELECT *
FROM information_schema.table_constraints
WHERE table_catalog = 'data_jobs';

SELECT current_database();

SELECT DISTINCT table_catalog
FROM information_schema.tables;

SELECT
    table_catalog,
    table_schema,
    table_name,
    table_type
FROM information_schema.tables
ORDER BY table_catalog, table_schema, table_name;

SELECT *
FROM information_schema.tables;

SELECT *
FROM duckdb_constraints();