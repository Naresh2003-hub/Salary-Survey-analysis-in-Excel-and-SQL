use salary_survey;
select * from salary_survey;
-- 1.Average Salary by Industry and Gender
select Gender,count(Industry) as Industry,
(round(Avg(AS_USD))) as Annual_salary
from salary_survey
group by Gender;

--  2.Total Salary Compensation by Job Title
select Job_Title, sum(AS_USD), sum(Additional_Monetary_Compensation_USD),
concat("$ ",sum(AS_USD + Additional_Monetary_Compensation_USD)) as Total_Salary
from salary_survey group by Job_Title;

-- 3.Salary Distribution by Education Level

select Highest_Level_of_Education_Completed,concat("$ ",round(avg(AS_USD),2)) as Avg_Salary,
 concat("$ ",min(AS_USD)) as Min_Salary,
 concat("$ ",max(AS_USD)) as Max_Salary
from salary_survey group by Highest_Level_of_Education_Completed;

-- 4. Number of Employees by Industry and Years of Experience

select count(Industry) as No_Of_Employees,Industry,Years_of_Professional_Experience_Overall
from salary_survey 
group by Industry,Years_of_Professional_Experience_Overall;

-- 5.Median Salary by Age Range and Gender

select Age_Range,Gender,concat("$ ",round(avg(AS_USD),2)) as Median_Salary
from salary_survey
group by Age_Range,Gender
order by Age_Range asc;

-- 6. Job Titles with the Highest Salary in Each Country

select Job_Title,Country,concat("$ ",max(AS_USD)) as Max_Salary
from salary_survey
group by Job_Title,Country;

-- 7. Average Salary by City and Industry

select Industry,City,concat("$ ",round(avg(AS_USD),2)) as Avg_Salary
from salary_survey
group by Industry,City;

-- 8. Percentage of Employees with Additional Monetary Compensation by Gender

select * from salary_survey;
select Gender,
    round(100 * sum(
    case when 
        Additional_Monetary_Compensation > 0 
        then 1 
else 0 
end) / count(*), 2) as Additional_Monetary_Compensation
from salary_survey
group by Gender
order by Gender;

-- 9. Total Compensation by Job Title and Years of Experience

select Job_Title,Years_of_Professional_Experience_in_Field,
concat("$ ",sum(AS_USD+Additional_Monetary_Compensation_USD)) as Total_Salary
from salary_survey
group by Job_Title,Years_of_Professional_Experience_in_Field;

-- 10. Average Salary by Industry, Gender, and Education Level

select Industry,Gender,Highest_Level_of_Education_Completed, concat("$ ",round(avg(AS_USD),2)) as Avg_Salary
from salary_survey
group by Industry,Gender,Highest_Level_of_Education_Completed;