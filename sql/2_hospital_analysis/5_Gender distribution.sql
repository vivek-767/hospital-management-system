/*Gender distribution*/
SELECT
patient_gender,
COUNT(*) encounter_count
FROM [dbo].[healthcare_cleaned]
GROUP BY patient_gender
ORDER BY encounter_count DESC