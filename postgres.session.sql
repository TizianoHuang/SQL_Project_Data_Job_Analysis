--Practice problem 2

WITH count_of_job_postings AS 
(
SELECT
    company_dim.name AS company_name,
    COUNT(*) AS count_job_postings  
FROM
    company_dim   
LEFT JOIN job_postings_fact
    ON job_postings_fact.company_id = company_dim.company_id    
GROUP BY
    company_name 
)

SELECT *,
CASE
    WHEN count_job_postings < 10 THEN 'Small Company'
    WHEN count_job_postings BETWEEN 10 AND 50 THEN 'Medium Company'
    WHEN count_job_postings > 50 THEN 'Large Company'
END AS Company_size
FROM
    count_of_job_postings  
ORDER BY
    count_job_postings DESC