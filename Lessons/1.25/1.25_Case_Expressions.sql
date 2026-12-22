--Bucket Salaries
--< 25 = 'Low'
--25-50 = 'Medium'
-->50 = 'High'
SELECT
    jpf.job_title_short,
    jpf.salary_hour_avg,
    CASE
        WHEN jpf.salary_hour_avg < 25 THEN 'Low'
        WHEN jpf.salary_hour_avg < 50 THEN 'Medium'
        ELSE 'High'
    END AS salary_category
FROM job_postings_fact jpf
WHERE jpf.salary_hour_avg IS NOT NULL
LIMIT 10;


--Handling Missing Data (Nulls)
--Filter NULL salary values
SELECT
    jpf.job_title_short,
    jpf.salary_hour_avg,
    CASE
        WHEN jpf.salary_hour_avg IS NULL THEN 'Missing'
        WHEN jpf.salary_hour_avg < 25 THEN 'Low'
        WHEN jpf.salary_hour_avg < 50 THEN 'Medium'
        ELSE 'High'
    END AS salary_category
FROM job_postings_fact jpf
--WHERE jpf.salary_hour_avg IS NOT NULL
LIMIT 10;


--Categorizing Categorical Values
--Classify the `job_title` column values as:
    -- Data Analyst
    --'Data Engineer'
    --'Data Scientist'
SELECT
    jpf.job_title,
    CASE
        WHEN jpf.job_title LIKE '%Analyst%' THEN 'Data Analyst'
        WHEN jpf.job_title LIKE '%Engineer%' THEN 'Data Engineer'
        WHEN jpf.job_title LIKE '%Scien%' THEN 'Data Scientist'
        ELSE 'Other'
    END AS job_title_short_case,
    jpf.job_title_short
FROM job_postings_fact jpf
--WHERE jpf.salary_hour_avg IS NOT NULL
LIMIT 1000;


--Consitinal Aggregation
-- Calculate Median Salaries for Different Buckets
    -- < $100k
    -- >= $100k
SELECT
    jpf.job_title_short,
    MEDIAN(CASE
        WHEN jpf.salary_year_avg < 100000 THEN jpf.salary_year_avg
    END) AS median_less_100k,
    MEDIAN(CASE
        WHEN jpf.salary_year_avg >= 100000 THEN jpf.salary_year_avg
    END) AS median_greater_equal_100k 
FROM job_postings_fact jpf
WHERE jpf.salary_year_avg IS NOT NULL
GROUP BY
    jpf.job_title_short
LIMIT 10;


-- Final Example
-- Compute a standardized_salary using yearly salay and adjusted hourly salary (2080 hours/yr)
-- Categorize salaries into tiers of:
    -- < 75k 'Low'
    -- 75k - 150k 'Medium'
    -- >= 150k 'High'
SELECT
    jpf.job_title_short,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    CASE
        WHEN jpf.salary_hour_avg IS NOT NULL THEN jpf.salary_hour_avg * 2080
        WHEN jpf.salary_year_avg IS NOT NULL THEN jpf.salary_year_avg
    END AS standardized_salary,
    CASE
        WHEN 
            CASE
            WHEN jpf.salary_hour_avg IS NOT NULL THEN jpf.salary_hour_avg * 2080
            WHEN jpf.salary_year_avg IS NOT NULL THEN jpf.salary_year_avg
            END  < 75000 THEN 'Low'
        WHEN 
            CASE
            WHEN jpf.salary_hour_avg IS NOT NULL THEN jpf.salary_hour_avg * 2080
            WHEN jpf.salary_year_avg IS NOT NULL THEN jpf.salary_year_avg
            END  < 150000 THEN 'Medium'
        ELSE 'High' 
    END AS salary_category
FROM job_postings_fact jpf
WHERE  (jpf.salary_hour_avg IS NOT NULL OR jpf.salary_year_avg IS NOT NULL)
LIMIT 100;


-- Final Example
-- Compute a standardized_salary using yearly salay and adjusted hourly salary (2080 hours/yr)
-- Categorize salaries into tiers of:
    -- < 75k 'Low'
    -- 75k - 150k 'Medium'
    -- >= 150k 'High'
WITH standardized_salary_jpf AS(
SELECT
    jpf.job_title_short,
    jpf.salary_year_avg,
    jpf.salary_hour_avg,
    CASE
        WHEN jpf.salary_hour_avg IS NOT NULL THEN jpf.salary_hour_avg * 2080
        WHEN jpf.salary_year_avg IS NOT NULL THEN jpf.salary_year_avg
    END AS standardized_salary,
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
ORDER BY
    standardized_salary ASC
LIMIT 10;