/*Age group distribution*/

SELECT
    CASE
        WHEN patient_age BETWEEN 0 AND 17 THEN '0-17'
        WHEN patient_age BETWEEN 18 AND 30 THEN '18-30'
        WHEN patient_age BETWEEN 31 AND 50 THEN '31-50'
        WHEN patient_age BETWEEN 51 AND 65 THEN '51-65'
        ELSE '65+'
    END AS age_group,
    COUNT(*) AS encounter_count
FROM [dbo].[healthcare_cleaned]
GROUP BY
    CASE
        WHEN patient_age BETWEEN 0 AND 17 THEN '0-17'
        WHEN patient_age BETWEEN 18 AND 30 THEN '18-30'
        WHEN patient_age BETWEEN 31 AND 50 THEN '31-50'
        WHEN patient_age BETWEEN 51 AND 65 THEN '51-65'
        ELSE '65+'
    END
ORDER BY encounter_count DESC;