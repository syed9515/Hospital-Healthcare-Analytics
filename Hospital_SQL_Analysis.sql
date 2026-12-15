CREATE DATABASE hospital_analytics;

USE hospital_analytics;


CREATE TABLE hospital_patients (
patient_id VARCHAR(50) PRIMARY KEY,
age INT,
age_group 	VARCHAR(20),
gender VARCHAR(10),
state VARCHAR(50),
city VARCHAR (80),
region VARCHAR(30),
urban_rural VARCHAR(20),
disease_name VARCHAR(100),
disease_category VARCHAR(50),
severity VARCHAR(20),
diagnosis_date DATE,
year SMALLINT,
month VARCHAR(15),
season VARCHAR(20),
symptoms TEXT,
comorbidity VARCHAR(100),
smoking_status VARCHAR(30),
alcohol_use VARCHAR(30),
bmi DECIMAL(5,2),
blood_group VARCHAR(5),
income_level VARCHAR(20),
insurance_status VARCHAR (30),
treatment_type VARCHAR(50),
hospital_type VARCHAR(30),
days_hospitalized INT,
treatment_cost_inr BIGINT,
outcome VARCHAR(30),
death_flag TINYINT,
cause_of_death VARCHAR(150),
recovery_days INT NULL,
follow_up_required VARCHAR(5)

);

SHOW TABLES;




TRUNCATE TABLE hospital_patients;

ALTER TABLE hospital_patients
MODIFY COLUMN recovery_days VARCHAR(20) NULL;


SELECT COUNT(*) FROM hospital_patients;



--- DATA VALIDATION

-- Check total and unique patients
SELECT COUNT(*) AS total_orders,
COUNT(DISTINCT patient_id) AS unique_patients,
SUM(patient_id IS NULL) AS missing_patient_ids
FROM hospital_patients;

-- Check duplicate patient IDs
SELECT Patient_id, COUNT(*) AS duplicate_count
FROM hospital_patients
GROUP BY patient_id
HAVING COUNT(*) > 1;


-- Check missing values
SELECT SUM(recovery_days IS NULL) AS missing_recovery_days,
SUM(cause_of_death IS NULL) AS missing_death_cause 
FROM hospital_patients;


-- DESCRIBE hospital_patients;
DESCRIBE hospital_patients;

ALTER TABLE hospital_patients
MODIFY COLUMN recovery_days INT NULL;


-- Analysis 1 — Patient Demographics

-- Query 1: Age-group distribution

SELECT age_group, COUNT(*) AS total_patients,
ROUND(COUNT(*)* 100.0/ (SELECT COUNT(*) FROM hospital_patients),
2) AS patient_percentage
FROM hospital_patients
GROUP BY age_group
ORDER BY total_patients DESC;


-- Query 2: Gender distribution

SELECT gender, COUNT(*) AS total_patients,
ROUND (COUNT(*)*100 / (SELECT COUNT(*) FROM hospital_patients),2)
AS percentage
FROM hospital_patients
GROUP BY gender
ORDER BY total_patients DESC;


-- Query 3: State-wise patient distribution

SELECT state, COUNT(*)  AS total_patients
FROM hospital_patients
GROUP BY state
ORDER BY total_patients DESC
LIMIT 10;


-- Analysis 2 — Disease & Treatment Analysis


-- Query 4 — Top 10 diseases
SELECT disease_name, COUNT(*) AS total_patients
FROM hospital_patients
GROUP BY disease_name
ORDER BY total_patients DESC
LIMIT 10;

-- Query 5 — Disease category distribution

SELECT disease_category, COUNT(*) AS total_patients,
ROUND(COUNT(*)*100/(SELECT COUNT(*) FROM hospital_patients),2)
AS percentage
FROM hospital_patients
GROUP BY disease_category
ORDER BY total_patients DESC;

-- Query 6 — Severity analysis

SELECT severity, COUNT(*) AS total_patients
FROM hospital_patients
GROUP BY severity
ORDER BY total_patients DESC;

-- Query 7 — Treatment type analysis

