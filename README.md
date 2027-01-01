# Global Layoffs Analysis | SQL Data Cleaning & Exploratory Data Analysis
## Project Overview
This project focuses on cleaning and analyzing a global company layoffs dataset using MySQL.
The objective is to transform raw data into a structured and consistent format, then perform Exploratory Data Analysis (EDA) to identify patterns, trends, and insights related to workforce layoffs across companies, industries, countries, and time periods.
The project demonstrates practical SQL skills used in data analytics, from data preparation to extracting business insights.

## Dataset
The dataset used in this project was obtained from Alex The Analyst's GitHub repository.
It contains information about company layoffs, including company names, industries, countries, total layoffs, percentage of workforce laid off, and dates.
Source: [Layoffs Dataset – Alex The Analyst]
https://github.com/AlexTheAnalyst/MySQL-YouTube-Series/blob/main/layoffs.csv

## Tools & Technologies
- *MySQL:* Data cleaning, transformation, querying, and analysis.
- *MySQL Workbench:* SQL development and execution.
- *GitHub:* Project version control and documentation.

## Project Workflow
### 1. Data Cleaning
The raw dataset was prepared for analysis through the following steps:
*Duplicate Removal*
- Created a working table from the staging dataset.
- Used ROW_NUMBER() with PARTITION BY to identify duplicate records.
- Removed duplicate records while retaining one occurrence of each unique record.

*Data Standardization*
- Used TRIM() to remove unwanted spaces from company names.
- Identified inconsistent industry and country values using DISTINCT.
- Standardized industry names using UPDATE and LIKE.
- Removed unnecessary trailing punctuation from country names.

*Date Formatting*
- Converted text-based dates into MySQL DATE format using STR_TO_DATE().
- Modified the date column to use the DATE data type.

*Handling Missing Values*
- Converted empty industry strings into NULL values.
- Investigated missing industry information.
- Used self-joins to identify matching company records with available industry information.
- Updated missing industry values using UPDATE with JOIN.
- Removed records where both total layoffs and layoff percentages were missing.

*Data Type Conversion*
- Checked for non-numeric values in the total layoffs column.
- Converted the total layoffs column from TEXT to INTEGER.

### 2. Exploratory Data Analysis (EDA)
After cleaning the dataset, SQL queries were used to investigate different aspects of global layoffs.

*Overall Analysis*
- Identified maximum total layoffs and maximum layoff percentage.
- Examined companies that reported 100% workforce layoffs.
- Identified the earliest and latest dates in the dataset.

*Layoffs by Category*
- Analysed total layoffs by company.
- Compared layoffs across industries.
- Examined layoffs by country.
- Investigated layoffs across different company funding stages.

*Time-Based Analysis*
- Calculated total layoffs by year.
- Analysed monthly layoffs.
- Calculated cumulative monthly layoffs using rolling totals.

*Company Ranking*
- Identified the top five companies with the highest layoffs for each year.
- Identified the top five companies with the highest layoffs for each month.
- Applied DENSE_RANK() and PARTITION BY to perform rankings within individual time periods.

## SQL Concepts Demonstrated

| Category            | SQL Skills                        |
| ------------------- | --------------------------------- |
| Data Cleaning       | TRIM, UPDATE, DELETE, ALTER TABLE |
| Data Validation     | REGEXP, DISTINCT, IS NULL         |
| Data Transformation | STR_TO_DATE, SUBSTRING, YEAR      |
| Aggregation         | SUM, MAX, MIN                     |
| Filtering & Sorting | WHERE, LIKE, ORDER BY             |
| Grouping            | GROUP BY                          |
| Joins               | INNER JOIN, SELF JOIN             |
| CTEs                | WITH, Multiple CTEs               |
| Window Functions    | ROW_NUMBER, DENSE_RANK, SUM OVER  |
| Advanced Analysis   | PARTITION BY, Rolling Totals      |

## Key Findings
To be completed after reviewing the actual SQL query results.
- Company with the highest total layoffs: Amazon
- Industry with the highest layoffs: Consumer
- Country with the highest layoffs: United States
- Year with the highest layoffs: 2022
- Most affected company stage: Post-IPO

## Project Files
- 01_data_cleaning.sql – SQL queries used to clean, standardize, and prepare the dataset.
- 02_exploratory_data_analysis.sql – SQL queries used to investigate trends, aggregate data, and rank companies.
- layoffs.csv – Original dataset used for the project.

## Conclusion
This project provided practical experience in using SQL to prepare raw datasets and perform exploratory data analysis.
It demonstrates the ability to work with real-world data, handle inconsistencies, apply advanced SQL concepts, and investigate business questions to extract meaningful insights
