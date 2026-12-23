/*
Question: what are the top demanded skills for data engineer jobs? 
- Join job postings to inner join table table similiar to query 2
-identify the top 5 demanded skills for data engineer jobs
-focus on all job postings
-Why? Highlight the top demanded skills for data engineer jobs, offering insights into employers and skill trends.
*/ 

SELECT
      skills,
      COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND
      (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5;