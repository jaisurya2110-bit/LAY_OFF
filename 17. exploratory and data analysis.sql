-- exploratory and data analysis 


select * 
from layoffs_staging2;

-- getting simple data

select max(total_laid_off), max(percentage_laid_off),min(total_laid_off),min(percentage_laid_off) 
from layoffs_staging2;
 
 -- qwery 
 
select * 
from layoffs_staging2
where percentage_laid_off = 1 
order by funds_raised_millions desc;

-- qwery  

select company, sum(total_laid_off) 
from layoffs_staging2
group by company
order by 2 desc;
 
 -- range of dates
 
 select max(`date`), min(`date`)
from layoffs_staging2;
 
 -- qwery
 
 select industry, sum(total_laid_off) 
from layoffs_staging2
group by industry
order by 2 desc;
 
 -- grouping by year
 
select year(`date`), sum(total_laid_off) 
from layoffs_staging2
group by year(`date`)
order by 1 desc;

-- grouping by month 

select substring(`date`,1,7) as `month` ,sum(total_laid_off) 
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1  ;

-- rolling tolal by cte 

with rolling_total as
(select substring(`date`,1,7) as `month` ,sum(total_laid_off) as tot
from layoffs_staging2
where substring(`date`,1,7) is not null
group by `month`
order by 1  )
select `month`, tot , sum(tot) over(order by `month`)
from rolling_total ;

 -- qwery
 
select company ,year(`date`) as years ,sum(total_laid_off) 
from layoffs_staging2
group by company, years
order by 3 desc  ;  
     
-- complex qwery 

with company_year (company ,years, total_laid_off) as
(select company ,year(`date`) ,sum(total_laid_off) 
from layoffs_staging2
group by company, year(`date`) 
),
company_rankings as
(
select *,
dense_rank() over(partition by years order by  total_laid_off desc) as rankings
from company_year
where years is not null
)
select*
from company_rankings 
where rankings <=5;













