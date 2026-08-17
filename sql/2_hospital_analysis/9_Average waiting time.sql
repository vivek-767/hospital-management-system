/*Average waiting time*/

SELECT
ROUND(AVG(patient_waittime), 2) AS avg_wait_time
FROM [dbo].[healthcare_cleaned];