SELECT treatment_type,COUNT(*) AS total_patients,
ROUND(AVG(treatment_cost_inr),2)
AS avg_treatment_cost
FROM hospital_patients
GROUP BY treatment_type
ORDER BY total_patients DESC;


-- Analysis 3 — Hospital Performance & Patient Outcomes

-- Query 8 — Patient outcome analysis
SELECT outcome, COUNT(*) AS total_patients,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM hospital_patients),2)
AS outcome_percentage
FROM hospital_patients
GROUP BY outcome
ORDER BY total_patients DESC;

-- Query 9 — Hospital type performance

SELECT hospital_type, COUNT(*)  AS total_patients,
ROUND(AVG(days_hospitalized),2) AS avg_stay_days,
ROUND(AVG(treatment_cost_inr),2) AS avg_treatment_cost
FROM hospital_patients
GROUP BY hospital_type
ORDER BY total_patients DESC;


-- Query 10 — Mortality rate analysis

SELECT hospital_type, COUNT(*) AS total_patients,
SUM(death_flag) AS total_deaths,
ROUND(SUM(death_flag)*100/COUNT(*),2) AS mortality_percentage
FROM hospital_patients
GROUP BY hospital_type
ORDER BY total_patients DESC;


-- Query 11 — Follow-up requirement analysis
SELECT follow_up_required, COUNT(*) AS total_patients,
ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM hospital_patients),2)
AS percentage
FROM hospital_patients
GROUP BY follow_up_required
ORDER BY total_patients DESC;


-- Query 12 — Average treatment cost by severity
SELECT severity, COUNT(*) AS total_patients,
ROUND(AVG(treatment_cost_inr),2) AS avg_treatment_cost,
MIN(treatment_cost_inr) AS minimum_cost,
MAX(treatment_cost_inr) AS maximum_cost
FROM hospital_patients
GROUP BY severity
ORDER BY avg_treatment_cost DESC;


-- Analysis 4

-- Query 13 — Region-wise patient distribution

SELECT region, COUNT(*) AS total_patients,
ROUND(COUNT(*)*100 /(SELECT COUNT(*) FROM hospital_patients),2)
AS patient_percentage
FROM hospital_patients
GROUP BY region
ORDER BY total_patients DESC;


-- Query 14 — Top 10 cities by patient count
SELECT state,city,COUNT(*) AS top_cities
FROM hospital_patients
group by state,city
ORDER BY top_cities DESC
LIMIT 10 ;


-- Query 15 — Urban vs Rural patient distribution
SELECT urban_rural, COUNT(*) AS total_patients,
ROUND(COUNT(*)*100 / (SELECT COUNT(*) FROM hospital_patients),2)
AS patient_percentage
FROM hospital_patients
GROUP BY urban_rural
ORDER BY total_patients DESC;


-- Query 16 — Disease distribution by region

SELECT
    region,
    disease_name,
    COUNT(*) AS total_patients
FROM hospital_patients
GROUP BY region, disease_name
ORDER BY region, total_patients DESC;


-- Query 17 — State-wise treatment cost 

SELECT
    state,
    COUNT(*) AS total_patients,
    ROUND(AVG(treatment_cost_inr), 2) AS avg_treatment_cost,
    SUM(treatment_cost_inr) AS total_treatment_cost
FROM hospital_patients
GROUP BY state
ORDER BY avg_treatment_cost DESC
LIMIT 10;


-- Analysis 5: Advanced SQL

-- Query 18 — CTE (Common Table Expression)
WITH disease_summary AS (SELECT disease_category, COUNT(*)
 AS total_patients FROM hospital_patients
 GROUP BY disease_category)
SELECT disease_category, total_patients FROM disease_summary
WHERE total_patients > 1000
ORDER BY total_patients DESC;


-- Query 19 — Subquery 

SELECT patient_id,
 disease_name,
 treatment_type,
 treatment_cost_inr
FROM hospital_patients
WHERE treatment_cost_inr > 
(SELECT AVG(treatment_cost_inr) FROM hospital_patients)
ORDER BY treatment_cost_inr DESC
LIMIT 20;


