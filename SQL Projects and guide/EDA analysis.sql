select count(*) as total_columns
from information_schema.columns 
where table_name = 'layoffs_cleaning';

select count(*) as total_rows
from layoffs_cleaning;

select column_name, data_type from 
information_schema.columns
where table_name = 'layoffs_cleaning'
and table_schema= 'projects.portfolio';

-- SUM
select sum(funds_raised_millions) as total_funds_raised_millions,
sum(percentage_laid_off) as sum_percentage_laid_off,
sum(total_laid_off) as sum_total_laid_off
from layoffs_cleaning;

-- AVG
select avg(funds_raised_millions) as avg_funds_raised_millions,
avg(percentage_laid_off) as avg_percentage_laid_off,
avg(total_laid_off) as avg_total_laid_off
from layoffs_cleaning;

-- MAX
select max (funds_raised_millions) as max_funds_raised_millions,
max(percentage_laid_off) as max_percentage_laid_off,
max(total_laid_off) as max_total_laid_off
from layoffs_cleaning;

-- Group by industry
select industry, 
sum(total_laid_off) as total_laid_off
from layoffs_cleaning
group by industry
order by total_laid_off desc;

-- top 10
select company, industry, total_laid_off
from layoffs_cleaning
order by total_laid_off desc limit 10;

select country, 
sum(total_laid_off) as total_laid_off
from layoffs_cleaning
group by country
order by total_laid_off desc;

select company, industry, total_laid_off, country
from layoffs_cleaning
order by total_laid_off desc limit 10;

select country,count(company) as companies_counts
from layoffs_cleaning
group by country
order by companies_counts desc;

