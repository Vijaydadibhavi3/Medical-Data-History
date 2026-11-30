use project_medical_data_history;

select * from admissions;

select * from doctors;

select * from patients;

select * from province_names;

-- #1.Show first name, last name, and gender of patients who's gender is 'M'.

select first_name,last_name,gender
from patients 
where gender = 'M';

-- #2.Show first name and last name of patients who does not have allergies.

SELECT first_name,last_name
from patients
where allergies is null;

-- #3.Show first name of patients that start with the letter 'C'

select first_name
from patients
where first_name like 'C%';

-- #4.Show first name and last name of patients that weight within the range of 100 to 120 (inclusive)

SELECT first_name,last_name
from patients
where weight between 100 and 200;

-- #6. Show first name and last name concatenated into one column to show their full name..

select concat(first_name,' ',last_name) as full_name
from patients;

-- #7. Show first name, last name, and the full province name of each patient.

select 
	p.first_name,
	p.last_name,
	pr.province_name
FROM patients p
JOIN province_names pr 
on p.province_id = pr.province_id;

-- #8.Show how many patients have a birth_date with 2010 as the birth year.

select count(*) as total_patients
from patients
where year(birth_date) = 2010;

-- #9. Show the first_name, last_name, and height of the patient with the greatest height.

select first_name,last_name,height
from patients 
order by height desc
limit 1;

-- #10. Show all columns for patients who have one of the following patient_ids: 1,45,534,879,1000.

select * 
from patients 
where patient_id in (1,45,534,879,1000);

-- #11. Show the total number of admissions

select count(*) as total_admissions
from admissions;

-- #12. Show all the columns from admissions where the patient was admitted and discharged on the same day.

select * 
from admissions
where datediff(discharge_date,admission_date) = 0;

-- #13.Show the total number of admissions for patient_id 579.

select count(*) 
from admissions
where patient_id = 579;

-- #14.Based on the cities that our patients live in, show unique cities that are in province_id 'NS'?

select distinct city
from patients
where province_id = 'NS';

-- #15.Write a query to find the first_name, last name and birth date of patients who have height more than 160 and weight more than 70

select 
	first_name,
    last_name,
    birth_date
from patients
where height >160 and weight >70;

-- #16. Show unique birth years from patients and order them by ascending.

select distinct year(birth_date) as birth_year
from patients 
order by birth_year asc;

-- #17.Show unique first names from the patients table which only occurs once in the list.

select first_name
from patients
group by first_name
having count(*)=1;

-- #18.Show patient_id and first_name from patients where their first_name start and ends with 's' and is at least 6 characters long.

select patient_id,first_name
from patients
where first_name like '______%s';

-- #19. Show patient_id, first_name, last_name from patients whos diagnosis is 'Dementia'.   Primary diagnosis is stored in the admissions table.

select 
	p.patient_id,
	p.first_name,
    p.last_name,
    a.diagnosis
from patients p
join admissions a 
	on p.patient_id = a.patient_id
where a.diagnosis = 'Dementia';

-- #20.Display every patient's first_name. Order the list by the length of each name and then by alphbetically.

select first_name
from patients 
order by length(first_name)Asc , first_name Asc;

-- #21. Show the total amount of male patients and the total amount of female patients in the patients table. Display the two results in the same row.

select
	SUM(gender = 'M') as Male_Patients,
    Sum(gender = 'F') as Female_Patients
from patients;

-- #23. Show patient_id, diagnosis from admissions. Find patients admitted multiple times for the same diagnosis.

select patient_id,diagnosis
from admissions
group by patient_id,diagnosis
having count(*)>1;

# with first_Name

select 
	p.first_name,
    a.patient_id,
    a.diagnosis
from patients p
Join admissions a 
	on a.patient_id=p.patient_id
group by a.patient_id,a.diagnosis
having count(*)>1;

-- 24.Show the city and the total number of patients in the city. Order from most to least patients and then by city name ascending.

select city, Count(*) as Total_Patients
from patients
group by city
order by Total_Patients desc,city asc;

-- #25.Show first name, last name and role of every person that is either patient or doctor.    The roles are either "Patient" or "Doctor"

select first_name,last_name,'patients' as role
from patients
union all
select first_name,last_name,'doctors' as role
from doctors;

-- #26. Show all allergies ordered by popularity. Remove NULL values from query.

select allergies,count(*) as total_allergies
from patients
where allergies is not null
group by allergies
order by total_allergies desc;

-- #27.Show all patient's first_name, last_name, and birth_date who were born in the 1970s decade. Sort the list starting from the earliest birth_date.

select first_name,last_name,birth_date
from patients
where birth_date >= '1970-01-01' and birth_date < '1980-01-01'
order by birth_date asc;

-- #28.We want to display each patient's full name in a single column. Their last_name in all upper letters must appear first, then first_name in all lower case letters. 
-- Separate the last_name and first_name with a comma. Order the list by the first_name in decending order 

select concat(upper(last_name),',',lower(first_name)) as full_name
from patients
order by first_name desc;

-- #29.Show the province_id(s), sum of height, where the total sum of its patient's height is greater than or equal to 7,000.

select province_id,sum(height) as total_height
from patients
group by province_id
Having sum(height)>=7000;

-- #30.Show the difference between the largest weight and smallest weight for patients with the last name 'Maroni'.

select max(weight)-min(weight) as weight_diff
from patients
where last_name = 'Maroni';

-- #31. Show all of the days of the month (1-31) and how many admission_dates occurred on that day. Sort by the day with most admissions to least admissions.

select 
	day(admission_date) as day_of_month,
    count(*) as total_admissions
from admissions
group by day(admission_date)
order by total_admissions desc;

-- #32.Show all of the patients grouped into weight groups. Show the total amount of patients in each weight group. Order the list by the weight group decending. 
-- e.g. if they weight 100 to 109 they are placed in the 100 weight group, 110-119 = 110 weight group, etc.

Select 
	(Floor(weight /10)*10) as weight_group,
    count(*) as total_patients
from patients 
group by weight_group
order by weight_group desc;

-- #33. Show patient_id, weight, height, isObese from the patients table. Display isObese as a boolean 0 or 1. Obese is defined as weight(kg)/(height(m).
-- Weight is in units kg. Height is in units cm

select
	patient_id,
    weight,
    height,
    if(weight / ((height/100.0) * (height/100.0))>=30,1,0) as isobese
from patients;

-- #34.Show patient_id, first_name, last_name, and attending doctor's specialty. Show only the patients who has a diagnosis as 'Epilepsy' and the doctor's first name is 'Lisa'. Check patients, admissions, and doctors tables for required information.

select 
	p.patient_id,
    p.first_name,
    p.last_name,
    d.specialty
from patients p
join admissions a 
	on p.patient_id =a.patient_id
join doctors d
	on a.attending_doctor_id = d.doctor_id
Where a.diagnosis = 'Epilepsy'
	and d.first_name='Lisa';