-- Query 20 — ROW_NUMBER()

WITH disease_ranking AS (
SELECT region,disease_name,COUNT(*) AS total_patients 
FROM hospital_patients 
GROUP BY region,disease_name)

SELECT region,disease_name,total_patients,
ROW_NUMBER() OVER (
PARTITION BY region 
ORDER BY total_patients DESC) AS disease_rank
FROM disease_ranking;


-- Query 21 — RANK() vs DENSE_RANK()

SELECT hospital_type,ROUND(AVG(treatment_cost_inr),2) AS avg_cost,
RANK()OVER(
ORDER BY AVG(treatment_cost_inr) DESC)
AS cost_rank,
DENSE_RANK()OVER(
ORDER BY AVG(treatment_cost_inr) DESC)
AS dense_cost_rank
FROM hospital_patients
GROUP BY hospital_type;


-- Query 22 — CASE statement

SELECT patient_id,age,
CASE 	
	WHEN age < 18 THEN 'child'
    WHEN age BETWEEN  18 AND 35 THEN 'Young Adult'
    WHEN age BETWEEN  36 AND 59 THEN 'Middle Aged'
    ELSE 'senior'
END   AS age_category
FROM hospital_patients
LIMIT 20;


-- Query 23 — Conditional aggregation

SELECT COUNT(*) AS total_patients,
SUM(CASE 
		WHEN outcome = 'Recovered' THEN 1
        ELSE 0
	END) AS recovered_Patients,
SUM(CASE
		WHEN outcome LIKE 'chronic%' THEN 1 
        ELSE 0 
	END ) AS chronic_patients,
SUM(CASE
		WHEN death_flag = 1 THEN 1
        ELSE 0
	END)  AS deceased_patients
FROM hospital_patients;


-- SQL Business Insights

-- 1 — Overall Healthcare KPI Summary

SELECT
    COUNT(*) AS total_patients,
    COUNT(DISTINCT patient_id) AS unique_patients,
    ROUND(AVG(age), 2) AS average_age,
    ROUND(AVG(treatment_cost_inr), 2) AS avg_treatment_cost,
    ROUND(AVG(days_hospitalized), 2) AS avg_hospital_stay,
    ROUND(AVG(recovery_days), 2) AS avg_recovery_days,
    SUM(death_flag) AS total_deaths
FROM hospital_patients;

-- 2 — Understand patient outcomes

SELECT
    outcome,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM hospital_patients),
        2
    ) AS percentage
FROM hospital_patients
GROUP BY outcome
ORDER BY total_patients DESC;


-- Step 3 — Mortality analysis

SELECT
    disease_name,
    COUNT(*) AS total_patients,
    SUM(death_flag) AS total_deaths,
    ROUND(
        SUM(death_flag) * 100.0 / COUNT(*),
        2
    ) AS mortality_rate
FROM hospital_patients
GROUP BY disease_name
ORDER BY mortality_rate DESC;



-- Validate Power BI results using MySQL


-- Validate overall KPIs

SELECT
    COUNT(*) AS total_patients,
    ROUND(AVG(treatment_cost_inr), 2) AS avg_treatment_cost,
    ROUND(SUM(treatment_cost_inr) / 10000000, 2) AS total_cost_cr,
    ROUND(AVG(days_hospitalized), 2) AS avg_hospital_stay,
    ROUND(AVG(recovery_days), 2) AS avg_recovery_days
FROM hospital_patients;
	
-- Validate clinical outcomes

SELECT
    COUNT(*) AS total_patients,
    SUM(CASE WHEN outcome = 'Deceased'
        THEN 1 ELSE 0 END) AS total_deaths,
    ROUND(100.0 * SUM(CASE WHEN outcome = 'Deceased'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS mortality_rate,
    ROUND(100.0 * SUM(CASE WHEN outcome = 'Recovered'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS recovery_rate,
    ROUND(100.0 * SUM(CASE WHEN follow_up_required = 'Yes'
        THEN 1 ELSE 0 END) / COUNT(*), 2) AS follow_up_rate
FROM hospital_patients;



