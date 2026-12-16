SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns;



SELECT CAST('123' AS INTEGER);



SELECT
    CAST(job_id AS VARCHAR) AS job_id,
    CAST(company_id AS VARCHAR) AS job_id,
    CAST(job_id AS VARCHAR) || '-' || CAST(company_id AS VARCHAR) AS unique_id,
    CAST(job_work_from_home AS INTEGER) AS job_work_from_home,
    CAST(job_posted_date AS DATE) AS job_Posted_date,
    CAST(salary_year_avg AS DECIMAL(10,0)) AS salary_year_avg
FROM
    job_postings_fact
WHERE salary_year_avg IS NOT NULL
LIMIT 10;


SELECT (3 + 5.5)::FLOAT;