/*
Question: What are the top paying jobs?
-- Identify the top 10 highest paying data analyst roles that are available remotely.
-- Focuses on job postings with specified salaries (remove nulls)
-- Why? Highlight the top paying opportunities for data analysts, offering insights into our final problem.
*/

SELECT
    job_postings.job_id,
    job_postings.job_title,
    companies.name,
    job_postings.job_location,
    job_postings.job_schedule_type,
    job_postings.salary_year_avg,
    job_postings.job_posted_date
FROM
    job_postings_fact AS job_postings
LEFT JOIN company_dim AS companies
ON job_postings.company_id = companies.company_id
WHERE 
    job_postings.job_title_short = 'Data Analyst' 
AND job_postings.job_location = 'Anywhere'
AND job_postings.salary_year_avg IS NOT NULL
ORDER BY job_postings.salary_year_avg DESC
LIMIT 10