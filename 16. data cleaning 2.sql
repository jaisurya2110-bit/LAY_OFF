-- cleaning null values in sndustry column

select *
from layoffs_staging2
where industry is null  or
industry = '' ;

select *
from layoffs_staging2;
 
select *
from layoffs_staging2
where industry is null  or
industry = '' ; 

-- updateing the blans to null for easy operation 

update layoffs_staging2
set industry = null 
where industry ='';

select *
from layoffs_staging2
where company like 'Airbnb';

-- self joint to visually see the the null and the values to be replaced .

select t1.industry, t2.industry
from layoffs_staging2 t1
join layoffs_staging2 t2
	on t1.company = t2.company
where t1.industry is null
and  t2.industry is not null
;
 
 -- updating 
 
update layoffs_staging2 t1
join layoffs_staging2 t2
  on t1.company = t2.company
  set t1.industry =t2.industry
where t1.industry is null  
and  t2.industry is not null
;

-- finding nulls in other columns


select *
from layoffs_staging2
where total_laid_off is null or total_laid_off =''
and percentage_laid_off is null or percentage_laid_off = '' ;

-- delete 

delete
from layoffs_staging2
where total_laid_off is null or total_laid_off =''
and percentage_laid_off is null or percentage_laid_off = '' ;

-- delete column

select *
from layoffs_staging2; 

-- droping the  column row_num, we created for cleaning.

alter table layoffs_staging2
drop column row_num;









