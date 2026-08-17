/*Which department has the most referrals*/

SELECT
department_referral,
COUNT(*) AS encounter_count
FROM [dbo].[healthcare_cleaned]
GROUP BY department_referral
ORDER BY encounter_count DESC;