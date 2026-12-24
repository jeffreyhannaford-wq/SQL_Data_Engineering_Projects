-- Array Intro
SELECT ['pythin', 'SQL', 'R'] AS skills_array;

WITH skills AS (
SELECT 'python' AS skill
UNION ALL
SELECT 'sql'
UNION ALL 
SELECT 'r'
),
skills_array AS (
    SELECT ARRAY_AGG(skill ORDER BY skill) AS skills
    FROM skills
)
SELECT
    skills[1] AS first_skill,
    skills[2] AS second_skill,
    skills[3] AS third_skill
FROM skills_array;




--Struct Intro
SELECT {skill: 'python', type: 'programming'} AS skill_struct;

WITH skill_struct AS (
SELECT
    STRUCT_PACK(
        skill := 'python',
        type := 'programming'
    ) AS s
)
SELECT
    s.skill,
    s.type
FROM skill_struct;


WITH skill_table AS (
    SELECT 'python' AS skills, 'programming' AS types
    UNION ALL
    SELECT 'sql', 'query language'
    UNION ALL 
    SELECT 'r', 'programming'
)
SELECT STRUCT_PACK(
    skill := skills,
    type := types
) as skill_struct
FROM skill_table;




--Array of Structs
SELECT [
    {skill: 'python', type: 'programming'},
    {skill: 'sql', type: 'query_language'}
] AS skills_array_of_structs;



WITH skill_table AS (
    SELECT 'python' AS skills, 'programming' AS types
    UNION ALL
    SELECT 'sql', 'query language'
    UNION ALL 
    SELECT 'r', 'programming'
),
skills_array_struct AS(
SELECT 
    ARRAY_AGG(
        STRUCT_PACK(
            skill := skills,
            type := types
        )
    ) as array_struct
FROM skill_table
)
SELECT
    array_struct[1].skill,
    array_struct[2].type,
    array_struct[3]
FROM skills_array_struct;


--Map Intro
WITH skill_map AS (
    SELECT MAP {'skill' : 'python', 'type' : 'programming'} AS skill_type
)
SELECT
    skill_type['skill'],
    skill_type['type']
FROM skill_map;


--JSON Intro
WITH raw_skill_json AS (
    SELECT
        '{"skill":"python", "type":"programming"}':: JSON AS skill_json
)
SELECT 
    STRUCT_PACK(
        skill := json_extract_string(skill_json, '$.skill'),
        type := json_extract_string(skill_json, '$.type')
    )
FROM raw_skill_json;



--Final Example #1 - Arrays
--Build a flat skill table for co-workers to access job titles, salary info, and skills in one table
CREATE OR REPLACE TEMP TABLE skills_per_role AS(
SELECT
    jpf.job_id,
    jpf.job_title,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
GROUP BY
    jpf.job_id,
    jpf.job_title,
    jpf.job_title_short,
    jpf.salary_year_avg
);

SELECT * FROM skills_per_role LIMIT 10;


--- From the perspective of a Data Analyst, analyze the median salary per skill

SELECT
    UNNEST(skills_array) AS skill,
    ROUND(MEDIAN(salary_year_avg),0) AS median_salary
FROM skills_per_role
GROUP BY
    UNNEST(skills_array)
ORDER BY
    median_salary DESC;


--Final Example #2 - Array of Structs
--Build a flat skill * type tab;e for co-workers to access job titles, salary info, skills, & type in one table.

CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS(
SELECT
    jpf.job_id,
    jpf.job_title,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type := sd.type,
            skill_name := sd.skills
        )
    ) AS skills_type
FROM job_postings_fact AS jpf 
LEFT JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
GROUP BY
    jpf.job_id,
    jpf.job_title,
    jpf.job_title_short,
    jpf.salary_year_avg
);

SELECT * FROM job_skills_array_struct;

-- From the perspecive of a Data Analyst, analyze the median salary per type of skill

WITH unnest_skill_type AS (
    SELECT
        job_id,
        job_title,
        Job_title_short,
        salary_year_avg,
        UNNEST(skills_type).skill_type AS skill_type,
        UNNEST(skills_type).skill_name AS skill_name,
    FROM job_skills_array_struct
)
SELECT 
    skill_type,
    MEDIAN (salary_year_avg) AS median_salary
FROM unnest_skill_type
GROUP BY skill_type
ORDER BY median_salary DESC;