/*
question: what are the top paying data analyst jobs?
# Identify the top 10 highest paying data analyst roles that are available remotely.
# Focuses on the job posting with specified salaries (remove nulls).
# Why? Highlight the top-paying opportunities for data analysts, offering insights into employment options and location flexibility.
*/

--Solution 1
SELECT 
    cd.name as company_name,
    job_title_short,
    job_title,
    COALESCE(salary_year_avg,0) as salary_year_avg
FROM 
    job_postings_fact jpf
LEFT JOIN company_dim cd ON JPF.company_id = cd.company_id
WHERE 
    job_title_short = 'Data Analyst' AND
    (job_location LIKE '%Remote%' or job_location LIKE '%Anywhere%')
ORDER BY 
    salary_year_avg DESC
LIMIT 10;


--Solution 2
SELECT 
    cd.name AS company_name,
    job_title_short,
    job_title,
    salary_year_avg
FROM 
    job_postings_fact jpf
LEFT JOIN company_dim cd ON JPF.company_id = cd.company_id
WHERE 
    job_title_short = 'Data Analyst' and 
    (job_location like '%Remote%' or job_location like '%Anywhere%') AND 
    salary_year_avg IS NOT NULL
ORDER BY 
    salary_year_avg DESC
limit 10;


