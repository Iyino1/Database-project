# Introduction
Take a look into the data job market! Focusing on data analyst roles, this project looks at the top paying jobs,
In demand skills, and the demand for high salary jobs in data analytics.

SQL queries? you can check them out in: [project_sql folder](/project_sql/)

# Background
Wanting to broaden my understanding of sql and work on a project involving data. I decided to work on this project looking at the data analyst job market. Specifically to look for the top-paid and in-demand skills.

The data I used comes from [SQL Course] (https://lukebarousse.com/sql). It's packed with insights on job titiles, and essential information

### The goal of my SQL queries are:
1. What are the top-paying data analyst jobs?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?


# Tools I Used
Here where the tools that I used for this project:

- **SQL:** The primary tool that I used for this project, I used it to query the database and filter for the specific information I need.

- **PostgreSQL:** This was my chosen database management system. It was idfeal for handling all the job posting data.

- **Visual Studio Code:** This was the code editor I used for database management and executing my SQL queries

- **Git and Github:** Lastly Github was helping for version control and sharing my SQL scripts and ensuring I can track my project.

# The Analysis
Each query for this project is aimed at  investigating specific aspects of the data analyst job market. Here is one of the queries I worked on.

### 1. Top paying Data Analyst Jobs
To identify the highest paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs.

```sql
SELECT
job_id,
job_title,
job_location,
job_schedule_type,
salary_year_avg,
job_posted_date,
NAME AS company_name
FROM
job_postings_fact
LEFT JOIN company_dim 
ON job_postings_fact.company_id = company_dim.company_id
WHERE
job_title_short = 'Data Analyst' AND
job_location = 'Canada' AND
salary_year_avg IS NOT NULL
ORDER BY
salary_year_avg DESC
LIMIT 10
```
Here were the top analysts jobs om 2023:
- **Wide Salary Range:** Top 10 paying data analyst roles span from 184,000 to $650,000, indicating significant sakary potential.

- **Diverse Employers:** Companies like Meta, AT&T, etc are some of the jobs offering high salaries

-**Job Title Variety:** There is a high diversity in job titles, from Data analyst to Director of Analytics.

### 2. Top Paying Job Skills
To identify the most valuable skills, I joined the highest-paying Data Analyst positions in Canada with their required skills. This reveals which specific tools and technologies command the highest salaries in the market.

```sql
WITH top_paying_jobs AS (
SELECT
job_id,
job_title,
salary_year_avg,
NAME AS company_name
FROM
job_postings_fact
LEFT JOIN company_dim 
ON job_postings_fact.company_id = company_dim.company_id
WHERE
job_title_short = 'Data Analyst' AND
job_location = 'Canada' AND
salary_year_avg IS NOT NULL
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
salary_year_avg
```
Here were the top skills for the highest-paying Data Analyst jobs in 2023:
- **SQL:** is leading with a count of 8.
- **Python:** follows closely with a count of 7.
- **Tableau:** comes third with a count of 6

### 3 In-Demand Skills for Data Analysts
The query helps identify the skills most frequently requested in job postings, focusing on areas in high demand.

```sql
SELECT 
skills,
COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst' AND
job_work_from_home = True
GROUP BY
skills
ORDER BY
demand_count DESC
LIMIT 5
```
- **SQL** and **Excel** are fundamental,emphasizing the need for strong skills in data processing and spreadsheet manipulation.

- Programming and visualizations tools like **Python**, **Tableau**, **Power BI** are essential.

### 4 Skills Based on Salary
Exploring the average salaries associated with different revealed which skills are the highest paying

```sql
SELECT 
skills,
ROUND(AVG(salary_year_avg), 0) AS med_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst' AND
salary_year_avg IS NOT NULL
GROUP BY
skills
ORDER BY
med_salary DESC
LIMIT 25
```
Here is a breakdown of the results for the top paying skills for Data Analysts:

**High Demand For Big Data & ML Skills:** top salaries are commanded by analysts skilled in big data technologies(PySpark, Couchbase), machine learning tools(DataRobot, Jupyter) and Python libraries(Pandas,NumPy).

**Software Development & Deployment Proficiency:** Knowledge in development and deployment tools(Gitlab,Kubernetes) Indicates a lucratuve crossover between data analysis and engineering.

**Cloud Computing Expertise:** Familiarity with cloud and data engineering tools(Elasticsearch, Databricks, GCP) underscores the growing importance of cloud-based analytics environments.

### 5 Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

``` SQL
WITH skills_demand AS (
SELECT 
skills_dim.skill_id,
skills_dim.skills,
COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst'
AND salary_year_avg IS NOT NULL
AND job_work_from_home = True
GROUP BY
skills_dim.skill_id
), average_salary AS(
SELECT 
skills_job_dim.skill_id,
ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS med_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
job_title_short = 'Data Analyst'
AND salary_year_avg IS NOT NULL
AND job_work_from_home = True
GROUP BY
skills_job_dim.skill_id
)

SELECT
skills_demand.skill_id,
skills_demand.skills,
demand_count,
med_salary
FROM
skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE
demand_count>10
ORDER BY
demand_count DESC,
med_salary DESC
LIMIT 25;
```
Here is a breakdown for the most optimal skills for Data Analysts in 2023

**High-Demand Programming Languages:** Python and R are in high demand accounting for 236 and 148 respectively. Even with this demand the average salaries are around $101,397 for Python and $100,499 for R

**Cloud Tools and Technologies:** Skills in specialized tecnologies such as Snowflake, Azure, AWS, and BigQuery show significant demand with relatively high average salaries.

# What I learned
I learned the various ways you can use SQL to tell a story with data.

- I improved my query crafring with creating and merging tables

- Fined tuned my puzzle-solving skills when searching for specific information within queries
# Conclusions

This project helped to enhance my SQL skills. By giving myself a specific amount of information to look for I was able to grasp a full range of SQL techniques and tools which only served to broaden my understanding.


random