# Patient Health Data Engineering Pipeline
#https://www.kaggle.com/datasets/rajagrawal7089/healthcare/data?select=Health.csv
## Project Overview

This project focuses on processing and analyzing 25,000 patient health records using Databricks and SQL. The project follows the Medallion Architecture to inspect, clean, and transform raw health data into structured data for analysis.

## Technologies Used

- Databricks
- SQL
- Delta Lake
- Unity Catalog
- Databricks Jobs & Workflows
- Medallion Architecture

## Dataset

The dataset contains 25,000 health records with the following information:

- Age
- BMI
- Systolic blood pressure
- Diastolic blood pressure
- Total cholesterol
- HDL cholesterol
- LDL cholesterol
- Triglycerides
- Smoking status

## Bronze Layer

**Table:** `health_raw`

- Imported the original dataset.
- Previewed records and inspected column data types.
- Checked for NULL values.
- Checked for duplicate records.
- Verified the total record count.

## Silver Layer

**Table:** `health_silver`

- Used DISTINCT to prevent exact duplicate records.
- Checked for invalid age values.
- Validated the schema and record count.
- Preserved the original Bronze table.

## Gold Layer

**Table:** `health_gold`

Grouped patient health records by smoking status to calculate:

- Total records
- Average age
- Average BMI
- Average cholesterol

## Pipeline Automation

Created a Databricks job named `Health_Daily_Pipeline` to automate the Silver and Gold transformations.

The Silver task runs first, followed by the Gold task after successful completion.

The pipeline was successfully tested manually and configured to run daily. Bronze ingestion is performed manually.

## Results

| Metric | Result |
|---|---:|
| Bronze records | 25,000 |
| Silver records | 25,000 |
| Exact duplicate records found | 0 |
| Total records accounted for in Gold | 25,000 |

## Skills Demonstrated

- SQL
- Data quality assessment
- Data validation
- Data transformations
- Data aggregation
- Medallion Architecture
- Pipeline automation
- Task dependencies

## Future Improvements

- Automate Bronze ingestion.
- Implement automated data quality validation.
- Expand health metric aggregations.

## Author

Jason Menjivar

B.S. Computer Science — California State University, Dominguez Hills
