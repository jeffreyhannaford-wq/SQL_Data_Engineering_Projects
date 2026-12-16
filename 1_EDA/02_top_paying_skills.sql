/*
Question: What are the highest-paying skills for data engineers in the US?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT 
    sd.skill_id,
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),1) AS median_salary,
    COUNT(jpf.*) AS demand_count,
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    AND jpf.job_country = 'United States'
GROUP BY
    sd.skill_id,
    sd.skills
HAVING
    COUNT(jpf.*) > 75
ORDER BY
    median_salary DESC
LIMIT 25;

/*
Here's a breakdown of the highest-paying skills for US Data Engineers:

Key Insights:
- Terraform is the top-paying skill at $192.8K median salary, though demand is lower compared to major cloud and data tools. (965 postings).
- Other notable skills with both high pay and moderate-to-high frequency include:
  - Spring: $175.5K median salary (172 postings)
  - Neo4j: $170K median salary (91 postings)
  - Jupyter: $156.6K median salary (129 postings)
  - Golang: $156K median salary (140 postings)
  - Kubernetes: $155K median salary (960 postings)
  - Airflow: $154K median salary (2,110 postings)
- Mongo, Graphql, GDPR, and Ruby all appear in the top 25 for pay, each with more than a hundred postings.
- Most skills on the list are no longer extreme statistical outliers with just a handful of postings; instead, many show consistently strong demand.

Takeaway: While the very top-paying skill (terraform) still has less demand than major cloud and data tools, 
most of the top-paying skills have both solid salaries and significant demand. This suggests that learning tools 
like Terraform, Golang, Spring, Neo4j, and especially core data engineering tools (Airflow, Kubernetes) provides
a strong balance between compensation and marketability.

┌──────────┬───────────────┬───────────────┬──────────────┐
│ skill_id │    skills     │ median_salary │ demand_count │
│  int64   │    varchar    │    double     │    int64     │
├──────────┼───────────────┼───────────────┼──────────────┤
│      217 │ terraform     │      192750.0 │          965 │
│      103 │ spring        │      175500.0 │          172 │
│       64 │ neo4j         │      170000.0 │           91 │
│      110 │ jupyter       │      156250.0 │          129 │
│       34 │ golang        │      156000.0 │          140 │
│       11 │ mongo         │      155526.5 │          111 │
│      116 │ graphql       │      155000.0 │          109 │
│      112 │ gdpr          │      155000.0 │          120 │
│       10 │ ruby          │      155000.0 │          103 │
│      224 │ bitbucket     │      155000.0 │          129 │
│      213 │ kubernetes    │      155000.0 │          960 │
│      139 │ ruby          │      155000.0 │          103 │
│       30 │ typescript    │      155000.0 │          112 │
│      104 │ airflow       │      154000.0 │         2110 │
│       27 │ c             │      154000.0 │          159 │
│      220 │ ansible       │      153000.0 │          122 │
│      215 │ git           │      150500.0 │         1411 │
│       61 │ redis         │      150000.0 │          124 │
│       21 │ perl          │      148750.0 │          104 │
│      251 │ slack         │      146250.0 │           76 │
│       99 │ react         │      145750.0 │          138 │
│      185 │ looker        │      145000.0 │          426 │
│       15 │ no-sql        │      145000.0 │           80 │
│       60 │ dynamodb      │      141250.0 │          368 │
│       63 │ elasticsearch │      140000.0 │          200 │
└──────────┴───────────────┴───────────────┴──────────────┘
  25 rows                                       4 columns
*/