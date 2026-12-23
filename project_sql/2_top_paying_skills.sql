/*
Question: What are skills are required forthe top paying data engineer jobs?
- Use the top paying data engineer jobs identified in the previous query.
- Extract the required skills for these jobs.
-Why? It provides a detailed look at which skills are most valued in the highest paying data engineering roles
      hekpling job seekers understand the skill requirements for top-paying positions.
*/
WITH top_paying_jobs AS (

SELECT
      job_id,
      job_title,
      salary_year_avg,
      name AS company_name
FROM
    job_postings_fact
LEFT JOIN
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Engineer'
    AND (job_location LIKE '%UK%' OR job_location ILIKE '%United Kingdom%')
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;

/*– Python leads the dataset.
Python appears in 5 out of 8 job postings, making it the most frequently requested skill. This reinforces its importance in data engineering workflows, including data processing, automation and pipeline development.

– SQL remains essential.
SQL appears in half of the postings. Its continued presence alongside Python suggests that employers value both programming and database querying capabilities.

– Distributed data processing matters.
Spark appears in 4 postings, while Kafka appears in 3. This suggests that big data processing and event-streaming technologies are important capabilities in several of the higher-paying roles represented in your sample.

– Infrastructure automation is emerging as a supporting skill.
Terraform appears in 3 postings, indicating demand for infrastructure-as-code capabilities alongside traditional data engineering skills.

[
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "sql"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "python"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "azure"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "power bi"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "docker"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "git"
  },
  {
    "job_id": 1837147,
    "job_title": "AI Data Engineer",
    "salary_year_avg": "900000.0",
    "company_name": "Convatec",
    "skills": "terraform"
  },
  {
    "job_id": 1505286,
    "job_title": "AI Data Engineering Lead",
    "salary_year_avg": "350000.0",
    "company_name": "Moonvalley",
    "skills": "python"
  },
  {
    "job_id": 1505286,
    "job_title": "AI Data Engineering Lead",
    "salary_year_avg": "350000.0",
    "company_name": "Moonvalley",
    "skills": "spark"
  },
  {
    "job_id": 1505286,
    "job_title": "AI Data Engineering Lead",
    "salary_year_avg": "350000.0",
    "company_name": "Moonvalley",
    "skills": "airflow"
  },
  {
    "job_id": 1505286,
    "job_title": "AI Data Engineering Lead",
    "salary_year_avg": "350000.0",
    "company_name": "Moonvalley",
    "skills": "kubernetes"
  },
  {
    "job_id": 1505286,
    "job_title": "AI Data Engineering Lead",
    "salary_year_avg": "350000.0",
    "company_name": "Moonvalley",
    "skills": "terraform"
  },
  {
    "job_id": 1966257,
    "job_title": "Data Engineer (Recruiting Analytics)",
    "salary_year_avg": "332500.0",
    "company_name": "Anthropic",
    "skills": "bigquery"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "sql"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "python"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "scala"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "dynamodb"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "aws"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "spark"
  },
  {
    "job_id": 1643844,
    "job_title": "Distinguished Engineer, Data Architect",
    "salary_year_avg": "283500.0",
    "company_name": "ZipRecruiter",
    "skills": "kafka"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "sql"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "python"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "nosql"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "mongodb"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "sql server"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "mysql"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "postgresql"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "mongodb"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "azure"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "databricks"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "spark"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "kafka"
  },
  {
    "job_id": 1344786,
    "job_title": "Data Platform Engineer (Azure)",
    "salary_year_avg": "250000.0",
    "company_name": "Trust in SODA",
    "skills": "terraform"
  },
  {
    "job_id": 207812,
    "job_title": "Head of Data Engineering",
    "salary_year_avg": "249000.0",
    "company_name": "Etsy",
    "skills": "go"
  },
  {
    "job_id": 1759609,
    "job_title": "Principal Data Engineer",
    "salary_year_avg": "185000.0",
    "company_name": "KDR Talent Solutions",
    "skills": "sql"
  },
  {
    "job_id": 1759609,
    "job_title": "Principal Data Engineer",
    "salary_year_avg": "185000.0",
    "company_name": "KDR Talent Solutions",
    "skills": "python"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "nosql"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "mongodb"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "mongodb"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "cassandra"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "spark"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "kafka"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "hadoop"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "node"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "linux"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "centos"
  },
  {
    "job_id": 1976641,
    "job_title": "Data Infrastructure Engineer (Hadoop)",
    "salary_year_avg": "175000.0",
    "company_name": "Magnite",
    "skills": "redhat"
  }
]
*/