SELECT
    jpf.job_id,
    cd.name AS company_name,
    jpf.job_title_short
FROM 
    job_postings_fact as jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id;



SELECT
COUNT(*)
FROM 
    job_postings_fact as jpf
FULL OUTER JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;



SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills,
    sd.type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id  = sd.skill_id;


SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills,
    sd.type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id  = sd.skill_id;


