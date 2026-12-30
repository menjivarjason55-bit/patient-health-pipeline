-- step 1 remove duplicates
create or replace table health_silver as
select distinct *
from health_raw;

-- step 2 count records
select count(*)
from health_silver;

-- step 3 describe the columns
describe health_silver;

-- step 4 check for invalid ages
select age
from health_silver
where age < 0
or age > 120;
