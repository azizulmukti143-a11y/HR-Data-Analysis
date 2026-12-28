create database hr_data;
use hr_data;


														

CREATE TABLE employee(
Employee_ID	varchar(256) ,
Full_Name varchar(256)	,
Department  varchar(256)	,
Job_Title	varchar(256),
Hire_Date	date,
Performance_Rating	 varchar(256)	,
Experience_Years	integer,
Status varchar(256)	,
Work_Mode	varchar(256)	,
Salary integer	,
Year integer,
Country varchar(256),
City varchar(256),
Age integer ,
Job_Level varchar(256)


);

LOAD DATA  INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/hr_raw.csv' INTO TABLE employee
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

# creating a duplicate table for cleaing employee without doing any changes in  raw data
create table employee_cleaning
like employee;


insert into employee_cleaning
select * from employee;

select *
from employee_cleaning;

-----------------------------------

# data cleaning
# removing extra spaces 

UPDATE employee_cleaning
set  
Employee_ID  =  trim(Employee_ID),
 Full_Name = trim(Full_Name),
 Department = trim(Department),
 Job_Title  =trim(Job_Title),
 Hire_Date  = trim(Hire_Date),
 Performance_Rating  = trim(Performance_Rating),
Experience_Years  =trim(Experience_Years),
Status  =trim(Status),
 Work_Mode =trim(Work_Mode),
 Salary  =trim(Salary),
Year  =trim(Year),
Country =trim(Country),
City  =trim(City),
Age  =trim(Age),
Job_Level =trim(Job_Level);
 
 # replcaing "" to null

 
UPDATE employee_cleaning
set  
Employee_ID  =  nullif(Employee_ID,""),
 Full_Name = nullif(Full_Name,""),
 Department = nullif(Department,""),
 Job_Title  =nullif(Job_Title,""),
 Performance_Rating  = nullif(Performance_Rating,""),
Experience_Years  =nullif(Experience_Years,""),
Status  =nullif(Status,""),
 Work_Mode =nullif(Work_Mode,""),
 Salary  =nullif(Salary,""),
 Year  =nullif(Year,""),
 Country =nullif(Country,""),
 City  =nullif(City,""),
Age  =nullif(Age,""),
 Job_Level =nullif(Job_Level,"");

# checking missing values
select *
from employee_cleaning
where Employee_ID IS NULL  OR Full_Name  IS NULL  OR Department  IS NULL  OR Job_Title  IS NULL  OR Hire_Date  IS NULL  OR Performance_Rating  IS NULL  OR
Experience_Years  IS NULL  OR Status  IS NULL  OR Work_Mode  IS NULL  OR Salary  IS NULL  OR Year  IS NULL  OR Country  IS NULL  OR City  IS NULL  OR
Age  IS NULL  OR Job_Level ;

select count(*)-count(Employee_ID) as Employee_ID,
count(*)-count(Full_Name) as Full_Name,
count(*)-count(Department) as Department,
count(*)-count(Job_Title) as Job_Title,
count(*)-count(Performance_Rating) as Performance_Rating,
count(*)-count(Experience_Years) as Experience_Years,
count(*)-count(Status) as Status,
count(*)-count(Work_Mode) as Work_Mode,
count(*)-count(Salary) as Salary,
count(*)-count(Year) as Year,
count(*)-count(Job_Level) as Job_Level,
count(*)-count(Country) as Country,
count(*)-count(City) as City,
count(*)-count(Age) as Age
from employee_cleaning;
--  performance_rating has 3333  
-- exprience_years has 189322 

#3 checking duplicates
select Employee_ID , count(Employee_ID)
from employee_cleaning
group by Employee_ID
having count(*) >1;
-- No duplicates rows

## checking inconsistency data
-- Employee_ID column
SELECT  distinct Employee_ID FROM hr_data.employee_cleaning;
-- no inconsistncy found

-- Full_Name column
SELECT  distinct Full_Name FROM hr_data.employee_cleaning;
-- no inconsistncy found

