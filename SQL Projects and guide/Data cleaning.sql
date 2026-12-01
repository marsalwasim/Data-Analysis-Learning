-- 1. Remove duplicate values
-- 2. Standardize the data
-- 3. Null values or blank
-- 4. Remove useless column
select * from layoffs;

with cte_layoffs as (select*, row_number() over(partition by
					company, location, industry, total_laid_off, percentage_laid_off,
					`date`, stage, country, funds_raised_millions)as row_num 
					from layoffs)
                    
                    select * from cte_layoffs
                    where row_num >1;
                    

CREATE TABLE `layoffs_cleaning` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


insert into layoffs_cleaning
select*, row_number() over(partition by
					company, location, industry, total_laid_off, percentage_laid_off,
					`date`, stage, country, funds_raised_millions)as row_num 
					from layoffs;

delete from layoffs_cleaning
where row_num > 1;

-- Standardizing

select *
from layoffs_cleaning
where industry like '%Crypto%'
order by industry;

update layoffs_cleaning
set industry = 'Crypto'
where industry like '%Crypto%';

select distinct country
from layoffs_cleaning
order by country;

update layoffs_cleaning
set country = 'United States'
where country like '%United States%';

update layoffs_cleaning
set company = "Bally's Interactive"
where industry = 'Gambling';


-- Dealing with Null values or blank

select * from layoffs_cleaning
where industry is null or industry = '';

update layoffs_cleaning
set industry = null
where industry = '';

update layoffs_cleaning t1
join layoffs_cleaning t2
on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;


select * from layoffs_cleaning
where (total_laid_off is null or '')and
(percentage_laid_off is null or '');

-- Remove Useless column

alter table layoffs_cleaning
drop column row_num;