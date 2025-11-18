/*
Answer: What are the most optimal skills to learn (aka it’s in high demand and a high-paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Analyst roles
- Concentrates on remote positions with specified salaries
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries), 
    offering strategic insights for career development in data analysis
*/
with high_demand_skills as(
    SELECT 
        sd.skills,
        COUNT(sjd.job_id) AS demand_cnt
    FROM 
        job_postings_fact jpf
    JOIN skills_job_dim sjd ON sjd.job_id = jpf.job_id
    JOIN skills_dim sd ON sd.skill_id = sjd.skill_id
    WHERE 
        job_title_short = 'Data Analyst'
        AND skillS IS NOT NULL
        AND job_location = 'Anywhere'
    GROUP BY 
        sd.skills
    ORDER BY 
        demand_cnt DESC
    LIMIT 5
),
high_paying_skill as(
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
)


SELECT 
    high_demand_skills.skills,
    high_paying_skill.avg_salary
FROM 
    high_demand_skills
left join high_paying_skill on high_demand_skills.skills = high_paying_skill.skills