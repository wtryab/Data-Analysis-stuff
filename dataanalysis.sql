-- exploratory data analysis

select * from layoffs_staging2 ;

select MAX(total_laid_off) from layoffs_staging2;

select * from layoffs_staging2 where percentage_laid_off=1
order by funds_raised_millions desc;

select company, sum(total_laid_off) from layoffs_staging2
group by company;

select industry, count(industry) as num_of_layoffs_in_a_niche from layoffs_staging2 
group by industry
order by count(industry) desc;

select sum(total_laid_off) as layoffs, industry from layoffs_staging2 
group by industry
order by layoffs desc;

select distinct country, sum(total_laid_off) as layoffsum from layoffs_staging2
group by country
order by layoffsum desc;

select distinct year(`date`) as YEARS, sum(total_laid_off) as layoffsum from layoffs_staging2
group by YEARS
order by YEARS desc;

select distinct stage, count(stage) as num_of_companies , sum(total_laid_off) as layoffs
from layoffs_staging2
group by stage
order by layoffs desc;

select substring(`date`,1,7) as `month`, sum(total_laid_off)
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month` 
order by `month` ;


with rollingtotal as
(
select substring(`date`,1,7) as `month`, sum(total_laid_off) as total_off
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month` 
order by `month`
)
select `month`,total_off,
 sum(total_off) over(order by `month`)as rolling_total
from rollingtotal;


select company, year(`date`) as `year`, sum(total_laid_off) as layoffs from layoffs_staging2
group by company, `year`
order by company;


with company_year as (
select company, year(`date`) as `year`, sum(total_laid_off) as layoffs from layoffs_staging2
group by company, `year`
order by company
),
company_year_rank as(
select *, dense_rank() over(partition by `year`
order by layoffs desc 
) as ranking from company_year
where `year` is not null
)
select * from company_year_rank where ranking <=5 
order by ranking ;


select company, sum(percentage_laid_off) as total_percent_laid_off from layoffs_staging2 
where percentage_laid_off is not null
group by company
order by company;

select location, sum(total_laid_off) as layoffs from layoffs_staging2
group by location
order by layoffs;
