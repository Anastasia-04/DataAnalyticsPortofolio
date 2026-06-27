CREATE DATABASE project;
USE project;
SELECT * FROM hr;

ALTER TABLE hr 
CHANGE COLUMN ï»¿id emp_id VARCHAR(20) NULL;

DESCRIBE hr;

SELECT birthdate FROM hr;

SET sql_safe_updates=0;
UPDATE hr
SET birthdate = CASE
  WHEN birthdate LIKE '%/%' THEN DATE_FORMAT(STR_TO_DATE(birthdate, '%m/%d/%Y'), '%Y-%m-%d')
  WHEN birthdate LIKE '%-%' THEN DATE_FORMAT(STR_TO_DATE(birthdate, '%m-%d-%y'), '%Y-%m-%d')
  ELSE NULL
END;

ALTER TABLE hr
MODIFY COLUMN birthdate DATE;

SELECT birthdate FROM hr;

UPDATE hr
SET hire_date = CASE
  WHEN hire_date LIKE '%/%' THEN DATE_FORMAT(STR_TO_DATE(hire_date, '%m/%d/%Y'), '%Y-%m-%d')
  WHEN hire_date LIKE '%-%' THEN DATE_FORMAT(STR_TO_DATE(hire_date, '%m-%d-%y'), '%Y-%m-%d')
  ELSE NULL
END;

ALTER TABLE hr
MODIFY COLUMN hire_date DATE;

UPDATE hr
SET termdate = IF(termdate IS NOT NULL AND termdate != '', date(str_to_date(termdate, '%Y-%m-%d %H:%i:%s UTC')), '0000-00-00')
WHERE true;

SET sql_mode = 'ALLOW_INVALID_DATES';

ALTER TABLE hr
MODIFY COLUMN termdate DATE;

SELECT termdate FROM hr;

ALTER TABLE hr
ADD COLUMN age INT;

UPDATE hr 
SET age=timestampdiff(YEAR,birthdate,CURDATE());

SELECT birthdate,age FROM hr;

SELECT MIN(age) AS youngest, MAX(age) AS oldest FROM hr;

SELECT COUNT(*) FROM hr WHERE age<18;

/* Q1. What is the gender breakdown of employees in the company? */
SELECT gender,count(*) AS count FROM hr WHERE age>=18 AND termdate='0000-00-00' 
GROUP BY gender;

/* Q2. What is the race/ethnicity breakdown of employees in the company? */
SELECT race, COUNT(*) AS count FROM hr WHERE age>=18 AND termdate='0000-00-00' 
GROUP BY race 
ORDER BY count(*) DESC;

/* Q3. What is the age distribution of employees in the company?*/
SELECT MIN(age) AS youngest, MAX(age) AS oldest FROM hr WHERE age>=18 AND termdate='0000-00-00' ;

SELECT CASE 
	WHEN age>=18 AND age<=24 THEN '18-24'
	WHEN age>=25 AND age<=34 THEN '25-34'
    WHEN age>=35 AND age<=44 THEN '35-44'
    WHEN age>=45 AND age<=54 THEN '45-54'
	WHEN age>=55 AND age<=64 THEN '55-64'
    ELSE '65+'
END AS age_group,
count(*) AS count
FROM hr WHERE age>=18 AND termdate='0000-00-00' GROUP BY age_group
ORDER BY age_group;

SELECT CASE 
	WHEN age>=18 AND age<=24 THEN '18-24'
	WHEN age>=25 AND age<=34 THEN '25-34'
    WHEN age>=35 AND age<=44 THEN '35-44'
    WHEN age>=45 AND age<=54 THEN '45-54'
	WHEN age>=55 AND age<=64 THEN '55-64'
    ELSE '65+'
END AS age_group, gender,
count(*) AS count
FROM hr WHERE age>=18 AND termdate='0000-00-00' GROUP BY age_group, gender
ORDER BY age_group, gender;

/* Q4. How many employees work at headquarters versus remote locations? */
SELECT location, count(*) as count 
FROM hr WHERE age>=18 AND termdate='0000-00-00' GROUP BY location;

/*Q5. What is the average length of employment for employees who have been terminated?*/
SELECT round(avg(datediff(termdate, hire_date))/365,0) AS avg_length_employment FROM hr 
WHERE termdate<= curdate() AND termdate<>'0000-00-00' AND age>=18;

/* Q6. How does the gender distribution vary across departments and job titles?*/
SELECT department,gender,count(*) as count FROM hr
WHERE age>=18 AND termdate='0000-00-00' GROUP BY department,gender
ORDER BY department;

/* Q7.What is the distribution of job titles across the company?*/
SELECT jobtitle, count(*) as count FROM hr 
WHERE age>=18 AND termdate='0000-00-00' GROUP BY jobtitle
ORDER BY jobtitle DESC;

/* Q8. Which department has the highest turnover rate? */
SELECT department, total_count,terminated_count,terminated_count/total_count as termination_rate
FROM ( SELECT department, count(*) as total_count,
SUM(CASE WHEN termdate<> '0000-00-00' AND termdate <= curdate() THEN 1 ELSE 0 END) as terminated_count
FROM hr
WHERE age>=18
GROUP BY department) as subquery
ORDER BY termination_rate DESC;

/* Q9. What is the distribution of employees across locations by city and state? */
SELECT location_state, count(*) as count FROM hr
WHERE age>=18 AND termdate='0000-00-00' GROUP BY location_state
ORDER BY count DESC;

/* Q10. How has the company's employee count changed over time based on hire and term dates? */
SELECT year,hires,terminations,hires-terminations as net_change,
 round((hires-terminations )/hires*100,2) as net_change_percent
 FROM (
	SELECT YEAR(hire_date) as year, count(*) as hires, SUM(CASE WHEN termdate <> '0000-00-00' AND termdate<= curdate() THEN 1 ELSE 0 END) as terminations
    FROM hr 
    WHERE age>=18 GROUP BY YEAR(hire_date)
    ) as subquery
ORDER BY year ASC; 

/* Q11. What is the tenure distribution for each department? */
SELECT department, ROUND(AVG(DATEDIFF(termdate, hire_date)/365),0) as avg_tenure
FROM hr
WHERE termdate <= CURDATE() AND termdate <> '0000-00-00' AND age >= 18
GROUP BY department;