-- department column
SELECT  distinct Department FROM hr_data.employee_cleaning;
-- no inconsistncy found

-- Job_Title column
SELECT  distinct Job_Title FROM hr_data.employee_cleaning order by Job_Title asc;
-- no inconsistncy found

-- Performance_Rating column
SELECT  distinct Performance_Rating FROM hr_data.employee_cleaning order by Performance_Rating asc;
-- no inconsistncy found

-- Experience_Years column
SELECT  distinct Experience_Years FROM hr_data.employee_cleaning order by Experience_Years asc;
-- ** negative values 

-- Work_Mode  column 
SELECT  distinct Work_Mode FROM hr_data.employee_cleaning order by Work_Mode asc;
-- no inconsistncy found

-- Salary  column 
SELECT  distinct Salary FROM hr_data.employee_cleaning order by Salary asc;
-- ** negative values 

-- Year
SELECT  distinct Year FROM hr_data.employee_cleaning order by Year asc;
-- no inconsistncy found

-- City COLUMN
SELECT  distinct City FROM hr_data.employee_cleaning order by City asc;
-- NO INCONSISTENCY

-- Age COLUMN
SELECT  distinct Age FROM hr_data.employee_cleaning order by Age asc;
-- NO INCONSISTENCY

-- Job_Level COLUMN
SELECT  distinct Job_Level FROM hr_data.employee_cleaning order by Job_Level asc;
-- NO INCONSISTENCY
-- --------------------------------------
-- Fix in consistency in  Salary, Experience_Years using abs function for fixing negative values


update employee_cleaning
set  
Salary = if(Salary< 0 , null, Salary) ,-- replacing negative vallues with null values
Experience_Years = abs(Experience_Years);   -- using abs func to make it positive
-- -------------------------

-- mean imputation fill null salary valusing mapping table group by on Job_Level ,Department
update  employee_cleaning c 
join ( select  Job_Level ,Department , round(avg(Salary)) as Salary
		from employee_cleaning
        group by Job_Level ,Department ) t 
on c.Job_Level  = t.Job_Level and c.Department = t.Department
set c.Salary = t.Salary
where c.Salary is null;



 -- ------------
 
# filling null cells in performane_rating
 SELECT   Performance_Rating, count(*)*100/(select count(*) from employee_cleaning) as "perc"
 FROM hr_data.employee_cleaning 
 group by Performance_Rating 
 order by perc desc;
 -- using mode imputtion to fill null values
 -- good category dominates than othr  categories 49 %  
 
 update employee_cleaning
 set  
  Performance_Rating = ifnull(Performance_Rating, "Good");
  
  -- ----
# mean imputation using mapping table group by on job_level
 update employee_cleaning e
 join( select Job_Level,round(avg(Experience_Years)) as years
from employee_Cleaning
GROUP BY Job_Level) t
on e.Job_Level = t.Job_Level
set e.Experience_Years = t.years
where e.Experience_Years is null;

# repalce /r literal in job_level column
UPDATE employee_cleaning
SET Job_Level = TRIM(REPLACE(REPLACE(Job_Level, '\r', ''), '\n', ''));


-- -----------------------------------------------------
# EDA
-- -----------------------------------------------------
# 1. total employees
select count(*) as headcounts
from employee_cleaning;
# 20l employees worked in the organisation

# 2. average, min and max age of employee
select avg(Age), min(Age), max(Age)
from employee_cleaning ;
-- average age of employeee is 31

# 3. average experience employee of employee

select avg(Experience_Years)
from employee_cleaning ;
-- average experinece of employee is 6 years

# 4. average, min ,and max salary of an employeee

select avg(Salary), min(Salary), max(Salary)
from employee_cleaning;
--  average salary of employee is 90000, min 33000 and max is 322000;

 # 5. attrition rate
 select avg(case when Status = "Active" then 0 else 1 end)*100 as "attrition_rate(%)"
 from employee_cleaning;
 -- 10% attrition rate

