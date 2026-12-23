/*
Question: what are the most optimal skills to learn ( i.e. skills that are in high demand and have a high earning potential) for data engineers in the UK?
-identify skilla that are in high demand and have a high average salary for data engineers in the UK.
-concentrates on UK positions with specified salaries (no NULL values).
-Why? Targets skills that are both in high demand and have a high earning potential, providing insights into which skills are most valuable for data engineers in the UK job market.
*/
WITH skills_demand AS (
SELECT
      skills_dim.skill_id,
      skills_dim.skills,
      COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND
      (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
      AND salary_year_avg IS NOT NULL
GROUP BY skills_dim.skill_id
), average_salary AS (
SELECT
      skills_job_dim.skill_id,
      ROUND (AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND
      (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
      AND salary_year_avg IS NOT NULL
GROUP BY skills_job_dim.skill_id
)

SELECT
      skills_demand.skill_id,
      skills_demand.skills,
      demand_count,
      avg_salary
FROM skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE demand_count>10
ORDER BY avg_salary DESC, demand_count DESC
LIMIT 25;

-- rewriting the same query more concisely
SELECT
      skills_dim.skill_id,
      skills_dim.skills,
      COUNT(skills_job_dim.job_id) AS demand_count,
      ROUND (AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND
      (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
      AND salary_year_avg IS NOT NULL
GROUP BY skills_dim.skill_id
HAVING COUNT(skills_job_dim.job_id)>10
ORDER BY avg_salary DESC, demand_count DESC
LIMIT 25;