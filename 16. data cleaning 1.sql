select *
from layoffs ;
 
 -- creating  table 1 
 
create table layoffs_staging
like layoffs;

-- checking and its returns only column headings 

select * 
from layoffs_staging;

-- inseting data 

insert  layoffs_staging
select * 
from layoffs;


-- remove duplicates 

-- giving row num to t1

select *,
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off,`date`) as row_num
from layoffs_staging;

-- using cte , getting no. of duplicates 

with cte_duplicates as
(select *,
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoffs_staging
)
select* 
from cte_duplicates
where row_num >1;
 
 -- checking one by one 
 
select * 
from layoffs_staging
where company = 'casper';

-- this operation is not upgradable , delete operation can't done in cte. 

with cte_duplicates as
(select *,
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoffs_staging
)
delete 
from cte_duplicates
where row_num >1;

-- crearting t2, 


CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` double DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select*
from layoffs_staging2;


-- inserting data from t1

insert into  layoffs_staging2
select *,
row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoffs_staging
;


select*
from layoffs_staging2;  

-- deleting duplicates 

delete
from layoffs_staging2
where row_num>1;


select*
from layoffs_staging2
where row_num> 1;
 
 
 -- standardization the data 
 
 -- trim  and update 
 
select company, trim(company) 
from layoffs_staging2;

update layoffs_staging2
set company = trim(company) ;

-- sAME 

select *
from layoffs_staging2
where industry like 'cryp%'
;

update layoffs_staging2
set industry = 'cryp'
where industry like 'cryp%'
;

-- country 

select  distinct country 
from layoffs_staging2
order by 1;


select  distinct country , trim(trailing '.' from country)
from layoffs_staging2
order by 1
;

select *
from layoffs_staging2;

-- for date to correct order and update

select  `date`
from layoffs_staging2;

update  layoffs_staging2
set `date` = str_to_date(`date`,' %m/%d/%Y');

-- text to date format 

alter table layoffs_staging2
modify column `date` date;







 