/*
Question 3: What are the most in-demand skills for data analyst role?
-- Find the count of the number of remote job postings per skill
-- Display the top 5 skills by their demand in remote jobs
-- Include skill ID, name, and count of job postings requiring the skill.
*/


SELECT 
    skills_dim.skills,
    COUNT (skills_job_dim.job_id) AS demand_count
FROM
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id 
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_postings_fact.job_title_short = 'Data Analyst'
AND job_postings_fact.job_work_from_home = TRUE
GROUP BY skills_dim.skills
ORDER BY demand_count DESC
LIMIT 5


/*
SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT (skills_job.job_id) AS no_jobs
FROM
    skills_job_dim AS skills_job
RIGHT JOIN skills_dim
ON skills_job.skill_id = skills_dim.skill_id
WHERE skills_job.job_id IN (
SELECT 
    job_id
FROM
    job_postings_fact
WHERE job_title_short = 'Data Analyst'
AND job_location = 'Anywhere'
)
GROUP BY skills_dim.skill_id
ORDER BY no_jobs DESC
LIMIT 5
*/
