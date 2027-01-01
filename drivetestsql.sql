create database drive;

use drive;

create table empdrive
(EmployeeNumber int primary key,
Department varchar(20),
Monthlyincome int,
Attrition varchar(20),
Overtime varchar(20),
JobRole varchar(20),
TotalWorkingYears int,
YearsSinceLastPromotion int
);

select * from empdrive;

-- Total Number of Employees (Counting EmployeeNumber bcoz its have a primary key)
select distinct count(EmployeeNumber) from empdrive;

-- Employee Count by Department
select count(Department) from empdrive;

-- Average Monthly Income by Department

select department, avg(MonthlyIncome)
from empdrive
Group by Department;

-- Second Highest distinct Monthly Income
select distinct MonthlyIncome
from empdrive
order by  MonthlyIncome Desc
limit 1 offset 1;

-- Top Five employees based on monthly income
select EmployeeNumber,MonthlyIncome
from empdrive 
order by MonthlyIncome Desc
limit 5;

-- Department-wise employee attrition percentage
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS Attrition_Count,
    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Attrition_Percentage
FROM Employee
GROUP BY Department;

-- Employees Working Overtime

select EmployeeNumber 
from empdrive
where Overtime ='yes';


-- Average Working Experience by job role

select JobRole, avg(TotalWorkingYears)
from empdrive
group by JobRole;

-- Department with Highest Attrition Rate
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate
FROM empdrive
GROUP BY Department
ORDER BY Attrition_Rate DESC
LIMIT 1;

-- Employees who have not received a promotion in the last three or more years

select EmployeeNumber 
from empdrive
where YearsSinceLastPromotion >=3;










