/*Question what are the top paying data engineer jobs
- identify the top 10 highest paying data engineer jobs in the UK
- Focuses on job postings with specified salaries (no NULL values).
- why? highlight the highest paying data engineer jobs in the UK, providing insights into which job titles offer the best earning potential for professionals in this field.
*/

SELECT
      job_id,
      job_title,
      job_location,
      job_schedule_type,
      salary_year_avg,
      job_posted_date,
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
LIMIT 10;