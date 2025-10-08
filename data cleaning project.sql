create table layoffs2 as(
select company, location, industry, total_laid_off, percentage_laid_off,
date, stage, country, funds_raised_millions,
row_number()over(partition by company, location, industry, total_laid_off,
percentage_laid_off, date, stage, country, funds_raised_millions) as repeated_row
from layoffs
);
-- i created another table (layoffs2) same as layoffs but i added the row number column
-- so if theres any duplicate they will have the number 2 because we did a partition by to every column in this table

delete
from layoffs2
where repeated_row > 1;
-- now we delete the duplicates by using the delete fuction
-- we know the duplicates by the row number column (repeated rows) because the duplicates have the number 2 and above


select distinct location
from layoffs2
order by location;
-- check if there is some incorrectly written locations and theres none


select distinct country
from layoffs2
order by country;
-- check if there is some incorrectly written countries
-- and actually there is in united sates there another united state but with period at the end (United States.)


update layoffs2
set country = 'United States'
where country = 'United States.';
-- correcting the mistake by removing that .


select *
from layoffs2
where company is null or company = '';
-- searching for null or empty rows in company column and theres none


select *
from layoffs2
where location is null or location = '';
-- searching for null or empty rows in location column and theres none


select *
from layoffs2
where industry is null or industry = '';
-- searching for null or empty rows in location column and actually there is


update layoffs2
set industry = null
where industry = '';
-- assigning empty rows in industry column with null and that to make it easy to control in the future

select company, location, industry
from layoffs2
order by company;
-- we see some companies have a industry but in other rows they don't have it (null) so we need to fix it

update layoffs2 t1
join layoffs2 t2 on
t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
and t2.industry is not null;
-- fixed



update layoffs2
set `date` = str_to_date(`date`, '%m/%d/%Y');
-- i noticed that the date column have type string so i changed it to date using str_to_date function


select distinct industry
from layoffs2;
-- i found that there is incorrectly written industry which 'cryptocurrency'


update layoffs2
set industry = 'Crypto Currency'
where industry = 'CryptoCurrency';
-- fixed

delete
from layoffs2
where total_laid_off is null and
percentage_laid_off is null
-- removing rows wher percentage and total laid of is null because it is basically a useless rows for this table


-- finally this is my first sql project very proud of myself and inshAllah it is the first of many





