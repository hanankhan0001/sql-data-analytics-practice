-- Hospital Data Analysis (PostgreSQL) - assignment from the 30 Days SQL Micro Course
-- The Hospital table was loaded from the course's data file (not included in this repo).

create table Hospital (
		Hospital_Name Varchar (50),
		Location varchar (50),
		Department Varchar(50),
		Doctors_Count Int,
		Patients_Count Int,
		Admission_Date text,
		Discharge_date text,
		Medical_Expenses Numeric(10,2)
			
);

ALTER TABLE Hospital
ALTER COLUMN Admission_Date TYPE DATE USING to_date(Admission_Date, 'DD-MM-YYYY');

ALTER TABLE Hospital
ALTER COLUMN Discharge_date TYPE DATE USING to_date(Discharge_date, 'DD-MM-YYYY');
select * from Hospital;

--1.Total Number of Patients
-- Write an SQL query to find the total number of patients across all hospitals.
select sum(patients_count) as Num_of_Patients
from Hospital;

-- 2 Average Number of Doctors per Hospital
--Retrieve the average count of doctors available in each hospital.

Select Hospital_name, round(avg(doctors_count), 2) as avg_num_Doc 
from Hospital 
group by Hospital_name;

--3. Top 3 Departments with the Highest Number of Patients
--Find the top 3 hospital departments that have the highest number of patients.
select department, sum(patients_count) as Total_patients
from Hospital
group by Department
order by Total_patients desc
limit 3;


-- 4.Hospital with the Maximum Medical Expenses
--Identify the hospital that recorded the highest medical expenses.

select hospital_name, sum(medical_expenses) as Most_expenses
from hospital
group by hospital_name 
order by Most_expenses desc 
limit 1;
-- 5.Daily Average Medical Expenses
-- Calculate the average medical expenses per day for each hospital.
-- (NULLIF avoids a division-by-zero error; same-day stays are left out of the average)

select hospital_name,   
round(avg(medical_expenses / nullif(Discharge_date - Admission_date, 0)),2) as expense_per_day
from Hospital
group by hospital_name;




--6.Longest Hospital Stay
--Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date.
select hospital_name,(Discharge_date - Admission_date) as hospital_day
from Hospital
order by hospital_day desc 
limit 1;


--7.Total Patients Treated Per City
-- Count the total number of patients treated in each city.

select sum(patients_count) as Total_patients, location 
from hospital
group by location;

--8.Average Length of Stay Per Department
-- Calculate the average number of days patients spend in each department.
select department,   
round(avg(Discharge_date - Admission_date), 2) as average_per_day
from Hospital
group by department;


-- 9.Identify the Department with the Lowest Number of Patients
-- Find the department with the least number of patients.
select department, sum(patients_count) as patients_in_each_Department
from Hospital
group by department
order by patients_in_each_Department asc
limit 1;


--10.Monthly Medical Expenses Report
--Group the data by month and calculate the total medical expenses for each month.


select DATE_TRUNC('month', discharge_date) as report_month, sum(medical_expenses) as Monthly_expenses
from Hospital
group by report_month
order by report_month;
