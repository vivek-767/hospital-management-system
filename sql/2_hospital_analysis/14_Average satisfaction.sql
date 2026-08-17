/*Average satisfaction*/

SELECT
ROUND(AVG(patient_satisfaction_score), 2) AS avg_satisfaction
FROM [dbo].[healthcare_cleaned]