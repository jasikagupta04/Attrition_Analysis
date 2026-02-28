CREATE TABLE attrition 
(	Age INT,
	Attrition CHAR(5),
	BusinessTravel	CHAR(30),
	DailyRate INT,
	Department CHAR(30),
	DistanceFromHome INT,
	Education	INT,
	EducationField	CHAR(30),
	EmployeeCount	INT,
	EmployeeNumber	INT,
	EnvironmentSatisfaction INT,
	Gender	CHAR(10),
	HourlyRate	INT,
	JobInvolvement	INT,
	JobLevel INT,
	JobRole	CHAR(40),
	JobSatisfaction	INT,
	MaritalStatus	CHAR(30),
	MonthlyIncome	INT,
	MonthlyRate	INT,
	NumCompaniesWorked INT,	
	Over18	CHAR(1),
	OverTime	CHAR(5),
	PercentSalaryHike	INT,
	PerformanceRating	INT,
	RelationshipSatisfaction	INT,
	StandardHours	INT,
	StockOptionLevel	INT,
	TotalWorkingYears	INT,
	TrainingTimesLastYear	INT,
	WorkLifeBalance	 INT,
	YearsAtCompany	INT,
	YearsInCurrentRole	INT,
	YearsSinceLastPromotion	 INT,
	YearsWithCurrManager INT);
---------------

ALTER TABLE attrition
DROP COLUMN dailyrate, 
DROP COLUMN employeecount, 
DROP COLUMN hourlyrate, 
DROP COLUMN monthlyrate;
----------------

SELECT * FROM attrition;

SELECT * FROM attrition
WHERE attrition = 'Yes';
----------------

SELECT COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition;
----------------

SELECT CASE WHEN age <= 24 THEN '18-24 Years'
			WHEN age BETWEEN 25 AND 35 THEN '25-35 Years'
			WHEN age BETWEEN 36 AND 45 THEN '36-45 Years'
			ELSE '45+ Years' END AS age_group,
COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY age_group
ORDER BY attrition_rate DESC;
----------------

SELECT CASE WHEN yearsatcompany <= 2 THEN '0-2 Years'
			WHEN yearsatcompany BETWEEN 3 AND 5 THEN '3-5 Years'
			WHEN yearsatcompany BETWEEN 6 AND 10 THEN '6-10 Years'
			ELSE '10+ Years' END AS employee_tenure,
COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY employee_tenure
ORDER BY attrition_rate DESC;
----------------

SELECT department, COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY department
ORDER BY attrition_rate DESC;
----------------

SELECT jobrole, COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY jobrole
ORDER BY attrition_rate DESC;
----------------

SELECT businesstravel, COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY businesstravel
ORDER BY attrition_rate DESC;
----------------

SELECT department, overtime, COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY department, overtime
ORDER BY department, overtime ASC;
----------------

WITH dept AS(SELECT department, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS dept_attrition 
FROM attrition
GROUP BY department)
	
SELECT d.department, a.overtime, COUNT(*) AS total_employees,
	ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END),2) AS attrition_count,
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS overtime_rate,
	d.dept_attrition
FROM attrition a 
JOIN dept d ON a.department = d.department
GROUP BY d.department, a.overtime, d.dept_attrition
ORDER BY d.department, a.overtime;
----------------

