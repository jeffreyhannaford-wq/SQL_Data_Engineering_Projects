SELECT UNNEST([1,1,1,2])
UNION ALL
SELECT UNNEST([1,1,3]);


SELECT UNNEST([1,1,1,2])
INTERSECT ALL
SELECT UNNEST([1,1,3]);


SELECT UNNEST([1,1,1,2])
EXCEPT ALL
SELECT UNNEST([1,1,3]);


--Final Example

CREATE OR REPLACE TEMP TABLE jobs_2023 AS
SELECT
    company_id,
    job_title_short,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    job_work_from_home,
    search_location,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg
FROM job_postings_fact
WHERE
    EXTRACT(YEAR FROM job_posted_date) = 2023;

CREATE OR REPLACE TEMP TABLE jobs_2024 AS
SELECT
    company_id,
    job_title_short,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    job_work_from_home,
    search_location,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg
FROM job_postings_fact
WHERE
    EXTRACT(YEAR FROM job_posted_date) = 2024;

SELECT * FROM jobs_2024;

--which unique job postings appeared in either 2023 or 2024
SELECT 
    COUNT(*) AS job_count,
    '2023' AS year
FROM jobs_2023
UNION
SELECT
    COUNT(*) AS job_count,
    '2024' AS year 
FROM jobs_2024


SELECT * FROM jobs_2023
UNION
SELECT * FROM jobs_2024;


--which job pistings aooeared accross both years, countig duplicates?

SELECT * FROM jobs_2023
UNION ALL
SELECT * FROM jobs_2024;


--which job postings appeared in 2023 but not in 2024?
SELECT * FROM jobs_2023
EXCEPT
SELECT * FROM jobs_2024;

--which job postings from 2023 remain after subtracting matching 2024 postings, one-for0ne?
SELECT * FROM jobs_2023
EXCEPT ALL
SELECT * FROM jobs_2024;

--Which job postings appeared in both 2023 & 2024
SELECT * FROM jobs_2023
INTERSECT
SELECT * FROM jobs_2024;

--Which job postings appeared in both years, perserving duplicate counts?
SELECT * FROM jobs_2023
INTERSECT ALL
SELECT * FROM jobs_2024;