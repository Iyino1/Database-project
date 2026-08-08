ALTER TABLE job_applied
RENAME COLUMN contact TO contact_name;

SELECT *
FROM job_applied

CREATE TABLE data_science_jobs (
    job_id INT PRIMARY KEY,
    job_title TEXT,
    company_name TEXT,
    post_date DATE
);

INSERT INTO data_science_jobs (job_id, job_title, company_name, post_date)
VALUES
(1, 'Data Scientist', 'Tech Innovations', '2023-01-01'),
(2, 'Machine Learning Engineer', 'Data Driven Co', '2023-01-15'),
(3, 'AI Specialist', 'Future Tech', '2023-02-01');

ALTER TABLE data_science_jobs 
ADD COLUMN remote BOOLEAN;

ALTER TABLE data_science_jobs 
ALTER COLUMN remote SET DEFAULT FALSE;

-- insert a new row with the following:
INSERT INTO data_science_jobs (job_id, job_title, company_name, posted_on) VALUES (4, 'Data Scientist', 'Google', '2023-02-05');


