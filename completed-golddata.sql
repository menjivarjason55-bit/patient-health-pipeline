-- step 1 create gold table
create or replace table health_gold as
select Smoking_Status,
       count(*) as total_records,
       avg(Age) as average_age,
       avg(BMI) as average_bmi,
       avg(Total_Cholesterol) as average_cholesterol
from health_silver
group by Smoking_Status;

-- step 2 preview records
select *
from health_gold
limit 10;

-- step 3 validate total records
select sum(total_records)
from health_gold;
