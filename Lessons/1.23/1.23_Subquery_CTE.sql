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