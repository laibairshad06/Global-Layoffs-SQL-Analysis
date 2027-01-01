-- PROJECT: LAYOFFS EXPLORATORY DATA ANALYSIS
-- PURPOSE: Explore layoffs across companies, industries,
--          countries, time periods and company rankings.
-- 1. FINDING THE MAXIMUM NUMBER OF LAYOFFS
-- Identifying the highest number of employees laid off
-- in a single record.
select max(total_laid_off) max_total_laid_off
from LS1;
-- Finding the maximum total layoffs and maximum
-- percentage of employees laid off in a single record.
select max(total_laid_off) max_total_laid_off,max(percentage_laid_off ) max_percentage_laid_off
from LS1;
-- 2. COMPANIES WITH 100% LAYOFFS
-- Identifying companies that laid off their entire workforce.
-- Ordering by funds_raised_millions to see the largest cases first.
select *
from LS1
where percentage_laid_off=1
order by funds_raised_millions desc;
-- 3. TOTAL LAYOFFS BY COMPANY
-- Calculating the total number of layoffs for each company.
-- Ranking companies from highest to lowest layoffs.
select company,sum(total_laid_off) total_layoffs
from LS1
group by company
order by total_layoffs desc;
-- 4. TOTAL LAYOFFS BY INDUSTRY
-- Analyzing which industries experienced the highest
-- number of employee layoffs.
select industry,sum(total_laid_off) total_layoffs
from LS1
group by industry
order by total_layoffs desc;
-- 5. TOTAL LAYOFFS BY COUNTRY
-- Comparing the total number of layoffs across countries.
select country,sum(total_laid_off) total_layoffs
from LS1
group by country
order by total_layoffs desc;
-- 6. TOTAL LAYOFFS BY COMPANY STAGE
-- Exploring layoffs across different company funding stages.
select stage,sum(total_laid_off) total_layoffs
from LS1
group by stage
order by total_layoffs desc;
-- 7. DATE RANGE ANALYSIS
-- Identifying the earliest and latest dates
-- in the layoffs dataset.
select max(`date`),min(`date`)
from LS1;
-- 8. YEARLY LAYOFF TRENDS
-- Calculating total layoffs for each year.
-- Ordering years by total layoffs from highest to lowest.
select year(`date`),sum(total_laid_off)
from LS1
group by  year(`date`)
order by sum(total_laid_off) desc;
-- 9. MONTHLY LAYOFF TRENDS
-- Extracting year and month from the date column.
-- Calculating total layoffs for each month.
-- Ordering results chronologically.
select substring(`date`,1,7) as `month`,sum(total_laid_off) as total_off
from LS1
where `date`is not null
group by  `month`
order by 1 ;
-- 10. ROLLING TOTAL OF MONTHLY LAYOFFS
-- Using a CTE to calculate total layoffs for each month.
-- Applying a window function to calculate the cumulative
-- number of layoffs over time.
with rolling_sum as 
(select substring(`date`,1,7) as `month`,sum(total_laid_off) as total_off
from LS1
where substring(`date`,1,7)is not null
group by  `month`
order by 1)
select `month`,total_off ,sum(total_off) over(order by `month`) as rolling_sum
from rolling_sum;
-- 11. TOP 5 COMPANIES WITH THE MOST LAYOFFS EACH YEAR
-- First CTE: Calculate total layoffs for each company
--             in each year.
-- Second CTE: Rank companies within each year using DENSE_RANK.
-- Final query: Retrieve the top 5 companies for each year.
with company_year (company,years,total_laid_off) as
(select company,year(`date`),sum(total_laid_off)
from LS1
group by company,year(`date`)),

company_year_rank as 
(select *,dense_rank() over(partition by years order by total_laid_off desc) as ranking
from company_year
where years is not null)
select *
from company_year_rank
where ranking<=5;
-- 12. TOP 5 COMPANIES WITH THE MOST LAYOFFS EACH MONTH
-- First CTE: Calculate monthly layoffs for each company.
-- Second CTE: Rank companies within each month using DENSE_RANK.
-- Final query: Retrieve the top 5 companies for each month.
with company_month as
(select company,substring(`date`,1,7) `month` ,sum(total_laid_off) total_laid_off
from LS1
group by company,`month`),
company_month_rank as 
(select *,dense_rank() over(partition by `month` order by total_laid_off desc) as ranking
from company_month
where `month` is not null)
select *
from company_month_rank
where ranking<=5;