WITH attr_salary AS(SELECT department, overtime, COUNT(*) AS employee_count,
	AVG(monthlyincome) AS avg_salary, 
	MIN(monthlyincome) AS min_salary, 
	MAX(monthlyincome) AS max_salary,
	ROUND(100* SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS dept_attr_rate
	FROM attrition
	GROUP BY department, overtime)

SELECT a.department, a.overtime, s.employee_count, ROUND(s.avg_salary,2) AS avg_salary, s.min_salary, 
	s.max_salary, s.dept_attr_rate,
	SUM(CASE WHEN a.monthlyincome > s.avg_salary THEN 1 ELSE 0 END) AS abv_avg_salary,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS overtime_attr_rate
FROM attrition a
JOIN attr_salary s ON a.department = s.department AND a.overtime = s.overtime
GROUP BY a.department, a.overtime, s.employee_count, s.avg_salary, s.min_salary, 
	s.max_salary, s.dept_attr_rate
ORDER BY a.department, a.overtime DESC;
----------------

SELECT overtime, COUNT(*) AS emp_count, 
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS count_attr,
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY overtime;  
----------------

SELECT department, jobsatisfaction, overtime, COUNT(*) AS emp_count,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attr_count,
ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
GROUP BY department, jobsatisfaction, overtime
	ORDER BY department, jobsatisfaction, overtime DESC;
-----------------

SELECT jobsatisfaction, COUNT(*) AS emp_count,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attr_count,
ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
GROUP BY jobsatisfaction
	ORDER BY jobsatisfaction ASC;
----------------

SELECT environmentsatisfaction, COUNT(*) AS emp_count, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY environmentsatisfaction; 
------------------

SELECT worklifebalance, COUNT(*) AS emp_count, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY worklifebalance; 
--------------------

SELECT CASE WHEN totalworkingyears <= 2 THEN '0-2 Years'
			WHEN totalworkingyears BETWEEN 3 AND 5 THEN '3-5 Years'
			WHEN totalworkingyears BETWEEN 6 AND 10 THEN '6-10 Years'
			WHEN totalworkingyears BETWEEN 10 AND 20 THEN '10-20 Years'
			ELSE '20+ Years' END AS work_ex,
COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY work_ex
ORDER BY attrition_rate DESC;
---------------------------

SELECT maritalstatus, COUNT(*) AS emp_count, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate,
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attr_count
	FROM attrition
	GROUP BY maritalstatus; 
---------------------------

SELECT educationfield, education, COUNT(*) AS emp_count, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY educationfield, education
	ORDER BY educationfield, education;
---------------------------

SELECT educationfield, COUNT(*) AS emp_count, 
	SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attr_count,
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY educationfield
	ORDER BY educationfield;
---------------------------

SELECT distancefromhome, COUNT(*) AS emp_count, 
	ROUND(100*SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS attr_rate
FROM attrition
	GROUP BY distancefromhome;
---------------------------

SELECT CASE WHEN age <= 24 THEN '18-24 Years'
			WHEN age BETWEEN 25 AND 35 THEN '25-35 Years'
			WHEN age BETWEEN 35 AND 45 THEN '35-45 Years'
			ELSE '45+ Years' END AS age_group,
overtime,
COUNT(*) AS employee_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY age_group, overtime
ORDER BY age_group, overtime DESC;
----------------

WITH ot_tenure AS (SELECT CASE WHEN age <= 24 THEN '18-24 Years'
			WHEN age BETWEEN 25 AND 35 THEN '25-35 Years'
			WHEN age BETWEEN 35 AND 45 THEN '35-45 Years'
			ELSE '45+ Years' END AS age_group,
overtime,
COUNT(*) AS emp_count,
SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
ROUND(100* SUM(CASE WHEN attrition = 'Yes' Then 1 ELSE 0 END) / COUNT(*), 2 ) attrition_rate
FROM attrition
GROUP BY age_group, overtime
ORDER BY age_group, overtime DESC)

SELECT age_group, SUM(emp_count) AS emp_count, 
	SUM(attrition_count) AS total_attr,
	SUM(CASE WHEN overtime ='Yes' THEN emp_count ELSE 0 END) AS overtime_count,
	SUM(CASE WHEN overtime ='Yes' THEN attrition_count ELSE 0 END) AS overtime_attr_count,
ROUND(100*SUM(CASE WHEN overtime = 'Yes' THEN attrition_count ELSE 0 END)/SUM(attrition_count),2) AS ot_attr_rate
FROM ot_tenure
	GROUP BY age_group
	ORDER BY age_group ASC;
