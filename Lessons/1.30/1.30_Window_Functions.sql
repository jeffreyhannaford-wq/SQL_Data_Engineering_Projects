--COUNT ROWS - Aggregation Only
SELECT 
    COUNT (*)
FROM j
    ob_postings_fact;


--Count Rows - Window Function
SELECT
    job_id,
    COUNT (*) OVER ()
FROM 
    job_postings_fact;

--Count Rows - Window Function
SELECT
    job_title_short,
    COUNT (*) OVER (PARTITION BY job_title_short)
FROM 
    job_postings_fact;


--PARTITION BY - Find yearly salary by title short
SELECT
    job_id,
    job_title,
    job_title_short,
    job_country,
    salary_year_avg,
    ROUND(AVG(salary_year_avg) OVER (
        PARTITION BY job_title_short, job_country
    ),2) AS avg_yearly_by_title
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
ORDER BY RANDOM () 
LIMIT 25;


--Rank By Jon_title_short
SELECT
    job_id,
    job_title,
    job_title_short,
    salary_year_avg,
    RANK_DENSE() OVER( 
        PARTITION BY job_title_short
        ORDER BY salary_year_avg DESC
    ) AS salary_rank
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
    AND job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    salary_rank ASC
LIMIT 25;

--Running SUM
SELECT
    job_id,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    SUM(salary_year_avg) OVER( 
        PARTITION BY job_title_short
        ORDER BY job_posted_date ASC
    ) AS running_sum
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
 --   AND job_title_short = 'Senior Data Engineer'
ORDER BY 
    job_title_short,
    running_sum ASC;


--Grab the #1 rank by job title short
WITH salary_rank_t AS(
    SELECT
    job_id,
    job_title,
    job_title_short,
    salary_year_avg,
    RANK() OVER( 
        PARTITION BY job_title_short
        ORDER BY salary_year_avg DESC
    ) AS salary_rank
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
--    AND job_title_short = 'Data Engineer'
ORDER BY 
    job_title_short,
    salary_rank ASC
)
SELECT
    job_id,
    job_title,
    job_title_short,
    salary_year_avg,
    salary_rank
FROM salary_rank_t
WHERE salary_rank = 1
ORDER BY salary_year_avg DESC;


-- ROW_NUMER() - providing a new job ID
SELECT 
    *,
    ROW_NUMBER() OVER(
        ORDER BY job_posted_date
    ) AS row_num
FROM job_postings_fact
ORDER BY row_num;


-- LAG() - Time Based Comaprison of Company Yearly Salary
SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LAG(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS previous_posting_salary
FROM job_postings_fact,
WHERE salary_year_avg IS NOT NULL
ORDER BY
    company_id,
    job_posted_date
LIMIT 60;

-- LEAD() - Time Based Comaprison of Company Yearly Salary
SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    LEAD(salary_year_avg) OVER (
        PARTITION BY company_id
        ORDER BY job_posted_date
    ) AS next_posting_salary
FROM job_postings_fact,
WHERE salary_year_avg IS NOT NULL
ORDER BY
    company_id,
    job_posted_date
LIMIT 60;


-- CTE -LAG() - Time Based Comaprison of Company Yearly Salary
WITH salary_change AS (
    SELECT
        job_id,
        company_id,
        job_title,
        job_title_short,
        job_posted_date,
        salary_year_avg,
        LAG(salary_year_avg) OVER (
            PARTITION BY company_id
            ORDER BY job_posted_date
        ) AS previous_posting_salary
    FROM job_postings_fact,
    WHERE salary_year_avg IS NOT NULL
    ORDER BY
        company_id,
        job_posted_date
)
SELECT
    job_id,
    company_id,
    job_title,
    job_title_short,
    job_posted_date,
    salary_year_avg,
    previous_posting_salary,
    salary_year_avg-previous_posting_salary AS change
FROM salary_change
LIMIT 25;