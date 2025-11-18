/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest-paying Data Analyst jobs from first query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certain skills, 
    helping job seekers understand which skills to develop that align with top salaries
*/

--Solution 1
    SELECT 
        cd.name as company_name,
        job_title_short,
        job_title,
        COALESCE(salary_year_avg,0) as salary_year_avg,
        sd.skills
    FROM 
        job_postings_fact jpf
    LEFT JOIN company_dim cd ON jpf.company_id = cd.company_id
    JOIN skills_job_dim sjd ON sjd.job_id = jpf.job_id
    JOIN skills_dim sd ON sd.skill_id = sjd.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        (job_location LIKE '%Remote%' or job_location LIKE '%Anywhere%')
        AND skillS IS NOT NULL
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10;




--Solution 2
WITH top_paying_jobs AS (
    SELECT 
        cd.name as company_name,
        job_title_short,
        job_title,
        job_id,
        COALESCE(salary_year_avg,0) as salary_year_avg
    FROM 
        job_postings_fact jpf
    LEFT JOIN company_dim cd ON JPF.company_id = cd.company_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        (job_location LIKE '%Remote%' or job_location LIKE '%Anywhere%')
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs 
JOIN skills_job_dim sjd ON sjd.job_id = top_paying_jobs.job_id
JOIN skills_dim sd ON sd.skill_id = sjd.skill_id
ORDER BY
    salary_year_avg DESC;