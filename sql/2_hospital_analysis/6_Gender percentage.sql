/*Gender percentage*/
SELECT
patient_gender,
COUNT(*) AS encounter_count,ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),2)AS percentage
FROM [dbo].[healthcare_cleaned]
GROUP BY patient_gender
ORDER BY encounter_count DESC;