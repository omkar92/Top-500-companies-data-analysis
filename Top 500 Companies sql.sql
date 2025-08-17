Create database companies;
use companies;
CREATE TABLE top_500_companies (
  `Symbol` text,
  `Security` text,
  `GICS Sector` text,
  `GICS Sub-Industry` text,
  `Headquarters Location` text,
  `Date added` datetime DEFAULT NULL,
  `CIK` int DEFAULT NULL,
  `Founded` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from top_500_companies;

/*Cleaning data*/

SET SQL_SAFE_UPDATES = 0;

UPDATE top_500_companies
SET Founded = SUBSTRING(Founded, 1, 4)
WHERE LENGTH(Founded) > 4;

SET SQL_SAFE_UPDATES = 1;

ALTER TABLE top_500_companies
MODIFY COLUMN Founded int;

/*🔹 Beginner*/

/*Display all the details of the companies.*/
select * from top_500_companies;

/*Show only the company names and their sectors.*/
select Security ,`GICS Sector`from top_500_companies; 

/*Find all companies that belong to the Health Care sector.*/
select * from top_500_companies where `GICS Sector` = 'Health Care';


/*Count how many companies are there in each sector.*/
select `GICS Sector` as Sector,count(`GICS Sector`) as company_count
from top_500_companies 
group by `GICS Sector`;

/*🔹 Intermediate */

/*List the top 10 oldest companies (by founded year).
Find all companies headquartered in New York.*/
select * from top_500_companies
where `Headquarters Location` like '%New York%'
order by Founded asc 
limit 10;


/*Show how many companies were added in each year.*/
select Founded,count(Founded) as No_of_companies 
from top_500_companies
group by Founded; 

/*List all unique sub-industries under the Information Technology sector.*/
select distinct `GICS Sub-Industry` from top_500_companies where `GICS Sector` = 'Information Technology';

/*🔹 Advanced*/

/*Find the sector that has the maximum number of companies.*/

select `GICS Sector`,count(`Security`) as Company_Count 
from top_500_companies
group by `GICS Sector`
order by Company_Count desc
limit 1;


/*List all companies founded before the year 1900.*/

select `Security`,Founded from top_500_companies where Founded < 1990;

/* Find the most common headquarters location.*/
select `Headquarters Location`,count(`Headquarters Location`) as headquarters_count
from top_500_companies
group by `Headquarters Location`
order by headquarters_count desc
limit 1;


/*Find the year in which the maximum number of companies were added.*/
select Founded,count(`Security`) as company_count
from top_500_companies
group by Founded
order by company_count desc
limit 1;