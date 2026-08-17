CREATE DATABASE hospital_analytics;
USE hospital_analytics;

CREATE TABLE patient_flow (
    patient_id VARCHAR(100),
    patient_admission_date DATE,
    patient_admission_time TIME,
    merged VARCHAR(255),
    patient_gender VARCHAR(50),
    patient_age INT,
    patient_race VARCHAR(100),
    department_referral VARCHAR(100),
    patient_admission_flag VARCHAR(50),
    patient_satisfaction_score DECIMAL(5,2),
    patient_waittime INT
);