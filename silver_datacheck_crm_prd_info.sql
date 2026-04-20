SELECT TOP (1000) [prd_id]
      ,[prd_key]
      ,[prd_nm]
      ,[prd_cost]
      ,[prd_line]
      ,[prd_start_dt]
      ,[prd_end_dt]
  FROM [Datastructure].[bronze].[crm_prd_info]

---1.checking the primary key is not null and unique
---2.Checking the extra space from string columns
---3.Checking the Quality of numbers (null, negative)
---4.Checking the data standerdization and data normalization
---5.Spliting the product key 
---6.Checking the date format

---1.Checking for primary key is unique and not null
select prd_id, count(*)
from bronze.crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null
--Result = We are having unique and not null primary key

---2.Checking the extra space from string columns
select prd_nm
from bronze.crm_prd_info
where prd_nm != trim(prd_nm)
--Result = No extra space was found in string columns

---3. Checking the Quality of numbers (null, negative)
select prd_cost
from bronze.crm_prd_info
where prd_cost < 0 or prd_cost is null
--Result= No negative value found, Null values are needed to be treated

---4.Checking the data standerdization and data normalization
select distinct prd_line
from bronze.crm_prd_info
---Result = Need to fix abbrevation and treat null values 

---6.Checking the date format
select *
from bronze.crm_prd_info
where prd_end_dt < prd_start_dt
---Result = fix date which are earlier than start date in end date column 

---Logic for end date column
select
prd_id,
prd_key,
prd_nm,
prd_start_dt,
prd_end_dt,
lead(prd_start_dt) over(partition by prd_key order by prd_start_dt) as prd_end_dt_test
from bronze.crm_prd_info
where prd_key in ('AC-HE-HL-U509-R', 'AC-HE-HL-U509')
