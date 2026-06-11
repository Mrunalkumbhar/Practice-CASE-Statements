-- Practice CASE Statements

-- Q1 Categorize employees:
-- Young (<30)
-- Middle (30–50)
-- Senior (>50)

select first_name,age,gender
,case
when age <30 then 'Young'
when age between 30 and 50 then 'Middle'
when age>50 then 'Senior'
end As Categorize_employees
from employee_demographics
order by age asc;


-- Q2 Categorize salaries:
-- Low (<40k)
-- Medium (40k–70k)
-- High (>70k)
select first_name,salary
,case 
when salary<40000 then 'Low'
when salary between 40000 and 70000 then 'Medium'
when salary>70000 then 'High'
end as Categorize_salaries
from employee_salary
order by salary;
-- Q3 Add a bonus to low earners:-- 5% bonus-- Salary (<50k)
select first_name,salary,
case
when salary<50000 then salary*1.05
else 'no bonus'
end as 'salary increment'
from employee_salary;

-- Q4 Add a bonus to high earners:
-- 10% bonus-- Salary (>70k)
select first_name ,salary
,case
when salary>70000 then salary *1.10
else 'salary'
end as 'salary increment'
from employee_salary;
-- Q5 Create a retirement status column:
-- Eligible (age > 60)
select first_name, age , gender
,case 
when age >60 then 'Eligible for retirement'
else 'continue work'
end as 'retirement status'
from employee_demographics;

-- Q6 Create an age group column:
-- Teen (<20)
-- Adult (20–40)
-- Mature (41–60)
-- Senior (61+)
select * ,
case 
when age<20 then 'Teen'
when age between 20 and 40 then 'Adult'
when age between 41 and 60 then 'Mature'
when age>60 then 'Senior'
end as 'age group'
from employee_demographics
order by age;
-- Q7 Create a salary grade:
-- Grade C (<40k)
-- Grade B (40k–70k)
-- Grade A (>70k)
select * ,
case
when salary <40000 then 'Grade C'
when salary between 40000 and 70000 then 'Grade B'
when salary >70000 then 'Grade A'
end as 'salary grade'
from employee_salary;
-- Q8 Show a column called Work_Status:
-- "Part-Time" if salary < 30,000
-- "Full-Time" otherwise
select * ,
case
when salary <30000 then 'Part-Time'
else 'Full-Time'
end as 'called Work_Status'
from employee_salary;

-- Q9 Show a column called Department_Type:
-- "Administration" for Finance and Parks and Recreation
-- "Services" for Healthcare and Library
-- "Other" for remaining departments
select * ,
case 
when department_name='Finance' or  department_name='Parks and Recreation' then 'Administration'
when department_name='Healthcare' or  department_name='Library' then 'Services'
else 'Other'
end as 'Department_Type'
from parks_departments;
-- Q10 Create a column called Experience_Level:
-- Beginner (age < 30)
-- Intermediate (30–45)
-- Expert (>45)
 select * ,
case 
when age<30 then 'Beginner'
when age between 30 and 45 then 'Intermediate'
when age >45 then 'Expert'
end as 'Experience_Level'
from employee_demographics;