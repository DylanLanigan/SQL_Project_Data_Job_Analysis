/*
Question: what are the top skills based on salary?
- Look at the average salary associated with each skill for Data Engineer jobs
- Focuses on job postings with specified salaries (no NULL values).
- why? It reveals how specific skills can impact earning potential for Data Engineers, providing insights into which skills are most valuable in the job market.
*/

SELECT
      skills,
      ROUND (AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND
      (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
      AND salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY avg_salary DESC
LIMIT 25;

/* 
- Infrastructure and DevOps skills command the highest salaries: Terraform (£223k), Docker (£222k) and Git (£213k) lead the rankings, suggesting strong demand for data engineers with infrastructure automation, containerisation and software engineering expertise.

- Business intelligence skills remain highly valuable: Power BI (£203k) ranks fourth, while Looker, DAX and Cognos also feature in the top 25. This highlights the value of combining data engineering with business intelligence and analytical capabilities.

- Cloud technologies are prominent: BigQuery, Azure and DynamoDB feature in the rankings, reflecting the importance of cloud-based data platforms, scalable storage and modern data infrastructure.

- Systems engineering knowledge is well rewarded: CentOS, Red Hat, Linux and Bash all feature, suggesting that employers value data engineers who understand operating systems, scripting and infrastructure management.

- Specialist analytical and machine learning skills feature strongly: Keras, MATLAB, SAS and Julia suggest that expertise in advanced analytics, statistical computing and machine learning can be valuable in specialised data engineering roles.

- Overall trend: The highest-paying roles appear to favour data engineers with a broad technical skill set spanning DevOps, cloud infrastructure, software engineering and analytics, rather than professionals focused solely on building data pipelines.

[
  {
    "skills": "terraform",
    "avg_salary": "223276"
  },
  {
    "skills": "docker",
    "avg_salary": "222200"
  },
  {
    "skills": "git",
    "avg_salary": "212616"
  },
  {
    "skills": "power bi",
    "avg_salary": "202611"
  },
  {
    "skills": "centos",
    "avg_salary": "175000"
  },
  {
    "skills": "redhat",
    "avg_salary": "175000"
  },
  {
    "skills": "mysql",
    "avg_salary": "166068"
  },
  {
    "skills": "matlab",
    "avg_salary": "162500"
  },
  {
    "skills": "keras",
    "avg_salary": "162500"
  },
  {
    "skills": "sas",
    "avg_salary": "162500"
  },
  {
    "skills": "linux",
    "avg_salary": "155833"
  },
  {
    "skills": "ruby",
    "avg_salary": "151143"
  },
  {
    "skills": "julia",
    "avg_salary": "150000"
  },
  {
    "skills": "dynamodb",
    "avg_salary": "149688"
  },
  {
    "skills": "looker",
    "avg_salary": "148290"
  },
  {
    "skills": "gitlab",
    "avg_salary": "147500"
  },
  {
    "skills": "bash",
    "avg_salary": "147500"
  },
  {
    "skills": "dax",
    "avg_salary": "147500"
  },
  {
    "skills": "powerpoint",
    "avg_salary": "147000"
  },
  {
    "skills": "bigquery",
    "avg_salary": "146696"
  },
  {
    "skills": "cognos",
    "avg_salary": "146385"
  },
  {
    "skills": "airflow",
    "avg_salary": "145810"
  },
  {
    "skills": "azure",
    "avg_salary": "145237"
  },
  {
    "skills": "html",
    "avg_salary": "145000"
  },
  {
    "skills": "css",
    "avg_salary": "145000"
  }
]
*/