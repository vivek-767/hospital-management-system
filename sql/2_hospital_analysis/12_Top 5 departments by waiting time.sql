/*Top 5 departments by waiting time*/

SELECT TOP 5
department_referral,
ROUND(AVG(patient_waittime), 2) AS avg_wait_time
FROM [dbo].[healthcare_cleaned]
GROUP BY department_referral
ORDER BY avg_wait_time DESC
