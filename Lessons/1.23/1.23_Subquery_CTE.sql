-- Subquery
SELECT *
FROM (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
        OR salary_hour_avg IS NOT NULL
)
LIMIT 10;

--  CTE
WITH valid_salaries AS (
    SELECT *
    FROM job_postings_fact
    WHERE salary_year_avg IS NOT NULL
        OR salary_hour_avg IS NOT NULL
)
SELECT *
FROM valid_salaries;

--Scenario 1 - Subquery in 'SELECT'
--Show each job's salary next to the overall market median:
SELECT
    jpf.job_title_short,
    MEDIAN(jpf.salary_year_avg) AS market_median_salary,
    (SELECT
        MEDIAN (salary_year_avg)
    FROM job_postings_fact
    ) AS total_median_salary
FROM job_postings_fact jpf
WHERE jpf.salary_year_avg IS NOT NULL
GROUP BY
    jpf.job_title_short;

--Scenario 2 - Subquery in FROM
--Stage only jobs that are remote before aggreagting to determine the remote median salary per job:
SELECT
    jpf.job_title_short,
    MEDIAN(jpf.salary_year_avg) AS market_median_salary,
    (SELECT
        MEDIAN (salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
    ) AS total_median_salary
FROM (
    SELECT 
        job_title_short,
        salary_year_avg
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
) AS jpf
GROUP BY
    jpf.job_title_short;

--Scenario 3 - subquery in HAVING
--Keep only job title whose median salary is above the overall median:
SELECT
    jpf.job_title_short,
    MEDIAN(jpf.salary_year_avg) AS market_median_salary,
    (
        SELECT
            MEDIAN (salary_year_avg)
        FROM job_postings_fact
        WHERE job_work_from_home = TRUE
    ) AS total_median_salary
FROM (
    SELECT 
        job_title_short,
        salary_year_avg
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
) AS jpf
GROUP BY
    jpf.job_title_short
HAVING
    MEDIAN(jpf.salary_year_avg)>(SELECT
        MEDIAN (salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
    );

--CTE Example
--Compare how much more (or less) remote roles pay compared to onsite roles for each job title.
--Use a CTE to calculate the median salary by title and work arrangement, and then compare those medians

WITH remote_role_salaries AS (
SELECT
    job_title_short,
    MEDIAN(salary_year_avg) AS median_remote_salary
FROM job_postings_fact
WHERE job_work_from_home = TRUE
    AND job_country = 'United States'
GROUP BY
    job_title_short
),

onsite_role_salaries AS (
SELECT
    job_title_short,
    MEDIAN(salary_year_avg) AS median_onsite_salary
FROM job_postings_fact
WHERE job_work_from_home = FALSE
    AND job_country = 'United States'
GROUP BY
    job_title_short
)
SELECT
    rrs.job_title_short,
    rrs.median_remote_salary,
    ors.median_onsite_salary,
    rrs.median_remote_salary - ors.median_onsite_salary AS remote_premium
FROM remote_role_salaries AS rrs
LEFT JOIN onsite_role_salaries AS ors
    ON rrs.job_title_short = ors.job_title_short;

--Consitional Aggregation
SELECT
    job_title_short,
    MEDIAN(CASE WHEN job_work_from_home = TRUE THEN salary_year_avg END) AS median_remote_salary,
    MEDIAN(CASE WHEN job_work_from_home = FALSE THEN salary_year_avg END) AS median_onsite_salary    
FROM job_postings_fact
GROUP BY
    job_title_short;



SELECT *
FROM RANGE(3) AS src(key);

SELECT *
FROM RANGE(2) AS tgt(key);

SELECT *
FROM RANGE(3) AS src(key)
WHERE NOT EXISTS(
    SELECT 1
    FROM RANGE(2) AS tgt(key)
    WHERE tgt.key = src.key
);