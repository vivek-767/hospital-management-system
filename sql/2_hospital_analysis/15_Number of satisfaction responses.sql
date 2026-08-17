/*Number of satisfaction responses*/

SELECT
    COUNT(patient_satisfaction_score) AS satisfaction_responses
FROM [dbo].[healthcare_cleaned];