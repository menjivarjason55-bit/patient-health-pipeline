-- step 1 preview
select *
from health_raw
limit 10;

-- step 2 count records
select count(*)
from health_raw;

-- step 3 describe the columns
describe health_raw;

-- step 4 check for null values
select *
from health_raw
where Age is null
or BMI is null
or Systolic_BP is null
or Diastolic_BP is null
or Total_Cholesterol is null
or HDL_Cholesterol is null
or LDL_Cholesterol is null
or Triglycerides is null
or Smoking_Status is null;

-- step 5 check for duplicates
select count(*) as unique_records
from (
    select distinct *
    from health_raw
) as unique_data;
