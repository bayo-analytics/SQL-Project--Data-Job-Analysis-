# Introduction
📊Dive into the data job market! Focusing on data analyst roles, this project explores 💰top-paying jobs, 🔥in-demand skills, and where 📈 high demand meets high salary in data analytics.
🔍SQL Queries? Check them out here 👉 [project_sql folder](/project_sql/)
# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from the desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.

The data hails from a [SQL Course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.

### The questions I wanted to answer through my SQL queries were:

1. What are the top-paying jobs for my role?
2. What skills are required for these top-paying jobs?
3. What skill are most in demand for Data Analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?
   
# Tools I used
For my deep dive into the Data Analyst job market, I harnessed the power of several key tools:

- **SQL: The backbone of my analysis allowing me to query the database and unearth critical insights.
- **PostgreSQL: The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code: My go-to for database management and executing SQL queries.
- **Git & GitHub: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.
  
# The Analysis
Each query for this project aimed at investigating specific aspects of the data analyst job market. Here is how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying opportunities in the field.

```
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
LIMIT 10;
```
Here is the breakdown of the top data analyst jobs in 2023:
- **Wide Salary Range:** Top 10 paying data analysts roles span from $184,000 to $650,000, indicating significant salary potential in the field.
- **Diverse Employers:** Companies like SmartAsset, Meta, and AT&T are among those offering high salaries, showing a broad interest across different industries.
- **Job Title Variety:** There is a high diversity in job titles, from Data Analyst to Director of Analystics, reflecting varied roles and specializations within data analytics.
💡
![Top Paying Roles](assets\top_paying_data_analyst_roles.png)
# What I learned
# Conclusions

