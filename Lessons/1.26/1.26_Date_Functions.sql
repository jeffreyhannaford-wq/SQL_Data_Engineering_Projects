SELECT 
    job_posted_date,
    CAST(job_posted_date AS DATE) AS date,
    CAST(job_posted_date AS TIME) AS time,
    CAST(job_posted_date AS TIMESTAMP) AS timestamp,
    CAST(job_posted_date AS TIMESTAMPTZ) AS timestamptz
FROM job_postings_fact AS jpf
LIMIT 10;


SELECT 
    EXTRACT(YEAR FROM job_posted_date) AS job_posted_year,
    EXTRACT(MONTH FROM job_posted_date) AS job_posted_month,
    COUNT(job_id) AS job_count
FROM job_postings_fact AS jpf
WHERE job_title_short = 'Data Engineer'
GROUP BY
    EXTRACT(YEAR FROM job_posted_date),
    EXTRACT(MONTH FROM job_posted_date),
LIMIT 50;

--Date_Trunc Function
SELECT 
    job_posted_date,
    DATE_TRUNC('month', job_posted_date) AS job_posted_month
FROM job_postings_fact AS jpf
ORDER BY
    RANDOM()
LIMIT 10;

SELECT 
    job_posted_date,
    DATE_TRUNC('day', job_posted_date) AS trunc_day,
    DATE_TRUNC('month', job_posted_date) AS trunc_month,
    DATE_TRUNC('year', job_posted_date) AS trunc_year
FROM job_postings_fact AS jpf
ORDER BY
    RANDOM()
LIMIT 10;



SELECT 
    DATE_TRUNC('month', job_posted_date) AS job_posted_month,
    COUNT(job_id) AS job_count
FROM job_postings_fact AS jpf
WHERE 
    job_title_short = 'Data Engineer' AND
    EXTRACT(YEAR FROM job_posted_date) = 2024
GROUP BY
    DATE_TRUNC('month', job_posted_date),
ORDER BY 
    job_posted_month
LIMIT 50;


--Time Zone Function
SELECT
    CAST('2026-01-01 00:00:00+00' AS TIMESTAMPTZ) AT TIME ZONE 'EST';


SELECT
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS job_posted_hour,
    count(job_id) AS job_count
FROM job_postings_fact
WHERE job_location LIKE '%New York%'
GROUP BY EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') 
ORDER BY job_posted_hour;