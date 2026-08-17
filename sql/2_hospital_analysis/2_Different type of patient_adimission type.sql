/*Different type of patient_adimission type*/

SELECT 
patient_admission_flag,
COUNT(*) patient_admission_type
FROM [dbo].[healthcare_cleaned]
GROUP BY patient_admission_flag