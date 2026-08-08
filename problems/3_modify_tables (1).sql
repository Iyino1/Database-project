-- Create company_dim table with primary key
COPY company_dim 
FROM 'C:\Users\Niger\OneDrive\Documents\Database project\company_dim2.csv'
DELIMITER ',' CSV HEADER;

COPY skills_dim 
FROM 'C:\Users\Niger\OneDrive\Documents\Database project\skills_dim2.csv'
DELIMITER ',' CSV HEADER;

COPY job_postings_fact (
    job_id,
    company_id,
    job_title_short,
    job_title,
    job_location, 
    job_via,
    job_schedule_type,
    job_work_from_home,
    search_location,
    job_posted_date,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg
)
FROM 'C:\Users\Niger\OneDrive\Documents\Database project\job_postings_fact2.csv'
DELIMITER ',' CSV HEADER;

COPY skills_job_dim 
FROM 'C:\Users\Niger\OneDrive\Documents\Database project\skills_job_dim2.csv'
DELIMITER ',' CSV HEADER;

SELECT *
FROM job_postings_fact
LIMIT 100;