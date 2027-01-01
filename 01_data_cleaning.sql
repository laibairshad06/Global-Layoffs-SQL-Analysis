-- PROJECT: LAYOFFS DATA CLEANING
-- PURPOSE: Clean and standardize the layoffs dataset
-- 1. DATA OVERVIEW
-- Inspecting the original staging table
select *
from layoffs_staging;
-- 2. REMOVE DUPLICATES
-- Creating a row number to identify duplicate records.
-- PARTITION BY uses all columns to identify exact duplicates.
-- ROW_NUMBER assigns a unique number to each repeated record.
-- Records with row_num > 1 are duplicates.
-- Creating a new table with row numbers to identify duplicates.
create table LS1
select *,row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) row_num
from layoffs_staging;
-- Removing duplicate records while retaining one original record.
delete
from LS1
where row_num>1;
-- Checking the cleaned table after duplicate removal.
select *
from LS1;
-- 3. STANDARDIZING DATA
-- Removing unnecessary leading and trailing spaces from company names.
update LS1
set company=trim(company);
-- Checking unique industry values to identify inconsistencies.
select distinct industry
from LS1
order by 1;
-- Standardizing different variations of Crypto industry names.
update LS1
set industry='Crypto'
where industry like 'Crypto%';
-- Checking unique country values to identify inconsistencies.
select distinct country
from LS1
order by 1;
-- Removing trailing periods from United States country names.
update LS1
set country=trim(trailing'.' from country)
where country like 'United States%';
-- 4. STANDARDIZING DATE FORMAT
-- Checking the conversion from text to proper date format.
select `date`,str_to_date(`date`,'%m/%d/%Y')
from LS1;
-- Converting text dates into MySQL date format.
update LS1
set `date`=str_to_date(`date`,'%m/%d/%Y');
-- Changing the column data type from text to DATE.
alter table LS1
modify column `date` date;
-- 5. HANDLING NULL AND MISSING VALUES
-- Replacing empty industry values with NULL.
update LS1
set industry = null
where industry='';
-- Checking records with missing industry values.
select *
from LS1
where (industry is null) or (industry='') ;
-- Investigating Airbnb records to check missing industry information
select *
from LS1
where company='Airbnb';
-- Comparing records from the same company and location
-- to identify available industry information.
select t1.company,t2.company,t1.industry,t2.industry
from LS1 t1
join LS1 t2
   on (t1.company=t2.company) and (t1.location=t2.location)
where ((t1.industry is null) or (t1.industry='')) and t2.industry is not null;
-- Filling missing industry values using matching
-- company records with available industry information.
update LS1 t1
join LS1 t2
   on (t1.company=t2.company)
set t1.industry=t2.industry
where t1.industry is null  and t2.industry is not null;
-- 6. REMOVING INCOMPLETE RECORDS
-- Removing records where both total_laid_off
-- and percentage_laid_off are missing.
delete
from LS1
where total_laid_off is null and percentage_laid_off is null;
-- 7. FINAL DATA CLEANUP
-- Removing the temporary row_num column used for duplicate identification.
alter table LS1
drop column row_num;
-- 8. DATA TYPE VALIDATION
-- Checking for non-numeric values in total_laid_off.
SELECT total_laid_off
FROM LS1
WHERE total_laid_off IS NOT NULL
AND total_laid_off NOT REGEXP '^[0-9]+$';
-- Converting total_laid_off into an integer data type.
ALTER TABLE LS1
MODIFY COLUMN total_laid_off INT;