# 6. total employees by their Status

select Status, count(*) as "total_employees"
from employee_Cleaning
group by Status
order by total_employees desc ;

# 7. total employees by their Country

select Country, count(*) as "total_employees"
from employee_Cleaning
group by Country
order by total_employees desc ;

# 8. top 5 city by total employees

select City, count(*) as "total_employees"
from employee_Cleaning
group by City
order by total_employees desc  limit 5 ;

# 9. total employees by age band
with age_group as (select Employee_ID , 
case 
    when Age <25 then "<25"
	when Age >=25 and Age <=34 then "25-34"
	when Age >=35 and Age <=44 then "35-44" else "45+" end as "Age_band"
from employee_Cleaning)
select Age_band , count(Employee_ID) as total_employees
from age_group
group by Age_band;

# 10. Total Headcount by Country and Work Mode
select Country as "Country/Headcount(%)", sum( case when work_mode = "On-site" then 1 else 0 end)*100/count(*) as "On-site",sum(case when work_mode = "Hybrid" then 1 else 0 end)*100/count(*)  as "Hybrid",
sum( case when work_mode = "Remote" then 1 else 0 end)*100/count(*) as "Remote"
from employee_Cleaning
group by Country
order by Remote desc ,Hybrid desc, `On-site` desc;

# 11.  Total Headcount by Department and Work Mode
select Department as "Department/Headcount(%)", avg( case when work_mode = "On-site" then 1 else 0 end)*100 as "On-site",avg(case when work_mode = "Hybrid" then 1 else 0 end)*100  as "Hybrid",
avg( case when work_mode = "Remote" then 1 else 0 end)*100 as "Remote"
from employee_Cleaning
group by Department
order by Remote desc ,Hybrid desc, `On-site` desc;

# 12. Total Headcount by status and Work Mode
select Status as "Status/Headcount(%)", avg( case when work_mode = "On-site" then 1 else 0 end)*100 as "On-site",avg(case when work_mode = "Hybrid" then 1 else 0 end)*100  as "Hybrid",
avg( case when work_mode = "Remote" then 1 else 0 end)*100 as "Remote"
from employee_Cleaning
group by Status
order by Remote desc ,Hybrid desc, `On-site` desc;

#13. which department and job title combination hold the large head count
select Department,Job_Title, count(*)*100/(select count(*) from employee_Cleaning) as "Headcount(%)"
from employee_Cleaning
group by Department,Job_Title
order by Headcount DESC;

# 14. distribution of job level by department 
select Department, avg( case when Job_Level = "Junior" then 1 else 0 end)*100 as "Junior",avg(case when Job_Level = "Mid" then 1 else 0 end)*100  as "Mid",
avg( case when Job_Level = "Senior" then 1 else 0 end)*100 as "Senior",avg( case when Job_Level = "Director" then 1 else 0 end)*100 as "Director"
from employee_Cleaning
group by Department;

# 15. hiring trend over years
with cte as (select Year, count(*) as Hiring
from employee_Cleaning
group by Year)
select *,(Hiring - lag(Hiring) over(order by Year))*100/Hiring as "YoY_growth"
from cte ;

#16. salary - min, max, percentile - 25th, 50th, 75th,avg ,std
with cte as (select Salary, CUME_DIST() over(order by Salary) as Percentile
from employee_Cleaning )
select min(Salary) as min_salary,max(case when Percentile <=0.25 then Salary end ) as "p25",  max(case when Percentile <=0.50 then Salary end ) as "p50",
max(case when Percentile <=0.75 then Salary end ) as "p75",  max(Salary) as "max_salary",round(avg(salary),2) as avg_salary , round(std(salary),2) as std_salary
from cte ;


