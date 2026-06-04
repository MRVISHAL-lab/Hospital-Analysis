LOAD DATA INFILE 
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Hospital.csv'
INTO TABLE hospital
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

use projects;
create table hospital(
Hospital_name varchar(100),	
Location varchar(200),
Department varchar(50),
Doctors_Count int,	
Patients_Count int,
Admission_Date varchar(50),
Discharge_Date varchar(50),	
Medical_Expenses double
);

SELECT Admission_Date
FROM hospital
WHERE STR_TO_DATE(Admission_Date, '%d-%m-%Y') IS NULL;

SELECT Discharge_Date
FROM hospital
WHERE STR_TO_DATE(Discharge_Date, '%d-%m-%Y') IS NULL;

select * from hospital;
SET SQL_SAFE_UPDATES = 0;

SELECT STR_TO_DATE(Admission_Date, '%d-%m-%Y') AS Admission_new_date
FROM hospital;

SELECT STR_TO_DATE(Discharge_Date, '%d-%m-%Y') AS Discharge_new_date
FROM hospital;

ALTER TABLE hospital ADD Admission_new_date DATE;
ALTER TABLE hospital ADD Discharge_new_date DATE;

# Store converted values in a new column
UPDATE hospital
SET Admission_new_date = STR_TO_DATE(Admission_date, '%d-%m-%Y');

UPDATE hospital
SET Discharge_new_date = STR_TO_DATE(Discharge_date, '%d-%m-%Y');

select * from hospital;

# Write an SQL query to find the total number of patients across all hospitals
select Hospital_name as Hospital, sum(Patients_count) as Total_Patients
from hospital
group by Hospital
order by Total_Patients DESC;

# Retrieve the average count of doctors available in each hospital
select Hospital_name as Hospitals, round(avg(Doctors_Count),2) as Average_Doctor
from hospital
group by Hospitals
order by Average_Doctor DESC; 

# Find the top 3 hospital departments that have the highest number of patients
select Hospital_name as Hospital, Department, sum(Patients_Count) as Patient_Count 
from hospital
group by Hospital_name, Department
order by Patient_Count DESC
limit 3;

# Identify the hospital that recorded the highest medical expenses
select Hospital_name as Hospital, sum(Medical_Expenses) as Highest_Medical_Expense
from hospital
group by Hospital_name
order by Highest_Medical_Expense DESC limit 1 ;

select * from hospital;

# Calculate the average medical expenses per day for each hospital
SELECT Hospital_name as Hospital,
       round(AVG(
           Medical_Expenses /
           NULLIF(DATEDIFF(Discharge_Date, Admission_Date), 0)
       ),2) AS Avg_Expense_Per_Day
FROM hospital
GROUP BY Hospital;

# Find the patient with the longest stay by calculating the difference between Discharge Date and Admission Date
select Hospital_name as Hospital, Location, Department, Datediff(Discharge_Date, Admission_Date) as Stay_Days
from hospital
order by Stay_Days DESC
limit 1;

# Count the total number of patients treated in each city
select Location as City, sum(Patients_Count) as Total_Patients
from hospital
group by City
order by Total_Patients DESC;

# Calculate the average number of days patients spend in each department
select Department, round(Avg(datediff(Discharge_Date, Admission_Date)),2) as Average_Days
from hospital
group by Department
order by Average_Days DESC;

# Find the department with the least number of patients
select Department, sum(Patients_Count) as Number_of_Patients 
from hospital
group by Department
order by Number_of_Patients ASC;

# Group the data by month and calculate the total medical expenses for each month
select month(Admission_Date) as Months, round(sum(Medical_Expenses),2) as Total_Medical_Expense
from hospital
group by month(Admission_Date)
order by Months;

