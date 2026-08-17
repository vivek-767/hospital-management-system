/*How many unique patients*/
SELECT COUNT(DISTINCT patient_id) AS unique_patients
FROM [dbo].[healthcare_cleaned];