insert into silver.crm_prd_info(
prd_id,
prd_key,
cat_id,
prd_nm,
prd_cost,
prd_line,
prd_start_dt,
prd_end_dt)

select 
prd_id,
----Splitting the prd_key column, to make a joint at erp tables
replace(substring(prd_key, 1, 5), '-', '_') as cat_id,
substring(prd_key, 7, len(prd_key)) as prd_key,
prd_nm,
----Manipulating the null values in prd_cost column
isnull(prd_cost, 0) as prd_cost,
---Treating the abbrevations and null values in prd_line
case when trim(upper(prd_line)) = 'M' then 'Mountain'
     when trim(upper(prd_line)) = 'S' then 'Other Sales'
	 when trim(upper(prd_line)) = 'R' then 'Road'
	 when trim(upper(prd_line)) = 'T' then 'Touring'
else 'N/A'
end prd_line,
prd_start_dt,
---Fixing the end date column
lead(prd_start_dt) over(partition by prd_key order by prd_start_dt) as prd_end_dt
from bronze.crm_prd_info




