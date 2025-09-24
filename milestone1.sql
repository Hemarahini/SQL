CREATE SCHEMA mile;
CREATE DATABASE survey;

SELECT*FROM salary_data;

Select count(*) FROM salary_data;

-- Average salary by industry and gender:

SELECT Industry,Gender,AVG(Annual_Salary) as "Total sales"
FROM salary_data
GROUP BY Industry,Gender
ORDER BY AVG(Annual_Salary) DESC;

-- Total salary compensation by job title

SELECT Job_Title,SUM(Total_Compensation) 
FROM salary_data
GROUP BY Job_Title
ORDER BY SUM(Total_Compensation)DESC;

-- Salary distribution by education level

SELECT Education_Level,AVG(Annual_Salary),MAX(Annual_Salary),MIN(Annual_Salary)
FROM salary_data
GROUP BY Education_Level
ORDER BY AVG(Annual_Salary) DESC;

-- No of employees by industry and year of experience 

SELECT Industry,Experience_Level_Category,COUNT(*) 
FROM salary_data
GROUP BY Industry,Experience_Level_Category
ORDER BY Industry,Experience_Level_Category;

-- Avg salary by age range and gender 

SELECT Age_Range,Gender,AVG(Annual_Salary) 
FROM salary_data
GROUP BY Age_Range,Gender
ORDER BY Gender;

-- Job title with highest salary in each country

SELECT Country,Job_Title,MAX(Annual_Salary)
FROM salary_data
GROUP BY Country,Job_Title
ORDER BY MAX(Annual_Salary) DESC;	

SELECT 
    country,
    job_title,
    annual_salary
FROM (
    SELECT 
        country,
        job_title,
        annual_salary,
        RANK() OVER (PARTITION BY country ORDER BY annual_salary DESC) AS salary_rank
    FROM salary_data
) ranked
WHERE salary_rank = 1;

-- 	Average salary by City and Industry

SELECT City,Industry,AVG(Annual_salary) 
FROM salary_data
GROUP BY City,Industry
ORDER BY AVG(Annual_Salary) DESC;

-- Percentage of Employees with Additional Monetary Compensation by Gender

SELECT Gender,COUNT(*) AS employee_count,ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM salary_data),2) AS percentage_of_total
FROM salary_data
GROUP BY Gender;

-- Total Compensation by Job Title and Years of Experience

SELECT Job_Title,Experience_Level_Category,SUM(Total_Compensation)
FROM salary_data
GROUP BY Job_Title,Experience_Level_Category
ORDER BY  Job_Title,Experience_Level_Category DESC;

-- Average Salary by Industry, Gender, and Education Level

SELECT Industry,Gender,Education_Level,AVG(Annual_Salary)
FROM salary_data
GROUP BY Industry,Gender,Education_Level
ORDER BY AVG(Annual_Salary) DESC;











