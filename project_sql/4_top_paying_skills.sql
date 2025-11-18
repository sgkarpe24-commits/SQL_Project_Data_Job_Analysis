
/*
Answer: What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analyst positions
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and 
    helps identify the most financially rewarding skills to acquire or improve
*/


--solution 1
SELECT 
    skills,
    round(avg(COALESCE(salary_year_avg ,0))) as avg_salary
FROM
    job_postings_fact jpf
JOIN skills_job_dim sjd ON sjd.job_id = jpf.job_id
JOIN skills_dim sd ON sd.skill_id = sjd.skill_id
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    sd.skills
ORDER BY 
    avg_salary DESC

--solution 2
SELECT 
    skills,
    round(avg(salary_year_avg )) as avg_salary
FROM
    job_postings_fact jpf
JOIN skills_job_dim sjd ON sjd.job_id = jpf.job_id
JOIN skills_dim sd ON sd.skill_id = sjd.skill_id
WHERE 
    job_title_short = 'Data Analyst' and
    salary_year_avg is not null
GROUP BY 
    sd.skills
ORDER BY 
    avg_salary DESC