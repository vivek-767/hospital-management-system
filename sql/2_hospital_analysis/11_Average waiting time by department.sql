/*Average waiting time by department*/

SELECT
department_referral,
COUNT(*) AS encounter_count,
ROUND(AVG(patient_waittime), 2) AS avg_wait_time
FROM [dbo].[healthcare_cleaned]
GROUP BY department_referral
ORDER BY avg_wait_time DESC;