/*Admission distribution*/

SELECT
patient_admission_flag,
COUNT(*) AS encounter_count
FROM [dbo].[healthcare_cleaned]
GROUP BY patient_admission_flag
ORDER BY encounter_count DESC;