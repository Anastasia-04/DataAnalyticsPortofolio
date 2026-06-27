CREATE DATABASE Project_Hospital;
USE Project_Hospital;
SELECT * FROM `hospital er`;

-- Total Patients
SELECT COUNT(*) AS Total_Patients 
FROM `hospital er`;

-- Average wait time
SELECT ROUND(AVG(patient_waittime),1) AS Avg_wait_time
FROM `hospital er`;

-- Average satisfaction
SELECT ROUND(AVG(patient_sat_score),2) AS Avg_sat
FROM `hospital er`
WHERE patient_sat_score IS NOT NULL;

-- Admission rate
SELECT ROUND(SUM(patient_admin_flag='true')*100/COUNT(*),2) AS Admission_Rate 
FROM `hospital er`;

-- Patients by Gender
SELECT patient_gender, COUNT(*) AS Patients
FROM `hospital er`
GROUP BY patient_gender;

 -- Patients by department
 SELECT department_referral, COUNT(*) AS Patients
FROM `hospital er`
GROUP BY department_referral
ORDER BY Patients DESC;

 -- Patients by race
 SELECT patient_race, COUNT(*) AS Patients
FROM `hospital er`
GROUP BY patient_race
ORDER BY Patients DESC;

           -- 2. Patient Analysis--
-- Age distribution
SELECT 
CASE
	WHEN patient_age<18 THEN '0-17'
    WHEN patient_age<35 THEN '18-34'
    WHEN patient_age<50 THEN '35-49'
    WHEN patient_age<65 THEN '50-64'
    ELSE '65+'
END AgeGroup,
COUNT(*) AS Patients
FROM `hospital er`
GROUP BY AgeGroup
ORDER BY Patients DESC;

-- Average wait time by gender
SELECT patient_gender, ROUND(AVG(patient_waittime),1) AS AvgWait
FROM `hospital er`
GROUP BY patient_gender;

-- Average Satisfaction by department
SELECT department_referral,  ROUND(AVG(patient_sat_score),2) AS Avg_sat
FROM `hospital er`
GROUP BY department_referral
ORDER BY AVG(patient_sat_score) DESC;

-- Visits by month
SELECT MONTHNAME(`date`) AS Visit_Month, COUNT(*) AS Total_Visits
FROM `hospital er` 
GROUP BY MONTH(`date`), MONTHNAME(`date`)
ORDER BY MONTH(`date`);

-- Visits by day
SELECT DAYNAME(`date`) AS Visit_DAY, COUNT(*) AS Total_Visits
FROM `hospital er` 
GROUP BY DAYOFWEEK(`date`), DAYNAME(`date`)
ORDER BY DAYOFWEEK(`date`) ;

          -- 3. Hospital Performance--
-- Average wait by department
SELECT department_referral, ROUND(AVG(patient_waittime),1) AS Avg_wait_time
FROM `hospital er`
GROUP BY department_referral
ORDER BY AVG(patient_waittime) DESC;

-- Admissions by department
SELECT department_referral, COUNT(*) AS Admissions
FROM `hospital er`
WHERE patient_admin_flag= 'true'
GROUP BY department_referral;

-- Satisfaction by race
SELECT department_referral, ROUND(AVG(patient_sat_score),2) AS Avg_sat
FROM `hospital er`
WHERE patient_sat_score IS NOT NULL
GROUP BY department_referral;