#17. salary by department - min, max, percentile - 25th, 50th, 75th,avg ,std
with cte as (select Department , Salary, CUME_DIST() over( partition by  Department order by Salary) as Percentile
from employee_Cleaning )
select Department, min(Salary) as min_salary,max(case when Percentile <=0.25 then Salary end ) as "p25",  max(case when Percentile <=0.50 then Salary end ) as "p50",
max(case when Percentile <=0.75 then Salary end ) as "p75",  max(Salary) as "max_salary",round(avg(salary),2) as avg_salary , round(std(salary),2) as std_salary
from cte
group by Department;

#18. salary spread and high to low ratio by job title and jpb level
select Job_Title ,Job_Level, min(Salary) as min_salary,MAx(Salary) as max_salary, round(MAx(Salary)/Min(Salary),2) as ratio_high_to_low,MAx(Salary) - min(Salary) as  salary_spread
from employee_Cleaning
group by Job_Title ,Job_Level
order by Job_Title  asc ,Job_Level asc;


#19. within the same job title and job level does average salary differ by workmode
select Job_Title ,Job_Level, round(avg( case when work_mode = "On-site" then   Salary  end),2) as "on-site" ,round(avg( case when work_mode = "Remote" then   Salary  end),2) as remote ,
round(avg( case when work_mode = "Hybrid" then   Salary  end) ,2)as "Hybrid" 
from employee_Cleaning
group by Job_Title ,Job_Level
order by Job_Title  asc ,Job_Level asc;

#20. overpaid juniors vs underpaid seniorss by averag salary based on experience
with expereince_band as (select Employee_ID , Salary,
case 
    when Experience_Years <=5 then "0-5"
	when Experience_Years >=6 and Experience_Years <=10 then "6-10"
	when Experience_Years >=11 and Experience_Years <=15 then "11-15"
    when Experience_Years >=16 and Experience_Years <=20 then "16-20"
	when Experience_Years >=21 and Experience_Years <=25 then "21-25" else "26+"
    end as "expereince_group"
from employee_Cleaning)
select expereince_group , Avg(Salary) as avg_salary
from expereince_band
group by expereince_group
order by avg_salary asc;


#21. top 3 earners by department

with ranked_table as (select Employee_ID , 
Full_Name , 
Department, Salary,rank() over(partition by Department order by salary desc) as "rnk"
from employee_Cleaning)
select *
from ranked_table
where rnk <=3;

#22 Performance_Rating distribution
select Performance_Rating, count(Employee_ID) as count, count(Employee_ID)*100/(select count(Employee_ID) from employee_Cleaning) as "percent"
from employee_Cleaning
group by Performance_Rating;

#23 in the same job level does average salry increases with better performance
select Job_Level, round(avg( case when Performance_Rating = "Needs Improvement" then   Salary  end),2) as "Needs Improvement" ,round(avg( case when Performance_Rating = "Satisfactory" then   Salary  end),2) as Satisfactory ,
round(avg( case when Performance_Rating = "Good" then   Salary  end) ,2)as "Good" ,round(avg( case when Performance_Rating = "Excellent" then   Salary  end) ,2)as "Excellent" 
from employee_Cleaning
group by Job_Level;


#24. attrition rate vs performance
select Performance_Rating, avg(case when Status = "Active" then 0 else 1 end )*100 as attrition_rate
from employee_Cleaning
group by Performance_Rating;
-- who have performance sttus need improvment have high attrition rate about 19.6% compare to other statuses

# 25. Salary to performance mismatch : identifying employees with  top quatile salary for thier job level who having bad perforamce rating
with cte  as (select Employee_ID,Salary,Job_Level,Performance_Rating,NTILE(4) over(partition by Job_Level order by Salary asc) as "qrt"
from employee_Cleaning
where Status = "Active")
select *
from cte
where qrt = 4 and Performance_Rating =  "Needs Improvement";

#26. top country city pair having high average salary and high headcount
select Country,City,avg(Salary) as avg_salary , count(Employee_ID) as head_count
from employee_Cleaning
group by Country,City
order by avg_salary desc ,head_count  desc




