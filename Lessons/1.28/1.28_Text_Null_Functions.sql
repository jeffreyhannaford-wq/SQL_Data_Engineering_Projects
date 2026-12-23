SELECT CHAR_LENGTH('SQL');

SELECT LOWER('SQL');

SELECT UPPER('sql');

SELECT LEFT('SQL', 2);

SELECT RIGHT('SQL', 2);

SELECT SUBSTRING('SQL', 2, 1);

SELECT CONCAT('SQL', ' - ', 'FUNCTIONS');

SELECT 'SQL'||' - '||'FUNCTIONS';

SELECT TRIM(' SQL ');

SELECT LTRIM(' SQL ');

SELECT RTRIM(' SQL ');

SELECT REPLACE ('SQL', 'Q', '_');

SELECT REGEX_REPLACE('SQL');


--Final Example
WITH title_lower AS (
    SELECT 
        job_title,
        job_title_short,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM job_postings_fact
)
SELECT
    job_title,
    job_title_short,
    CASE
        WHEN job_title_clean LIKE '%data%'
        AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
        WHEN job_title_clean LIKE '%data%'
        AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
        WHEN job_title_clean LIKE '%data%'
        AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
        ELSE 'Other'
    END AS job_title_lower_case
FROM title_lower
ORDER BY RANDOM()
LIMIT 30
;


--NULLIF Function

SELECT NULLIF(10,10);

SELECT NULLIF(5,10);

SELECT
    MEDIAN(NULLIF(salary_hour_avg, 0)) AS no_zeros_median_salary_hour_avg,
    MEDIAN(NULLIF(salary_year_avg, 0)) AS no_zeros_median_salary_year_avg,
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;


--COALESCE Function
SELECT
    COALESCE(salary_hour_avg,0) AS no_nulls_salary_hour_avg,
    COALESCE(salary_year_avg,0) AS no_nulls_salary_year_avg,
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

SELECT
    salary_hour_avg,
    salary_year_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS updated_year_avg
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;



--Final Example - Simplify with coalesce
WITH standardized_salary_jpf AS(
SELECT
    jpf.job_title_short,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
FROM job_postings_fact jpf
)
SELECT
    *,
    CASE
        WHEN standardized_salary IS NULL THEN 'MISSING'
        WHEN standardized_salary < 75000 THEN 'Low'
        WHEN standardized_salary < 150000 THEN 'Medium'
        ELSE 'High'
    END AS salary_category
FROM standardized_salary_jpf AS sjpf
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
ORDER BY
    RANDOM()
LIMIT 30;