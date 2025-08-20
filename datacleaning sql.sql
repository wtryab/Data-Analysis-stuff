-- data cleaning
-- 1. remove duplicates
-- 2. standardize the data
-- 3. null or blank values
-- 4. remove unnecessary columns or rows


create table layoffs_staging like layoffs;

insert layoffs_staging select * from layoffs;

with cte as(
select *, 
row_number() 
over(
partition by company, location, industry,total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) 
as duplicates
from layoffs_staging
)
select * from cte where duplicates >1;


select * from layoffs where company = 'Casper';

select DISTINCT * from layoffs_staging order by company;