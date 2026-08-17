/*Minimum and maximum waiting time*/

SELECT
MIN(patient_waittime) AS minimum_wait_time,
MAX(patient_waittime) AS maximum_wait_time,
ROUND(AVG(patient_waittime), 2) AS average_wait_time
FROM [dbo].[healthcare_cleaned];