-- SELECT 
--     job_id,
--     job_title_short,
--     salary_year_avg,
--     company_id
-- FROM
--     job_postings_fact

-- SELECT * FROM  company_dim WHERE name in ('Meta','Facebook');


SELECT * 
FROM skills_job_dim
LIMIT 5;

SELECT * FROM skills_dim LIMIT 5;

SELECT * FROM information_schema.tables;

PRAGMA show_tables_expanded;

DESCRIBE job_postings_fact;


